import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/database/database_errors.dart';
import '../../shared/database/database_session.dart';
import '../../shared/settings/app_settings.dart';
import '../../shared/storage/file_storage.dart';
import '../../shared/storage/remote_storage.dart';
import '../../shared/ui/app_snack_bar.dart';
import '../../shared/ui/demo_database_dialog.dart';
import '../../shared/ui/speed_dial.dart';
import '../unlock/relock.dart';
import '../unlock/unlock_view_model.dart';
import 'demo_database.dart';
import 'recent_files.dart';

/// Scelta del database: file recenti e apertura di un nuovo file
/// (FileSelectActivity di Keepass2Android). Dopo un blocco apre subito lo
/// sblocco dello stesso database ([relockProvider]).
class FileSelectView extends ConsumerStatefulWidget {
  const FileSelectView({
    super.key,
    this.additional = false,
    this.openRecentOnStartup = false,
  });
  final bool additional;
  final bool openRecentOnStartup;

  @override
  ConsumerState<FileSelectView> createState() => _FileSelectViewState();
}

// Conservato nel container dell'app anche quando la scelta file viene rimossa.
final _initialDatabaseOpenProvider = Provider((ref) => _InitialDatabaseOpen());

class _InitialDatabaseOpen {
  bool consumed = false;
}

