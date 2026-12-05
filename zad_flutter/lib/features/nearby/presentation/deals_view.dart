/// The deals inside «أماكني وعروضي»'s offers section: what Zad found this
/// week for the account's country: store deals with their picture, discount
/// codes from stores' and delivery apps' posts, and on every deal a tagged
/// Amazon search (the affiliate profile: `zad0b-21` on amazon.sa, `zad04-21`
/// on amazon.eg).
///
/// Reads `zad_my_deals()`; last time's answer shows first (screen cache). It
/// draws no scroll of its own: [DealsView.builder] places the cards. Never an
/// LLM call: the deals were found by the weekly runs on the server.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zad/core/data/edge_client.dart';
import 'package:zad/core/data/local/screen_cache.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/components/zad_card.dart';
import 'package:zad/core/design/components/zad_network_image.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/nearby/data/deal_signal.dart';
import 'package:zad/features/nearby/domain/home_deals.dart';
import 'package:zad/features/nearby/domain/store_deals.dart';
import 'package:zad/features/nearby/presentation/home_deals_carousel.dart';
import 'package:zad/shared/ads/presentation/inline_ad.dart';
import 'package:zad/shared/ads/presentation/native_ad.dart';
import 'package:zad/shared/affiliate/data/affiliate_repository.dart';
import 'package:zad/shared/affiliate/domain/affiliate.dart';

/// What the host draws.
typedef DealsContent = ({
  List<Widget> cards,
  int count,
  bool loading,
  bool failed,
  Future<void> Function() reload,
});

/// A code already on the page, as [dealCodeKey] writes it.
typedef DealCodeKey = (String store, String code);

/// The same shop and code, however each source spelled their case.
DealCodeKey dealCodeKey(String store, String code) =>
    (store.trim().toLowerCase(), code.trim().toUpperCase());

/// The loader over the cards.
class DealsView extends ConsumerStatefulWidget {
  /// Creates the loader.
  const new({
    required this.builder,
    this.shown = const <DealCodeKey>{},
    super.key,
  });

  /// Places the cards in the host's scroll.
  final Widget Function(BuildContext context, DealsContent deals) builder;

  /// Codes another list on the page already shows; not repeated here.
  final Set<DealCodeKey> shown;

  @override
  ConsumerState<DealsView> createState() => _DealsViewState();
}

class _DealsViewState extends ConsumerState<DealsView> {
  MyDeals _data = noDeals;

