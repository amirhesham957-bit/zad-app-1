/// The roster's pieces: the avatar with its presence dot, the «آخر ظهور»
/// line, the chips that show only when the server sent a number, and the
/// member sheet's sections from `zad_view_family`.
///
/// Every value is the server's — `zad_view_family_roster` decides what the
/// viewer may see, and a hidden value arrives as null, so it is not drawn.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:zad/core/design/components/zad_card.dart';
import 'package:zad/core/design/components/zad_network_image.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_icons.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/design/tokens/zad_world_colors.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/worlds/application/world_views.dart';
import 'package:zad/shared/worlds/domain/family_roster.dart';
import 'package:zad/shared/worlds/presentation/world_status_card.dart';
import 'package:zad/shared/worlds/presentation/world_status_cards.dart';

/// Whether [m] was seen inside the online window of [now].
bool rosterIsOnline(RosterMember m, DateTime now) =>
    m.lastSeenAt != null && now.difference(m.lastSeenAt!) < kOnlineWindow;

/// «متصل دلوقتي» or «آخر ظهور …»; null-safe for a member never seen.
String rosterLastSeenText(ZadL10n l, RosterMember m, DateTime now) {
  final seen = m.lastSeenAt;
  if (seen == null) return l.wsLastSeenNever;
  final d = now.difference(seen);
  if (d < kOnlineWindow) return l.wsOnlineNow;
  final ago = d.inMinutes < 60
      ? l.wsAgoMinutes(d.inMinutes)
      : d.inHours < 24
      ? l.wsAgoHours(d.inHours)
      : l.wsAgoDays(d.inDays);
  return l.wsLastSeen(ago);
}

/// The member's picture, their emoji, or their initial; with a presence dot
/// when [online] is given.
class RosterAvatar extends StatelessWidget {
  /// Creates the avatar.
  const new({
    required this.member,
    this.size = 56,
    this.online,
    this.generic = false,
    super.key,
  });

  /// The member.
  final RosterMember member;

  /// The diameter.
  final double size;

  /// Whether to draw the dot, and its colour: true green, false grey.
  final bool? online;

  /// The name is a server default («فرد من العيلة»): draw a person icon, not
  /// its first letter. A picked emoji still wins.
  final bool generic;

  @override
  Widget build(BuildContext context) {
    final a = member.avatar;
    final initial = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ZadWorldColors.family.withValues(alpha: 0.85),
      ),
      child: generic && (a == null || member.avatarIsUrl)
          ? Icon(
              Icons.person,
              key: const ValueKey<String>('roster-avatar-icon'),
              color: Colors.white,
              size: size * 0.55,
            )
          : Text(
              a != null && !member.avatarIsUrl
                  ? a
                  : (member.name.characters.firstOrNull ?? '?').toUpperCase(),
              key: const ValueKey<String>('roster-avatar-text'),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: size * (a != null && !member.avatarIsUrl ? 0.5 : 0.4),
              ),
            ),
    );
    final face = member.avatarIsUrl
        ? ClipOval(
            child: ZadNetworkImage(
              a!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              fallback: initial,
            ),
          )
        : initial;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          face,
          if (online != null)
            PositionedDirectional(
              end: 0,
              bottom: 0,
              child: Container(
                key: const ValueKey<String>('roster-presence-dot'),
                width: size * 0.26,
                height: size * 0.26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: online! ? ZadColors.green600 : ZadColors.inkMuted,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The «آخر ظهور» line and the missed-doses / open-tasks chips. A null count
/// draws nothing.
class RosterInfo extends StatelessWidget {
  /// Creates the block.
  const new({required this.member, required this.now, super.key});

  /// The member.
  final RosterMember member;

  /// The clock.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final chips = <Widget>[
      if (member.missedDoses case final n?)
        _Chip(
          key: const ValueKey<String>('roster-chip-missed'),
          text: l.wsMemberMissed(n),
          alert: n > 0,
        ),
      if (member.openTasks case final n?)
        _Chip(
          key: const ValueKey<String>('roster-chip-tasks'),
          text: l.wsMemberTasks(n),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          rosterLastSeenText(l, member, now),
          key: const ValueKey<String>('roster-last-seen'),
          style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
        ),
        if (chips.isNotEmpty) ...<Widget>[
          const SizedBox(height: ZadSpacing.xs),
          Wrap(
            spacing: ZadSpacing.sm,
            runSpacing: ZadSpacing.xs,
            children: chips,
          ),
        ],
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const new({required this.text, this.alert = false, super.key});

  final String text;
  final bool alert;

  @override
  Widget build(BuildContext context) {
    final color = alert ? ZadColors.terracottaRust : ZadColors.inkMuted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: ZadType.labelSmall.copyWith(color: color)),
    );
  }
}

/// The three chips under a member's name: «آخر ظهور», missed doses and open
/// tasks. A null count (the server hid it) draws no chip.
class RosterStatusChips extends StatelessWidget {
  /// Creates the row.
  const new({required this.member, required this.now, super.key});

