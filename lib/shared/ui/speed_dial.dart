import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

/// Voce espandibile dello Speed Dial associato al FAB principale.
class SpeedDialAction {
  const SpeedDialAction({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.heroTag,
  });

  final String label;
  final Widget icon;
  final VoidCallback onPressed;
  final Object? heroTag;
}

/// Crea l'[AnimationController] condiviso con i tempi standard dello Speed Dial.
AnimationController createSpeedDialController(TickerProvider vsync) =>
    AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 320),
      reverseDuration: const Duration(milliseconds: 180),
    );

/// FAB principale che alterna l'icona di apertura e di chiusura dello Speed Dial.
class SpeedDialFab extends StatelessWidget {
  const SpeedDialFab({
    super.key,
    required this.open,
    required this.onPressed,
    required this.tooltip,
    required this.icon,
    this.closeIcon = const Icon(Icons.close),
    this.heroTag,
  });

  final bool open;
  final VoidCallback? onPressed;
  final String tooltip;
  final Widget icon;
  final Widget closeIcon;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FloatingActionButton(
      heroTag: heroTag,
      onPressed: onPressed,
      tooltip: tooltip,
      backgroundColor: open ? theme.colorScheme.surface : null,
      foregroundColor: open ? theme.colorScheme.primary : null,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: KeyedSubtree(
          key: ValueKey(open),
          child: open ? closeIcon : icon,
        ),
      ),
    );
  }
}

/// Sovrappone scrim oscurato e pila di FAB estesi a larghezza uniforme sopra [child].
class SpeedDialOverlay extends StatelessWidget {
  const SpeedDialOverlay({
    super.key,
    required this.open,
    required this.controller,
    required this.onClose,
    required this.actions,
    required this.child,
    this.heroTagPrefix = 'speed-dial',
  });

  final bool open;
  final AnimationController controller;
  final VoidCallback onClose;
  final List<SpeedDialAction> actions;
  final Widget child;
  final String heroTagPrefix;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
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
      final labelChrome =
          AppFileSelectLayout.fabPadding.horizontal + iconSize + AppSpacing.s;
      final painter = TextPainter(
        textDirection: Directionality.of(context),
        textScaler: media.textScaler,
        locale: Localizations.localeOf(context),
      );
      var labelWidth = 0.0;
      for (final action in actions) {
        painter.text = TextSpan(text: action.label, style: textStyle);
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
      final buttonHeights = <double>[];
      for (final action in actions) {
        painter.text = TextSpan(text: action.label, style: textStyle);
        painter.layout(maxWidth: labelWidth);
        buttonHeights.add(
          math.max(
            AppFileSelectLayout.fabMinHeight,
            painter.height.ceilToDouble() + AppSpacing.s * 2,
          ),
        );
      }
      painter.dispose();

      final menuMaxHeight = math.max(
        AppFileSelectLayout.fabMinHeight,
        constraints.maxHeight -
            media.padding.bottom -
            media.viewInsets.bottom -
            AppSpacing.m * 2 -
            AppFileSelectLayout.fabMinHeight -
            AppSpacing.s,
      );
      final isRtl = Directionality.of(context) == TextDirection.rtl;

      return Stack(
        children: [
          Positioned.fill(child: child),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !open,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onClose,
                child: FadeTransition(
                  opacity: CurvedAnimation(
                    parent: controller,
                    curve: Curves.easeInOut,
                  ),
                  child: ColoredBox(
                    color: theme.colorScheme.scrim.withValues(alpha: 0.32),
                  ),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            end:
                AppSpacing.m +
                (isRtl ? media.padding.left : media.padding.right),
            bottom:
                media.padding.bottom +
                AppSpacing.m +
                AppFileSelectLayout.fabMinHeight +
                AppSpacing.s,
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, menuChild) => Visibility(
                visible: open || !controller.isDismissed,
                maintainState: true,
                maintainAnimation: true,
                maintainSize: true,
                maintainSemantics: true,
                child: menuChild!,
              ),
              child: IgnorePointer(
                ignoring: !open,
                child: ExcludeSemantics(
                  excluding: !open,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: menuMaxHeight),
                    child: SingleChildScrollView(
                      reverse: true,
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (
                            var index = 0;
                            index < actions.length;
                            index++
                          )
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
                                  height: buttonHeights[index],
                                  child: AnimatedBuilder(
                                    animation: controller,
                                    child: FloatingActionButton.extended(
                                      heroTag:
                                          actions[index].heroTag ??
                                          '$heroTagPrefix-$index',
                                      onPressed: () {
                                        onClose();
                                        actions[index].onPressed();
                                      },
                                      icon: actions[index].icon,
                                      label: SizedBox(
                                        width: labelWidth,
                                        child: Text(
                                          actions[index].label,
                                          softWrap: true,
                                        ),
                                      ),
                                    ),
                                    builder: (context, fabChild) {
                                      final delay =
                                          ((actions.length - index - 1) /
                                              actions.length) *
                                          .2;
                                      final t =
                                          ((controller.value - delay) /
                                                  (1 - delay))
                                              .clamp(0.0, 1.0);
                                      final animation = CurvedAnimation(
                                        parent: AlwaysStoppedAnimation(t),
                                        curve: Curves.easeOutBack,
                                      );
                                      final fade = CurvedAnimation(
                                        parent: AlwaysStoppedAnimation(t),
                                        curve: Curves.easeOut,
                                      );
                                      return FadeTransition(
                                        opacity: fade,
                                        child: SlideTransition(
                                          position: Tween<Offset>(
                                            begin: const Offset(0.14, 0),
                                            end: Offset.zero,
                                          ).animate(animation),
                                          textDirection:
                                              Directionality.of(context),
                                          child: ScaleTransition(
                                            alignment: isRtl
                                                ? Alignment.centerLeft
                                                : Alignment.centerRight,
                                            scale: animation,
                                            child: fabChild,
                                          ),
                                        ),
                                      );
                                    },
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
          ),
        ],
      );
    },
  );
}
