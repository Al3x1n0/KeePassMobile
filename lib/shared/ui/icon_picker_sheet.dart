import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kpasslib/kpasslib.dart';

import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../database/item_edits.dart';
import '../storage/file_storage.dart';
import 'icon_crop_editor.dart';
import 'entry_icon.dart';
import 'selection_sheet.dart';

/// Apre la scelta di un'icona standard, personalizzata o importata.
Future<IconChoice?> showIconPickerSheet({
  required BuildContext context,
  required KdbxIcon selected,
  KdbxDatabase? database,
}) => showListSheet<IconChoice>(
  context: context,
  title: AppLocalizations.of(context).entryEditChooseIcon,
  buildItems: (_) => [_IconPicker(selected: selected, database: database)],
);

class _IconPicker extends ConsumerStatefulWidget {
  const _IconPicker({required this.selected, required this.database});

  final KdbxIcon selected;
  final KdbxDatabase? database;

  @override
  ConsumerState<_IconPicker> createState() => _IconPickerState();
}

class _IconPickerState extends ConsumerState<_IconPicker> {
  bool busy = false;
  String? error;

  Future<void> _import() async {
    if (busy) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      busy = true;
      error = null;
    });
    ui.Image? image;
    try {
      final storage = ref.read(fileStorageProvider);
      final file = await ref
          .read(filePickerServiceProvider)
          .pick(imagesOnly: true);
      if (file == null) return;
      unawaited(storage.release(file.ref));
      if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
      final bytes = file.bytes;
      if (bytes == null) {
        setState(() => error = l10n.iconImportReadError);
        return;
      }
      if (bytes.length > iconSourceMaxBytes) {
        setState(() => error = l10n.iconImportTooLarge);
        return;
      }
      try {
        image = await decodeIconSource(bytes);
      } catch (_) {
        if (mounted && ModalRoute.isCurrentOf(context) == true) {
          setState(() => error = l10n.iconImportUnsupported);
        }
        return;
      }
      if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
      final encoded = await showDialog<Uint8List>(
        context: context,
        builder: (_) => IconCropEditor(image: image!),
      );
      if (encoded == null ||
          !mounted ||
          ModalRoute.isCurrentOf(context) != true) {
        return;
      }
      Navigator.pop(
        context,
        IconChoice(
          icon: widget.selected,
          customId: KdbxUuid.random(
            prohibited: widget.database?.meta.customIcons.keys.toSet() ?? {},
          ),
          data: encoded,
        ),
      );
    } on KdbxResourceLimitError {
      if (mounted && ModalRoute.isCurrentOf(context) == true) {
        setState(() => error = l10n.iconImportTooLarge);
      }
    } catch (_) {
      if (mounted && ModalRoute.isCurrentOf(context) == true) {
        setState(() => error = l10n.iconImportReadError);
      }
    } finally {
      image?.dispose();
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.image_outlined),
          title: Text(l10n.iconImport),
          onTap: busy ? null : _import,
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.m),
            child: Semantics(
              liveRegion: true,
              child: Text(
                error!,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.error),
              ),
            ),
          ),
        GridView.extent(
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
          maxCrossAxisExtent: AppSpacing.l * 2,
          children: [
            for (final entry
                in (widget.database?.meta.customIcons.entries ??
                    <MapEntry<KdbxUuid, KdbxCustomIcon>>[]))
              IconButton(
                tooltip: l10n.iconCustom,
                icon: CustomIconPreview(bytes: entry.value.data),
                onPressed: () => Navigator.pop(
                  context,
                  IconChoice(icon: widget.selected, customId: entry.key),
                ),
              ),
            for (final icon in KdbxIcon.values)
              IconButton(
                tooltip: l10n.entryEditIconNumber(icon.index),
                isSelected: icon == widget.selected,
                color: icon == widget.selected ? scheme.primary : null,
                icon: Icon(kdbxIconData(icon)),
                onPressed: () => Navigator.pop(context, IconChoice(icon: icon)),
              ),
          ],
        ),
      ],
    );
  }
}

/// Anteprima di un'icona personalizzata decodificata in memoria.
class CustomIconPreview extends StatefulWidget {
  const CustomIconPreview({super.key, required this.bytes});
  final List<int> bytes;
  @override
  State<CustomIconPreview> createState() => _CustomIconPreviewState();
}

class _CustomIconPreviewState extends State<CustomIconPreview> {
  ui.Image? image;
  int generation = 0;
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant CustomIconPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.bytes, widget.bytes)) {
      generation++;
      image?.dispose();
      image = null;
      _load();
    }
  }

  Future<void> _load() async {
    final currentGeneration = generation;
    if (widget.bytes.isEmpty || widget.bytes.length > 1024 * 1024) return;
    ui.Codec? codec;
    try {
      codec = await ui.instantiateImageCodec(
        Uint8List.fromList(widget.bytes),
        targetWidth: 96,
        targetHeight: 96,
      );
      final frame = await codec.getNextFrame();
      if (!mounted || currentGeneration != generation) {
        frame.image.dispose();
        return;
      }
      setState(() => image = frame.image);
    } catch (_) {
    } finally {
      codec?.dispose();
    }
  }

  @override
  void dispose() {
    generation++;
    image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => image == null
      ? const Icon(Icons.image_not_supported_outlined)
      : RawImage(image: image, width: 24, height: 24);
}