class _FileSelectViewState extends ConsumerState<FileSelectView>
    with SingleTickerProviderStateMixin {
  bool _menuOpen = false;
  late final AnimationController _menuController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reopenAfterLock());
    _menuController = createSpeedDialController(this);
  }

  @override
  void dispose() {
    _menuController.dispose();
    super.dispose();
  }

  void _closeMenu() {
    if (_menuOpen) {
      setState(() => _menuOpen = false);
      _menuController.reverse();
    }
  }

  void _toggleMenu() {
    setState(() => _menuOpen = !_menuOpen);
    if (_menuOpen) {
      _menuController.forward();
    } else {
      _menuController.reverse();
    }
  }

  void _reopenAfterLock() {
    if (!mounted || widget.additional) return;
    final initial = ref.read(_initialDatabaseOpenProvider);
    final firstLaunch = !initial.consumed;
    initial.consumed = true;
    var args = ref.read(relockProvider.notifier).take();
    if (args == null && firstLaunch && widget.openRecentOnStartup) {
      final settings = ref.read(appSettingsProvider);
      final recent = ref.read(recentFilesRepositoryProvider).load().firstOrNull;
      if (settings.rememberRecentFiles && recent != null) {
        args = UnlockArgs(
          database: PickedFile(ref: recent.database),
          keyFile: settings.rememberKeyFile && recent.keyFile != null
              ? PickedFile(ref: recent.keyFile!)
              : null,
          lockGeneration: ref
              .read(databaseSessionProvider.notifier)
              .lockGeneration,
        );
      }
    }
    if (args != null) {
      context.push(AppRoutes.unlock, extra: args);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final recents = ref.watch(recentFilesProvider);
    ref.listen(relockProvider, (_, next) {
      if (next != null) _reopenAfterLock();
    });

    final media = MediaQuery.of(context);
    final bottomClearance = 56.0 + media.padding.bottom;
    final menuActions = [
      if (!widget.additional)
        SpeedDialAction(
          heroTag: 'file-select-menu-${l10n.fileSelectNewDatabase}-${widget.additional}',
          label: l10n.fileSelectNewDatabase,
          icon: const Icon(Icons.note_add_outlined),
          onPressed: () => context.push(AppRoutes.createDatabase),
        ),
      SpeedDialAction(
        heroTag: 'file-select-menu-${l10n.fileSelectOpenFile}-${widget.additional}',
        label: l10n.fileSelectOpenFile,
        icon: const Icon(Icons.folder_open),
        onPressed: _openFile,
      ),
      SpeedDialAction(
        heroTag: 'file-select-menu-${l10n.remoteOpenTitle}-${widget.additional}',
        label: l10n.remoteOpenTitle,
        icon: const Icon(Icons.cloud_outlined),
        onPressed: () => context.push(
          widget.additional
              ? AppRoutes.additionalRemote
              : AppRoutes.remoteOpen,
        ),
      ),
    ];

        final content = SafeArea(
          bottom: false,
          child: recents.isEmpty
              ? LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: bottomClearance),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: math.max(
                          0,
                          constraints.maxHeight - bottomClearance,
                        ),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.l),
                          child: Text(
                            l10n.fileSelectNoRecent,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.only(bottom: bottomClearance),
                  itemCount: recents.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.m,
                          AppSpacing.m,
                          AppSpacing.m,
                          AppSpacing.s,
                        ),
                        child: Semantics(
                          header: true,
                          child: Text(
                            l10n.fileSelectRecentFiles,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                      );
                    }
                    final recent = recents[index - 1];
                    final remote = RemoteStorage.handles(recent.database);
                    final demo = ref
                        .read(demoDatabaseRepositoryProvider)
                        .isDemo(recent.database);
                    return ListTile(
                      leading: Icon(
                        remote
                            ? Icons.cloud_outlined
                            : Icons.description_outlined,
                      ),
                      title: Text(recent.database.name),
                      subtitle: demo
                          ? Text(l10n.demoDatabaseSubtitle)
                          : remote
                          ? Text(Uri.tryParse(recent.database.uri)?.host ?? '')
                          : null,
                      trailing: widget.additional
                          ? null
                          : IconButton(
                              tooltip: l10n.fileSelectRemove,
                              icon: const Icon(Icons.close),
                              onPressed: () async {
                                if (demo) {
                                  final confirmed =
                                      await showDemoDatabaseRemovalDialog(
                                        context,
                                      );
                                  if (!confirmed || !context.mounted) return;
                                }
                                try {
                                  await ref
                                      .read(recentFilesProvider.notifier)
                                      .forget(recent);
                                } on Exception {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context)
                                        .showAppSnackBar(
                                          SnackBar(
                                            content: Text(l10n.errorGeneric),
                                          ),
                                        );
                                  }
                                }
                              },
                            ),
                      onTap: () => context.push(
                        widget.additional
                            ? AppRoutes.additionalUnlock
                            : AppRoutes.unlock,
                        extra: UnlockArgs(
                          additional: widget.additional,
                          lockGeneration: ref
                              .read(databaseSessionProvider.notifier)
                              .lockGeneration,
                          database: PickedFile(ref: recent.database),
                          keyFile: switch (recent.keyFile) {
                            final key? => PickedFile(ref: key),
                            null => null,
                          },
                        ),
                      ),
                    );
                  },
                ),
        );

        return PopScope(
          canPop: !_menuOpen,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _closeMenu();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text(l10n.fileSelectTitle),
              actions: [
                if (!widget.additional)
                  IconButton(
                    tooltip: l10n.settingsTitle,
                    icon: const Icon(Icons.settings_outlined),
                    onPressed: () => context.push(AppRoutes.appSettings),
                  ),
              ],
            ),
            floatingActionButton: SpeedDialFab(
              heroTag: 'file-select-toggle-${widget.additional}',
              open: _menuOpen,
              onPressed: _toggleMenu,
              tooltip: _menuOpen ? l10n.close : l10n.fileSelectOpenMenu,
              icon: const Icon(Icons.folder_outlined),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
            body: SpeedDialOverlay(
              open: _menuOpen,
              controller: _menuController,
              onClose: _closeMenu,
              actions: menuActions,
              heroTagPrefix: 'file-select-menu-${widget.additional}',
              child: content,
            ),
          ),
        );
  }

  Future<void> _openFile() async {
    final l10n = AppLocalizations.of(context);
    try {
      final picked = await ref.read(filePickerServiceProvider).pick();
      if (picked == null || !mounted) return;
      if (!picked.persistent) {
        ScaffoldMessenger.of(context).showAppSnackBar(
          SnackBar(content: Text(l10n.fileSelectNotPersistent)),
        );
      }
      await context.push(
        widget.additional ? AppRoutes.additionalUnlock : AppRoutes.unlock,
        extra: UnlockArgs(
          database: picked,
          additional: widget.additional,
          lockGeneration: ref
              .read(databaseSessionProvider.notifier)
              .lockGeneration,
        ),
      );
    } on Exception catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showAppSnackBar(
        SnackBar(content: Text(describeFilePickError(l10n, error))),
      );
    }
  }
}
