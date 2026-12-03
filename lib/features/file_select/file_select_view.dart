import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/database/database_errors.dart';
import '../../shared/storage/file_storage.dart';
import '../../shared/database/database_session.dart';
import '../../shared/storage/remote_storage.dart';
import '../../shared/settings/app_settings.dart';
import '../../shared/ui/app_snack_bar.dart';
import '../../shared/ui/demo_database_dialog.dart';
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

class _FileSelectViewState extends ConsumerState<FileSelectView> {
  bool _menuOpen = false;

  void _closeMenu() {
    if (_menuOpen) setState(() => _menuOpen = false);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reopenAfterLock());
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final theme = Theme.of(context);
        final fabTheme = theme.floatingActionButtonTheme;
        final media = MediaQuery.of(context);
        final labelStyle =
            fabTheme.extendedTextStyle ?? theme.textTheme.labelLarge!;
        final textStyle = media.boldText
            ? labelStyle.copyWith(fontWeight: FontWeight.bold)
            : labelStyle;
        final iconSize = fabTheme.iconSize ?? AppFileSelectLayout.fabIconSize;
        final labels = [
          if (!widget.additional) l10n.fileSelectNewDatabase,
          l10n.fileSelectOpenFile,
          l10n.remoteOpenTitle,
        ];
        final labelChrome =
            AppFileSelectLayout.fabPadding.horizontal + iconSize + AppSpacing.s;
        final painter = TextPainter(
          textDirection: Directionality.of(context),
          textScaler: media.textScaler,
          locale: Localizations.localeOf(context),
        );
        var labelWidth = 0.0;
        for (final label in labels) {
          painter.text = TextSpan(text: label, style: textStyle);
          painter.layout();
          labelWidth = math.max(labelWidth, painter.width);
        }
        labelWidth = math.min(
          labelWidth.ceilToDouble(),
          math.max(
            0,
            constraints.maxWidth -
                media.padding.horizontal -
                AppSpacing.m * 2 -
                labelChrome,
          ),
        );
        final buttonHeights = <String, double>{};
        for (final label in labels) {
          painter.text = TextSpan(text: label, style: textStyle);
          painter.layout(maxWidth: labelWidth);
          buttonHeights[label] = math.max(
            AppFileSelectLayout.fabMinHeight,
            painter.height.ceilToDouble() + AppSpacing.s * 2,
          );
        }
        painter.dispose();
        final menuHeight =
            buttonHeights.values.fold<double>(
              0,
              (sum, height) => sum + height,
            ) +
            labels.length * AppSpacing.s;
        final bottomClearance = 56.0 + media.padding.bottom;
        final menuMaxHeight = math.max(
          AppFileSelectLayout.fabMinHeight,
          constraints.maxHeight -
              media.padding.vertical -
              media.viewInsets.bottom -
              kToolbarHeight -
              AppSpacing.m * 2,
        );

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
            floatingActionButton: FloatingActionButton(
              tooltip: l10n.fileSelectOpenMenu,
              heroTag: 'file-select-toggle-${widget.additional}',
              onPressed: () => setState(() => _menuOpen = !_menuOpen),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                ),
                child: Icon(
                  _menuOpen ? Icons.close : Icons.folder_outlined,
                  key: ValueKey(_menuOpen),
                ),
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
            body: Stack(
              children: [
                Positioned.fill(child: content),
                Positioned.fill(
                  child: IgnorePointer(
                    ignoring: !_menuOpen,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _closeMenu,
                      child: AnimatedOpacity(
                        opacity: _menuOpen ? 1 : 0,
                        duration: const Duration(milliseconds: 220),
                        child: ColoredBox(
                          color: theme.colorScheme.scrim.withValues(
                            alpha: 0.32,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  end: AppSpacing.m + media.padding.right,
                  bottom: media.padding.bottom + AppSpacing.m,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AnimatedSize(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.bottomRight,
                        child: SizedBox(
                          height: _menuOpen
                              ? math.min(menuMaxHeight, menuHeight)
                              : 0,
                          child: SingleChildScrollView(
                            reverse: true,
                            primary: false,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 160),
                              opacity: _menuOpen ? 1 : 0,
                              child: IgnorePointer(
                                ignoring: !_menuOpen,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    for (final item in [
                                      if (!widget.additional)
                                        (
                                          l10n.fileSelectNewDatabase,
                                          Icons.note_add_outlined,
                                          () => context.push(
                                            AppRoutes.createDatabase,
                                          ),
                                        ),
                                      (
                                        l10n.fileSelectOpenFile,
                                        Icons.folder_open,
                                        _openFile,
                                      ),
                                      (
                                        l10n.remoteOpenTitle,
                                        Icons.cloud_outlined,
                                        () => context.push(
                                          widget.additional
                                              ? AppRoutes.additionalRemote
                                              : AppRoutes.remoteOpen,
                                        ),
                                      ),
                                    ])
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: AppSpacing.s,
                                        ),
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxWidth:
                                                media.size.width -
                                                media.padding.horizontal -
                                                AppSpacing.m * 2,
                                          ),
                                          child: SizedBox(
                                            height: math.max(
                                              56,
                                              buttonHeights[item.$1]!,
                                            ),
                                            child: FloatingActionButton.extended(
                                              heroTag:
                                                  'file-select-menu-${item.$1}-${widget.additional}',
                                              onPressed: () {
                                                _closeMenu();
                                                item.$3();
                                              },
                                              icon: Icon(item.$2),
                                              label: SizedBox(
                                                width: labelWidth,
                                                child: Text(
                                                  item.$1,
                                                  softWrap: true,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (_menuOpen)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.s),
                          child: FloatingActionButton(
                            tooltip: l10n.close,
                            heroTag: 'file-select-close-${widget.additional}',
                            onPressed: _closeMenu,
                            backgroundColor: theme.colorScheme.surface,
                            foregroundColor: theme.colorScheme.primary,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 180),
                              transitionBuilder: (child, animation) =>
                                  FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: animation,
                                      child: child,
                                    ),
                                  ),
                              child: const Icon(
                                Icons.close,
                                key: ValueKey('close'),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
