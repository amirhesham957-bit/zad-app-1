/// «زاد يقرا من إيه؟» (item 60): the banks and the SMS apps are read as
/// before; any other app only once the customer switches it on here. Every
/// sentence on this screen has to stay true of the listener.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/components/zad_card.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/bank/presentation/bank_access_guide_screen.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/bank/data/notification_drain.dart';
import 'package:zad/shared/bank/domain/app_choice.dart';
import 'package:zad/shared/family/application/family_controller.dart';
import 'package:zad/shared/family/data/family_repository.dart';
import 'package:zad/shared/kids/application/kids_mode_controller.dart';
import 'package:zad_bank_listener/zad_bank_listener.dart';

/// The device flag: the choice was offered once.
const String kAppChoiceAskedKey = 'app_choice_asked';

/// Opens the screen.
Future<void> showAppChoice(BuildContext context) => Navigator.of(
  context,
).push<void>(MaterialPageRoute<void>(builder: (_) => const AppChoiceScreen()));

/// Once per account on this phone, to whoever has notification access: says
/// what is read now and offers the choice. A no is not asked again; home's
/// activation card keeps the way in.
Future<void> maybeAskAppChoice(BuildContext context, WidgetRef ref) async {
  try {
    final device = ref.read(localStoreProvider).device;
    if (device.get(kAppChoiceAskedKey) != null) return;
    if (!await ref.read(bankListenerProvider).isPermissionGranted()) return;
    // Not before the family is read: a child is never asked.
    if (!context.mounted ||
        ref.read(familyControllerProvider).status is FamilyUnknown ||
        ref.read(isChildRoleProvider) ||
        ref.read(kidsModeActiveProvider) ||
        device.get(kAppChoiceAskedKey) != null) {
      return;
    }
    await device.put(
      kAppChoiceAskedKey,
      ref.read(nowProvider)().toUtc().toIso8601String(),
    );
    if (!context.mounted) return;
    final l = context.l10n;
    final choose = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        scrollable: true,
        icon: const Icon(Icons.verified_user_outlined),
        title: Text(l.appChoiceTitle),
        content: Text(l.appChoiceAskBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: Text(l.locationDiscloseDecline),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            child: Text(l.zadStatusChoose),
          ),
        ],
      ),
    );
    if ((choose ?? false) && context.mounted) await showAppChoice(context);
  } on Object catch (e) {
    // No store or plugin (a test host).
    debugPrint('[reading] choice not offered: $e');
  }
}

/// The screen.
class AppChoiceScreen extends ConsumerStatefulWidget {
  /// Creates the screen.
  const new({super.key});

  @override
  ConsumerState<AppChoiceScreen> createState() => _AppChoiceState();
}

class _AppChoiceState extends ConsumerState<AppChoiceScreen> {
  late final AppLifecycleListener _life;
  Set<String> _chosen = <String>{};
  List<ReadableApp> _suggested = const <ReadableApp>[];
  List<ReadableApp> _others = const <ReadableApp>[];
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _life = AppLifecycleListener(
      onResume: () {
        unawaited(ref.read(bankAccessControllerProvider.notifier).refresh());
        unawaited(_read());
      },
    );
    unawaited(_read());
  }

  @override
  void dispose() {
    _life.dispose();
    super.dispose();
  }

  Future<void> _read() async {
    final listener = ref.read(bankListenerProvider);
    try {
      final chosen = (await listener.chosenApps()).toSet();
      final installed = await listener.installedApps(kSuggestedReadApps);
      final suggested = <String>{for (final a in installed) a.packageName};
      final seen = await listener.seenApps();
      final known = <String>{...suggested, for (final a in seen) a.packageName};
      final others = <ReadableApp>[
        for (final a in seen)
          if (!suggested.contains(a.packageName)) a,
        // Chosen but no longer seen or installed: still switchable off.
        for (final p in chosen)
          if (!known.contains(p)) ReadableApp(packageName: p),
      ]..sort((a, b) => _name(a).compareTo(_name(b)));
      if (!mounted) return;
      setState(() {
        _chosen = chosen;
        _suggested = installed;
        _others = others;
        _loaded = true;
      });
    } on Object catch (e) {
      debugPrint('[reading] apps not read: $e');
      if (mounted) setState(() => _loaded = true);
    }
  }

  static String _name(ReadableApp a) => a.label ?? a.packageName;

  Future<void> _set(String package, {required bool on}) async {
    final next = <String>{..._chosen};
    on ? next.add(package) : next.remove(package);
    try {
      await ref.read(bankListenerProvider).setChosenApps(next.toList()..sort());
      if (mounted) setState(() => _chosen = next);
    } on Object catch (e) {
      debugPrint('[reading] choice not saved: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final child =
        ref.watch(isChildRoleProvider) || ref.watch(kidsModeActiveProvider);
    final granted = ref.watch(
      bankAccessControllerProvider.select((s) => s.granted),
    );
    final muted = ZadType.bodySmall.copyWith(color: ZadColors.inkMuted);

    Widget point(String text) => Padding(
      padding: const EdgeInsets.only(bottom: ZadSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(
            Icons.verified_user_outlined,
            size: 18,
            color: ZadColors.green600,
          ),
          const SizedBox(width: ZadSpacing.sm),
          Expanded(child: Text(text, style: ZadType.bodySmall)),
        ],
      ),
    );

    List<Widget> section(String title, List<ReadableApp> apps) => <Widget>[
      if (apps.isNotEmpty) ...<Widget>[
        const SizedBox(height: ZadSpacing.lg),
        Text(title, style: ZadType.titleSmall),
        const SizedBox(height: ZadSpacing.sm),
        ZadCard(
          padding: const EdgeInsets.symmetric(vertical: ZadSpacing.xs),
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              children: <Widget>[
                for (final a in apps)
                  SwitchListTile(
                    key: ValueKey<String>('read-${a.packageName}'),
                    title: Text(_name(a)),
                    value: _chosen.contains(a.packageName),
                    onChanged: (v) => unawaited(_set(a.packageName, on: v)),
                  ),
              ],
            ),
          ),
        ),
      ],
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l.appChoiceTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(ZadSpacing.lg),
          children: <Widget>[
            if (child)
              Text(l.appChoiceChild, style: ZadType.bodyMedium)
            else ...<Widget>[
              ZadCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(l.discPrivacySubtitle, style: ZadType.titleSmall),
                    const SizedBox(height: ZadSpacing.sm),
                    for (final line in <String>[
                      l.discPrivacyIsolated,
                      l.discPrivacyTransit,
                      l.discPrivacySharing,
                      l.discPrivacyNoSale,
                      l.discPrivacyControl,
                      l.appChoiceAlways,
                      l.appChoiceOffByDefault,
                      l.appChoiceNeverChat,
                      l.appChoiceWhatIsSent,
                      l.appChoiceAbsher,
                      l.appChoiceChildNothing,
                    ])
                      point(line),
                  ],
                ),
              ),
              if (!granted) ...<Widget>[
                const SizedBox(height: ZadSpacing.lg),
                Text(l.appChoiceNeedsAccess, style: muted),
                const SizedBox(height: ZadSpacing.sm),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(44, 44),
                  ),
                  onPressed: () => unawaited(openBankReading(context, ref)),
                  child: Text(l.zadStatusTurnOn),
                ),
              ],
              ...section(l.appChoiceSuggested, _suggested),
              ...section(l.appChoiceOthers, _others),
              if (_loaded && _suggested.isEmpty && _others.isEmpty) ...<Widget>[
                const SizedBox(height: ZadSpacing.lg),
                Text(l.appChoiceEmpty, style: muted),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