  /// «you paid» per deal, in [_data]'s order; empty until it answers.
  List<HomeDealPaid?> _paid = const <HomeDealPaid?>[];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(Future<void>.microtask(_load));
  }

  Future<void> _load() async {
    final client = ref.read(supabaseClientProvider);
    final userId = client.auth.currentUser?.id;
    if (userId == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    final cache = ref.read(screenCacheProvider);
    if (_loading) {
      if (cache.read('deals', userId) case [final cached]) {
        setState(() {
          _data = myDealsFromJson(cached);
          _loading = false;
        });
      }
    }
    try {
      final raw = await client.rpc<dynamic>('zad_my_deals');
      if (raw is Map) {
        unawaited(
          cache.write('deals', userId, <Map<String, dynamic>>[
            Map<String, dynamic>.from(raw),
          ]),
        );
      }
      if (!mounted) return;
      setState(() {
        _data = myDealsFromJson(raw);
        _paid = const <HomeDealPaid?>[];
        _loading = false;
        _failed = false;
      });
      unawaited(_loadPaid(client, _data));
    } on Object catch (e) {
      debugPrint('deals read failed: $e');
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = _data.deals.isEmpty && _data.codes.isEmpty;
        });
      }
    }
  }

  /// What was paid before for the same things; the list stands without it.
  Future<void> _loadPaid(SupabaseClient client, MyDeals data) async {
    if (data.deals.isEmpty) return;
    try {
      final answer = (await invokeEdge(
        client,
        'zad-brain',
        body: <String, dynamic>{
          'action': 'deals_paid',
          'items': <Map<String, dynamic>>[
            for (final d in data.deals)
              <String, dynamic>{
                'item': d.item,
                'price': d.price,
                'currency': d.currency,
              },
          ],
        },
      )).data;
      final list = answer is Map ? answer['paid'] : null;
      if (list is! List || !mounted || !identical(data, _data)) return;
      setState(
        () => _paid = <HomeDealPaid?>[
          for (final p in list) homeDealPaidFromJson(p),
        ],
      );
    } on Object catch (e) {
      debugPrint('deals paid read failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final catalogue =
        ref.watch(affiliateProductsProvider).value ??
        const <AffiliateProduct>[];
    final country = _data.country;
    final codes = <DealCode>[
      for (final c in _data.codes)
        if (!widget.shown.contains(dealCodeKey(c.store, c.code))) c,
    ];
    final l = context.l10n;
    return widget.builder(context, (
      count: codes.length + _data.deals.length,
      loading: _loading,
      failed: _failed,
      reload: _load,
      cards: <Widget>[
        if (codes.isNotEmpty) ...<Widget>[
          const SizedBox(height: ZadSpacing.md),
          Text(l.dealsCodesHeader, style: ZadType.titleSmall),
          const SizedBox(height: ZadSpacing.sm),
          for (final c in codes) ...<Widget>[
            _CodeCard(code: c),
            const SizedBox(height: ZadSpacing.sm),
          ],
        ],
        if (_data.deals.isNotEmpty) ...<Widget>[
          const SizedBox(height: ZadSpacing.md),
          Text(l.dealsStoresHeader, style: ZadType.titleSmall),
          const SizedBox(height: ZadSpacing.sm),
          for (final (i, d) in _data.deals.indexed) ...<Widget>[
            _DealCard(
              deal: d,
              image: dealImage(d, catalogue),
              country: country,
              paid: i < _paid.length ? _paid[i] : null,
            ),
            const SizedBox(height: ZadSpacing.sm),
            // Between cards, never inside one (owner 11/11).
            if (nativeAdAfter(i)) ...<Widget>[
              const ZadNativeAd(),
              const SizedBox(height: ZadSpacing.sm),
            ],
          ],
          // A reading page: one banner after the last card (10.3 e).
          const ZadInlineAd(),
        ],
        if (!_loading) ...<Widget>[
          const SizedBox(height: ZadSpacing.md),
          Text(
            l.dealsFootnote,
            style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
          ),
        ],
      ],
    ));
  }
}

class _DealCard extends ConsumerWidget {
  const new({
    required this.deal,
    required this.image,
    required this.country,
    required this.paid,
  });

  final HomeDealPaid? paid;

  final StoreDeal deal;
  final String? image;
  final String? country;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tile = Container(
      width: 72,
      height: 72,
      color: ZadColors.mint50,
      alignment: Alignment.center,
      child: const Icon(Icons.local_offer, color: ZadColors.green700),
    );
    final l = context.l10n;
    return ZadCard(
      onTap: () {
        sendDealOpened(ref, item: deal.item, store: deal.store);
        unawaited(
          openAmazonLink(
            deal.url,
            ref: ref,
            sourceScreen: 'deals',
            term: deal.item,
          ),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(ZadSpacing.md),
            child: image == null
                ? tile
                : Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      ZadNetworkImage(
                        image!,
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                        fallback: tile,
                        semanticLabel: deal.item,
                      ),
                      // A video's cover, which may show another product of
                      // the same store's offer: marked as the video.
                      if (image == youtubeThumbnail(deal.url))
                        const Icon(
                          Icons.play_circle_fill,
                          color: Colors.white,
                          size: 28,
                        ),
                    ],
                  ),
          ),
          const SizedBox(width: ZadSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(deal.item, style: ZadType.titleSmall),
                const SizedBox(height: ZadSpacing.xs),
                Text(_priceLine(l, deal), style: ZadType.bodyMedium),
                if (paid case final p?)
                  Text(
                    paidText(l, p),
                    style: ZadType.labelSmall.copyWith(
                      color: ZadColors.green700,
                    ),
                  ),
                const SizedBox(height: ZadSpacing.xs),
                Text(
                  _metaLine(l, deal.source, until: deal.until),
                  style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(44, 44),
                    ),
                    onPressed: () =>
                        openAmazonSearch(ref, deal.item, sourceScreen: 'deals'),
                    icon: const Icon(Icons.shopping_cart_outlined, size: 18),
                    label: Text(l.dealsOnAmazon),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeCard extends ConsumerWidget {
  const new({required this.code});

  final DealCode code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final percent = code.percent;
    final off = percent != null && percent > 0
        ? l.dealsPercent(dealMoney(percent))
        : '${dealMoney(code.amount ?? 0)} ${code.currency ?? ''}'.trim();
    return ZadCard(
      onTap: () => openAmazonLink(code.url, ref: ref, sourceScreen: 'deals'),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l.dealsCodeTitle(code.store, off),
                  style: ZadType.titleSmall,
                ),
                const SizedBox(height: ZadSpacing.xs),
                Text(
                  _metaLine(
                    l,
                    code.source,
                    until: code.until,
                    minOrder: code.minOrder,
                  ),
                  style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: ZadSpacing.sm),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size(44, 44)),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: code.code));
              if (!context.mounted) return;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l.dealsCopied(code.code))));
            },
            child: Text(code.code, style: ZadType.labelLarge),
          ),
        ],
      ),
    );
  }
}

String _sourceLabel(ZadL10n l, String kind) => switch (dealSourceOf(kind)) {
  DealSource.video => l.dealsSourceVideo,
  DealSource.post => l.dealsSourcePost,
  DealSource.page => l.dealsSourcePage,
  DealSource.flyer => l.dealsSourceFlyer,
  DealSource.receipts => l.dealsSourceReceipts,
  DealSource.partner => l.dealsSourcePartner,
  DealSource.other => l.dealsSourceOther,
};

String _priceLine(ZadL10n l, StoreDeal d) {
  final before = d.priceBefore;
  final saving = d.saving;
  return <String>[
    l.dealsPrice(d.store, dealMoney(d.price), d.currency).trim(),
    if (before != null) l.dealsWasPrice(dealMoney(before)),
    if (saving != null && saving > 0) '(−${l.dealsPercent('$saving')})',
  ].join(' ');
}

String _metaLine(ZadL10n l, String kind, {DateTime? until, double? minOrder}) =>
    <String>[
      _sourceLabel(l, kind),
      if (minOrder != null && minOrder > 0)
        l.dealsMinOrder(dealMoney(minOrder)),
      if (until != null) l.dealsUntil(dealDay(until)),
    ].join(' · ');
