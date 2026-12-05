/// «السكر والأنسولين» (بند ٥٠). Monitoring and records for the doctor: no
/// diagnosis, no dose suggestion, no forbidden food.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/glucose/presentation/glucose_care_screen.dart';
import 'package:zad/features/glucose/presentation/glucose_danger_screen.dart';
import 'package:zad/features/glucose/presentation/glucose_dialogs.dart';
import 'package:zad/features/glucose/presentation/glucose_month_section.dart';
import 'package:zad/features/glucose/presentation/glucose_settings_screens.dart';
import 'package:zad/shared/glucose/application/glucose_controller.dart';
import 'package:zad/shared/glucose/data/meter_scanner.dart';
import 'package:zad/shared/glucose/domain/glucose.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';
import 'package:zad/shared/quota/presentation/photo_fallback.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';

/// Opens the screen.
Future<void> showGlucoseScreen(BuildContext context) => Navigator.of(context)
    .push<void>(MaterialPageRoute<void>(builder: (_) => const GlucoseScreen()));

Future<void> _push(BuildContext context, Widget screen) =>
    Navigator.of(context)
        .push<void>(MaterialPageRoute<void>(builder: (_) => screen));

/// The screen.
class GlucoseScreen extends ConsumerWidget {
  /// Creates it.
  const new({super.key});

  Future<void> _addReading(BuildContext context, WidgetRef ref) async {
    final unit = ref.read(glucoseControllerProvider).data.settings.unit;
    if (unit == null) return;
    final entry = await showReadingDialog(context, unit: unit);
    if (entry == null || !context.mounted) return;
    await _save(context, ref, entry);
  }

