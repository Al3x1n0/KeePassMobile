import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/export/export_view_model.dart';
import '../l10n/app_localizations.dart';
import '../shared/database/database_session.dart';
import '../shared/database/external_change.dart';
import '../shared/storage/file_storage.dart';
import '../shared/ui/app_dialog.dart';
import 'router.dart';

/// Domanda "Sincronizzare?" di Keepass2Android (`SaveDb.cs`) sopra la
/// schermata in cui si sta salvando. Senza scelta: annulla.
ExternalChangeResolver externalChangeDialog(Ref ref) => (file) async {
  final context = ref
      .read(routerProvider)
      .routerDelegate
      .navigatorKey
      .currentContext;
  if (context == null || !context.mounted) return ExternalChangeChoice.cancel;
  final l10n = AppLocalizations.of(context);
  final choice = await showDialog<ExternalChangeChoice>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AppDialog(
      icon: const Icon(Icons.sync_problem_outlined),
      title: Text(l10n.externalChangeTitle),
      body: Text(l10n.externalChangeBody(file.name)),
      actions: [
        AppDialogAction(
          onPressed: () =>
              Navigator.of(context).pop(ExternalChangeChoice.cancel),
          child: Text(l10n.externalChangeCancel),
        ),
        AppDialogAction(
          onPressed: () =>
              Navigator.of(context).pop(ExternalChangeChoice.overwrite),
          child: Text(l10n.externalChangeOverwrite),
        ),
        AppDialogAction(
          onPressed: () =>
              Navigator.of(context).pop(ExternalChangeChoice.synchronize),
          child: Text(l10n.externalChangeSynchronize),
        ),
      ],
    ),
  );
  return choice ?? ExternalChangeChoice.cancel;
};

/// Consente l'export dei byte cifrati verificati anche se la sessione si blocca.
DatabaseRecoveryHandler databaseRecoveryDialog(Ref ref) => (file, bytes) async {
  final context = ref
      .read(routerProvider)
      .routerDelegate
      .navigatorKey
      .currentContext;
  if (context == null || !context.mounted) return;
  final storage = ref.read(fileStorageProvider);
  var failed = false;
  while (true) {
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context);
    final export = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AppDialog(
          icon: const Icon(Icons.warning_amber_rounded),
          title: Text(l10n.exportTitle),
          body: Text(
            '${l10n.errorSaveRecovery}${failed ? '\n${l10n.errorSaveFailed}' : ''}',
          ),
          actions: [
            AppDialogAction(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.close),
            ),
            AppDialogAction(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.exportTitle),
            ),
          ],
        ),
      ),
    );
    if (export != true) return;
    try {
      final created = await storage.create(
        suggestedName: exportFileName(file.name),
        bytes: bytes,
      );
      if (created == null) continue;
      try {
        final written = await storage.read(created);
        if (!listEquals(written.bytes, bytes)) throw const FileWriteException();
      } finally {
        await storage.release(created);
      }
      return;
    } on Object {
      failed = true;
    }
  }
};