  /// The member.
  final RosterMember member;

  /// The clock.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Wrap(
      spacing: ZadSpacing.sm,
      runSpacing: ZadSpacing.xs,
      children: <Widget>[
        _Chip(
          key: const ValueKey<String>('roster-chip-seen'),
          text: rosterLastSeenText(l, member, now),
        ),
        if (member.missedDoses case final n?)
          _Chip(
            key: const ValueKey<String>('roster-chip-missed'),
            text: l.wsMemberMissed(n),
            alert: n > 0,
          ),
        if (member.openTasks case final n?)
          _Chip(
            key: const ValueKey<String>('roster-chip-tasks'),
            text: l.wsMemberTasks(n),
          ),
      ],
    );
  }
}

/// A titled card of the member sheet.
class MemberCard extends StatelessWidget {
  /// Creates the card.
  const new({
    required this.icon,
    required this.title,
    required this.children,
    this.color = ZadWorldColors.family,
    super.key,
  });

  /// The section's icon.
  final IconData icon;

  /// «الفلوس», «الصحة» …
  final String title;

  /// The body.
  final List<Widget> children;

  /// The accent.
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: ZadSpacing.lg),
    child: ZadCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 18, color: color),
              const SizedBox(width: ZadSpacing.sm),
              Text(title, style: ZadType.titleSmall),
            ],
          ),
          const SizedBox(height: ZadSpacing.sm),
          ...children,
        ],
      ),
    ),
  );
}

/// Which card of the sheet a number of `zad_view_family` belongs to.
enum MemberViewGroup {
  /// «الفلوس».
  money,

  /// «الصحة».
  health,

  /// «البيت».
  home,

  /// The server's action chips, with no card.
  actions,
}

/// The sheet's numbers from `zad_view_family(member)` for one [group]: the
/// numbers the server allowed, and its actions. Nothing while it loads, when
/// the answer is `ok: false` (no consent, not deployed), or when the group
/// has no number. [card] false draws only the lines, for a card that is
/// already open.
class MemberViewSections extends ConsumerWidget {
  /// Creates the group.
  const new({
    required this.memberId,
    required this.group,
    this.card = true,
    this.missedDoses,
    super.key,
  });

  /// The member the view is for.
  final String memberId;

  /// Which card.
  final MemberViewGroup group;

  /// Whether to wrap the lines in their own titled card.
  final bool card;

  /// The roster's missed doses, a line of the health card; null is hidden.
  final int? missedDoses;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(memberViewProvider(memberId)).value;
    if (v == null) return const SizedBox.shrink();
    final l = context.l10n;
    String n(String k) => NumberFormat('#,##0', 'en').format(v.numbers[k]);
    if (group == MemberViewGroup.actions) {
      final actions = worldActions(context, v.actions);
      if (actions.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: ZadSpacing.lg),
        child: Wrap(
          key: const ValueKey<String>('member-view-actions'),
          spacing: ZadSpacing.sm,
          children: <Widget>[
            for (final WorldStatusAction a in actions)
              ActionChip(label: Text(a.label), onPressed: a.onTap),
          ],
        ),
      );
    }
    final keys = switch (group) {
      MemberViewGroup.money => <(String, String)>[
        ('spent_30d', l.wsNumSpent30d),
        ('goals_active', l.wsNumGoals),
      ],
      MemberViewGroup.health => <(String, String)>[
        ('medicines_active', l.wsMedicines),
        ('appointments_7d', l.wsNumAppts7d),
      ],
      _ => <(String, String)>[
        ('inventory_items', l.wsNumInventory),
        ('low_stock', l.wsLowStock),
      ],
    };
    final lines = <(String, String)>[
      for (final (key, label) in keys)
        if (v.numbers[key] != null) (label, n(key)),
      if (group == MemberViewGroup.health && missedDoses != null)
        (l.wsMemberMissed(missedDoses!), '$missedDoses'),
    ];
    if (lines.isEmpty) return const SizedBox.shrink();
    final rows = <Widget>[
      for (final (label, value) in lines)
        Padding(
          padding: const EdgeInsets.only(bottom: ZadSpacing.xs),
          child: Row(
            children: <Widget>[
              Expanded(child: Text(label, style: ZadType.bodyMedium)),
              Text(value, style: ZadType.titleSmall),
            ],
          ),
        ),
    ];
    if (!card) {
      return Column(
        key: ValueKey<String>('member-view-${group.name}'),
        children: rows,
      );
    }
    return KeyedSubtree(
      key: ValueKey<String>('member-view-${group.name}'),
      child: MemberCard(
        icon: switch (group) {
          MemberViewGroup.money => ZadIcons.wallet,
          MemberViewGroup.health => ZadIcons.pharmacy,
          _ => ZadIcons.home,
        },
        title: switch (group) {
          MemberViewGroup.money => 'الفلوس',
          MemberViewGroup.health => 'الصحة',
          _ => 'البيت',
        },
        children: rows,
      ),
    );
  }
}