  /// A photo only fills the confirm dialog. Nothing is saved or alerted
  /// unless the patient confirms the value, unit and time.
  Future<void> _fromPhoto(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final unit = ref.read(glucoseControllerProvider).data.settings.unit;
    if (unit == null) return;
    MeterRead? read;
    ServerRefusal? refusal;
    try {
      final image = await ref
          .read(receiptCameraProvider)
          .capture(ReceiptImageSource.camera);
      if (image == null) return;
      read = await ref.read(meterScanProvider)(image);
    } on Object catch (e) {
      debugPrint('meter read failed: $e');
      refusal = serverRefusal(e);
    }
    if (!context.mounted) return;
    // Unread, or in the other unit: typed by hand, never converted.
    if (read == null || (read.unit != null && read.unit != unit)) {
      // A capped or unavailable photo says so; typing opens either way.
      ScaffoldMessenger.of(context).showSnackBar(
        refusal != null
            ? photoFallbackSnack(context, refusal)
            : SnackBar(
                content: Text(read == null ? l.glUnclear : l.glOtherUnit),
              ),
      );
      await _addReading(context, ref);
      return;
    }
    final now = DateTime.now();
    final parts = read.time?.split(':');
    var at = parts == null
        ? now
        : DateTime(
            now.year,
            now.month,
            now.day,
            int.parse(parts[0]),
            int.parse(parts[1]),
          );
    if (at.isAfter(now)) at = now;
    final entry = await showReadingDialog(
      context,
      unit: unit,
      initialValue: read.value,
      initialAt: at,
    );
    if (entry == null || !context.mounted) return;
    await _save(context, ref, entry, fromPhoto: true);
  }

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    ReadingEntry entry, {
    bool fromPhoto = false,
  }) async {
    final saved = await ref
        .read(glucoseControllerProvider.notifier)
        .addReading(
          value: entry.value,
          at: entry.at,
          context: entry.context,
          fromPhoto: fromPhoto,
        );
    final danger = saved.danger;
    if (danger == null || !context.mounted) return;
    final again = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => GlucoseDangerScreen(
          reading: saved.reading,
          danger: danger,
          settings: ref.read(glucoseControllerProvider).data.settings,
        ),
      ),
    );
    if ((again ?? false) && context.mounted) await _addReading(context, ref);
  }

  Future<void> _addDose(BuildContext context, WidgetRef ref) async {
    final entry = await showDoseDialog(
      context,
      data: ref.read(glucoseControllerProvider).data,
    );
    if (entry == null) return;
    await ref
        .read(glucoseControllerProvider.notifier)
        .addDose(
          kind: entry.kind,
          units: entry.units,
          at: entry.at,
          regimenId: entry.regimenId,
          site: entry.site,
          confirmedDuplicate: entry.confirmedDuplicate,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final view = ref.watch(glucoseControllerProvider);
    final data = view.data;
    final settings = data.settings;
    final controller = ref.read(glucoseControllerProvider.notifier);
    final when = DateFormat('d/M  HH:mm', context.dateLocale);
    final muted = ZadType.labelSmall.copyWith(color: ZadColors.inkMuted);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.glTitle),
        actions: <Widget>[
          IconButton(
            tooltip: l.glCareTitle,
            onPressed: () => _push(context, const GlucoseCareScreen()),
            icon: const Icon(Icons.volunteer_activism_outlined),
          ),
          if (settings.enabled && !data.minor)
            IconButton(
              tooltip: l.glSharing,
              onPressed: () => _push(context, const GlucoseSharingScreen()),
              icon: const Icon(Icons.people_outline),
            ),
          if (settings.enabled && !data.minor)
            IconButton(
              tooltip: l.glSettings,
              onPressed: () =>
                  _push(context, GlucoseSettingsScreen(settings: settings)),
              icon: const Icon(Icons.tune),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView(
          padding: const EdgeInsets.all(ZadSpacing.gutter),
          children: <Widget>[
            Text(l.glNotMedical, style: muted),
            const SizedBox(height: ZadSpacing.md),
            if (view.loading)
              const Center(child: CircularProgressIndicator())
            else if (!settings.enabled) ...<Widget>[
              Text(l.glIntro),
              if (view.failed) Text(l.glLoadFailed, style: muted),
              const SizedBox(height: ZadSpacing.md),
              if (data.minor)
                Text(l.glGuardianOnly)
              else
                FilledButton(
                  onPressed: () => tryGlucoseWrite(
                    context,
                    () => controller.commit(
                      'health.glucose_enabled',
                      <String, dynamic>{'on': true},
                    ),
                  ),
                  child: Text(l.glTurnOn),
                ),
            ] else ...<Widget>[
              if (view.failed) Text(l.glOfflineCopy, style: muted),
              if (settings.unit == null)
                _Notice(text: l.glChooseUnit)
              else if (!settings.alertsReady)
                _Notice(text: l.glAlertOff),
              if (mealQuestionDue(data, DateTime.now()))
                _Notice(text: '${l.glAteQuestion} ${l.glAteQuestionBody}'),
              for (final r in data.regimens)
                if (r.penExpiresOn != null &&
                    DateTime.now().isAfter(r.penExpiresOn!))
                  _Notice(text: l.glPenExpired(r.name)),
              Wrap(
                spacing: ZadSpacing.sm,
                runSpacing: ZadSpacing.sm,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: settings.unit == null
                        ? null
                        : () => _addReading(context, ref),
                    icon: const Icon(Icons.add),
                    label: Text(l.glAddReading),
                  ),
                  OutlinedButton.icon(
                    onPressed: settings.unit == null
                        ? null
                        : () => _fromPhoto(context, ref),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l.glPhoto),
                  ),
                  OutlinedButton(
                    onPressed: () => _addDose(context, ref),
                    child: Text(l.glAddDose),
                  ),
                  OutlinedButton(
                    onPressed: () => unawaited(controller.logMeal()),
                    child: Text(l.glAte),
                  ),
                ],
              ),
              Text(l.glPhotoPrivacy, style: muted),
              _Heading(l.glReadings),
              if (data.readings.isEmpty) Text(l.glNoReadings),
              for (final r in data.readings.take(20))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(r.shown, textDirection: TextDirection.ltr),
                  subtitle: Text(
                    '${when.format(r.at.toLocal())} · '
                    '${readingContextName(l, r.context)}',
                  ),
                  trailing: IconButton(
                    tooltip: l.glRemove,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      if (await askGlucose(context, l.glRemoveAsk)) {
                        await controller.deleteReading(r.id);
                      }
                    },
                  ),
                ),
              _Heading(l.glDoses),
              if (data.doses.isEmpty) Text(l.glNoDoses),
              for (final d in data.doses.take(10))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    '${l.glUnitsCount(formatHealthNumber(d.units))} · '
                    '${insulinKindName(l, d.kind)}',
                  ),
                  subtitle: Text(
                    '${when.format(d.at.toLocal())}'
                    '${d.site == null ? '' : ' · ${siteName(l, d.site!)}'}',
                  ),
                  trailing: IconButton(
                    tooltip: l.glRemove,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      if (await askGlucose(context, l.glRemoveAsk)) {
                        await controller.deleteDose(d.id);
                      }
                    },
                  ),
                ),
              _Heading(l.glRegimen),
              for (final r in data.regimens)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${r.name} · ${insulinKindName(l, r.kind)}'),
                  subtitle: Text(
                    <String>[
                      if (r.units != null)
                        l.glUnitsCount(formatHealthNumber(r.units!)),
                      ...r.times,
                      if (r.penExpiresOn != null)
                        l.glPenUntil(
                          DateFormat(
                            'd/M',
                            context.dateLocale,
                          ).format(r.penExpiresOn!),
                        ),
                    ].join(' · '),
                  ),
                  onTap: () => _push(context, RegimenScreen(regimen: r)),
                ),
              TextButton.icon(
                onPressed: () => _push(context, const RegimenScreen()),
                icon: const Icon(Icons.add),
                label: Text(l.glAddRegimen),
              ),
              GlucoseMonthSection(data: data),
              if (!data.minor)
                TextButton(
                  onPressed: () async {
                    if (await askGlucose(context, l.glTurnOffAsk) &&
                        context.mounted) {
                      await tryGlucoseWrite(
                        context,
                        () => controller.commit(
                          'health.glucose_enabled',
                          <String, dynamic>{'on': false},
                        ),
                      );
                    }
                  },
                  child: Text(l.glTurnOff),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: ZadSpacing.lg, bottom: ZadSpacing.sm),
    child: Text(text, style: ZadType.titleSmall),
  );
}

class _Notice extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: ZadSpacing.md),
    child: Padding(
      padding: const EdgeInsets.all(ZadSpacing.md),
      child: Text(text),
    ),
  );
}
