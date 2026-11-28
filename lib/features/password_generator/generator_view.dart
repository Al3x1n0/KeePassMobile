import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/ui/app_dialog.dart';
import '../../shared/ui/expandable_section.dart';
import '../../app/theme.dart';
import '../../app/database_navigation_shell.dart';
import '../../app/routes.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/database/database_errors.dart';
import '../../shared/database/database_session.dart';
import '../../shared/ui/app_snack_bar.dart';
import '../../shared/ui/group_destination_sheet.dart';
import '../../shared/ui/selection_sheet.dart';
import '../entry_edit/entry_edit_view_model.dart';
import 'generator_view_model.dart';
import 'password_generator.dart';

/// Generatore di password e passphrase (GeneratePasswordActivity di
/// Keepass2Android). "Usa" chiude la schermata restituendo il valore.
class GeneratorView extends ConsumerStatefulWidget {
  const GeneratorView({super.key, this.showDatabaseNavigation = false});

  final bool showDatabaseNavigation;

  /// Chiave del testo con il valore generato (per i test).
  static const valueKey = ValueKey('generator-value');

  @override
  ConsumerState<GeneratorView> createState() => _GeneratorViewState();
}

enum _GeneratorMode { password, passphrase, combined }

class _GeneratorViewState extends ConsumerState<GeneratorView> {
  late final TextEditingController _separator;
  late CharsetOptions _lastCharset;
  late PassphraseOptions _lastPassphrase;

  @override
  void initState() {
    super.initState();
    _separator = TextEditingController();
    _remember(ref.read(_provider).options);
  }

  void _remember(GeneratorOptions options) {
    _lastCharset = options.charset.copyWith(
      length: options.charset.isEnabled ? options.charset.length : 12,
      groups: options.charset.groups.isEmpty
          ? defaultGeneratorOptions.charset.groups
          : options.charset.groups,
    );
    _lastPassphrase = options.passphrase.copyWith(
      wordCount: options.passphrase.isEnabled
          ? options.passphrase.wordCount
          : 7,
    );
    _separator.text = options.passphrase.separator;
  }

  _GeneratorMode _mode(GeneratorOptions options) => options.charset.isEnabled
      ? (options.passphrase.isEnabled
            ? _GeneratorMode.combined
            : _GeneratorMode.password)
      : _GeneratorMode.passphrase;

  void _changeMode(_GeneratorMode mode) {
    final options = _options;
    if (options.charset.isEnabled &&
        options.charset.effectiveGroups.isNotEmpty) {
      _lastCharset = options.charset;
    }
    if (options.passphrase.isEnabled) _lastPassphrase = options.passphrase;
    _separator.text = _lastPassphrase.separator;
    _viewModel.update(
      GeneratorOptions(
        charset: _lastCharset.copyWith(
          length: mode == _GeneratorMode.passphrase ? 0 : _lastCharset.length,
        ),
        passphrase: _lastPassphrase.copyWith(
          wordCount: mode == _GeneratorMode.password
              ? 0
              : _lastPassphrase.wordCount,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _separator.dispose();
    super.dispose();
  }

  NotifierProvider<GeneratorViewModel, GeneratorState> get _provider =>
      widget.showDatabaseNavigation
      ? tabGeneratorViewModelProvider
      : generatorViewModelProvider;

  GeneratorViewModel get _viewModel => ref.read(_provider.notifier);

  GeneratorOptions get _options => ref.read(_provider).options;

  Future<void> _copy() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final timeout = await _viewModel.copy();
      if (!mounted || timeout == null) return;
      messenger.showAppSnackBar(
        SnackBar(content: Text(l10n.entryCopied(timeout.inSeconds))),
      );
    } on Object catch (error) {
      if (!mounted) return;
      messenger.showAppSnackBar(
        SnackBar(content: Text(describeDatabaseError(l10n, error))),
      );
    }
  }

  Future<void> _saveAsEntry() async {
    final file = ref.read(databaseSessionProvider)?.file;
    if (file == null || !ref.read(_provider).isValid) return;
    final groupId = await showGroupDestinationSheet(
      context,
      const [],
      creatingEntry: true,
    );
    if (!mounted ||
        groupId == null ||
        ref.read(databaseSessionProvider)?.file != file) {
      return;
    }
    context.push(
      AppRoutes.newEntry(groupId),
      extra: EntryCreationSource.generator,
    );
  }

  void _updateCharset(CharsetOptions charset) =>
      _viewModel.update(_options.copyWith(charset: charset));

  void _updatePassphrase(PassphraseOptions passphrase) =>
      _viewModel.update(_options.copyWith(passphrase: passphrase));

  void _toggleGroup(CharGroup group, bool selected) {
    final groups = {..._options.charset.groups};
    selected ? groups.add(group) : groups.remove(group);
    if (groups.isEmpty) return;
    _updateCharset(_options.charset.copyWith(groups: groups));
  }

  /// Chiede il nome e salva le opzioni correnti come profilo.
  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _ProfileNameDialog(),
    );
    if (name == null || !mounted) return;
    if (!_viewModel.saveProfile(name)) {
      messenger.showAppSnackBar(
        SnackBar(content: Text(l10n.generatorProfileReserved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(_provider);
    final charset = state.options.charset;
    final passphrase = state.options.passphrase;
    final profile = matchingProfile(
      state.options,
      custom: state.customProfiles,
    );

    return Scaffold(
      extendBody: widget.showDatabaseNavigation,
      appBar: AppBar(
        automaticallyImplyLeading: !widget.showDatabaseNavigation,
        title: Text(l10n.generatorTitle),
        actions: [
          if (widget.showDatabaseNavigation)
            IconButton(
              tooltip: l10n.generatorSaveAsEntry,
              icon: const Icon(Icons.save_outlined),
              onPressed: state.isValid ? _saveAsEntry : null,
            )
          else
            TextButton(
              onPressed: state.isValid ? () => context.pop(state.value) : null,
              child: Text(l10n.generatorUse),
            ),
        ],
      ),
      bottomNavigationBar: widget.showDatabaseNavigation
          ? DatabaseNavigationShell.bottomBar(context, generatorSelected: true)
          : null,
      body: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.m,
            AppSpacing.m,
            AppSpacing.m,
            AppSpacing.m +
                (widget.showDatabaseNavigation
                    ? MediaQuery.paddingOf(context).bottom
                    : 0),
          ),
          children: [
            SegmentedButton<_GeneratorMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: _GeneratorMode.password,
                  label: Text(l10n.entryPassword),
                ),
                ButtonSegment(
                  value: _GeneratorMode.passphrase,
                  label: Text(l10n.generatorPassphrase),
                ),
                ButtonSegment(
                  value: _GeneratorMode.combined,
                  label: Text(l10n.generatorCombined),
                ),
              ],
              selected: {_mode(state.options)},
              onSelectionChanged: (selection) => _changeMode(selection.single),
            ),
            const SizedBox(height: AppSpacing.m),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.m),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            state.isValid
                                ? TextSpan(
                                    children: [
                                      for (final char in state.value.split(''))
                                        TextSpan(
                                          text: char,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontFamily: 'monospace',
                                                color:
                                                    RegExp(r'[0-9]')
                                                        .hasMatch(char)
                                                    ? theme.colorScheme.primary
                                                    : RegExp(r'[^a-zA-Z]')
                                                          .hasMatch(char)
                                                    ? '[]{}()<>'.contains(char)
                                                          ? theme
                                                                .colorScheme
                                                                .error
                                                          : theme.brightness ==
                                                                Brightness.dark
                                                          ? AppGeneratorColors
                                                                .symbolDark
                                                          : AppGeneratorColors
                                                                .symbolLight
                                                    : theme
                                                          .colorScheme
                                                          .onSurface,
                                              ),
                                        ),
                                    ],
                                  )
                                : TextSpan(
                                    text: state.options.isValid
                                        ? l10n.generatorNoValue
                                        : l10n.generatorInvalid,
                                  ),
                            key: GeneratorView.valueKey,
                            style: state.isValid
                                ? theme.textTheme.titleMedium?.copyWith(
                                    fontFamily: 'monospace',
                                  )
                                : state.options.isValid
                                ? theme.textTheme.bodyMedium
                                : theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.error,
                                  ),
                          ),
                          if (state.isValid) ...[
                            const SizedBox(height: AppSpacing.xs),
                            LinearProgressIndicator(
                              value: (state.entropyBits / 128).clamp(0, 1),
                            ),
                            Text(
                              state.entropyBits < 40
                                  ? l10n.generatorStrengthLow
                                  : state.entropyBits < 80
                                  ? l10n.generatorStrengthMedium
                                  : l10n.generatorStrengthHigh,
                            ),
                            Text(
                              l10n.generatorEntropy(state.entropyBits.floor()),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (widget.showDatabaseNavigation)
                      IconButton(
                        tooltip: l10n.entryCopy(l10n.entryPassword),
                        icon: const Icon(Icons.content_copy_outlined),
                        onPressed: state.isValid ? _copy : null,
                      ),
                    IconButton(
                      tooltip: l10n.generatorRegenerate,
                      icon: const Icon(Icons.refresh),
                      onPressed: state.options.isValid
                          ? _viewModel.regenerate
                          : null,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.generatorProfile),
              subtitle: Text(profile ?? l10n.generatorProfileCustom),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final name = await showListSheet<String>(
                  context: context,
                  title: l10n.generatorProfile,
                  buildItems: (context) => [
                    for (final name in [
                      ...generatorProfiles.keys,
                      ...state.customProfiles.keys,
                    ])
                      ListTile(
                        title: Text(name),
                        subtitle: generatorProfiles.containsKey(name)
                            ? Text(_profileDescription(l10n, name))
                            : null,
                        selected: profile == name,
                        onTap: () => Navigator.of(context).pop(name),
                      ),
                  ],
                );
                if (!mounted || name == null || name.isEmpty) return;
                _viewModel.applyProfile(name);
                _remember(_options);
              },
            ),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: state.isValid ? _saveProfile : null,
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: Text(l10n.generatorSaveProfile),
                ),
                if (state.customProfiles.containsKey(profile))
                  IconButton(
                    tooltip: l10n.generatorRemoveProfile,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _viewModel.removeProfile(profile ?? ''),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            if (passphrase.isEnabled)
              _section(l10n.generatorPassphrase, [
                _QuantityControl(
                  label: l10n.generatorWordCount,
                  value: passphrase.wordCount,
                  maximum: AppLimits.generatedWords,
                  onChanged: (value) =>
                      _updatePassphrase(passphrase.copyWith(wordCount: value)),
                ),
                Wrap(
                  spacing: AppSpacing.s,
                  runSpacing: AppSpacing.s,
                  children: [
                    for (final (wordCase, label) in [
                      (WordCase.lowercase, l10n.generatorCaseLower),
                      (WordCase.uppercase, l10n.generatorCaseUpper),
                      (WordCase.pascalCase, l10n.generatorCasePascal),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: passphrase.wordCase == wordCase,
                        onSelected: (_) => _updatePassphrase(
                          passphrase.copyWith(wordCase: wordCase),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.m),
                Text(
                  l10n.generatorSeparator,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.s),
                _equalChips(['-', l10n.generatorSpace, '.', '_'], (
                  index,
                  label,
                ) {
                  final separator = ['-', ' ', '.', '_'][index];
                  return ChoiceChip(
                    showCheckmark: false,
                    label: label,
                    selected: passphrase.separator == separator,
                    onSelected: (_) {
                      _separator.text = separator;
                      _updatePassphrase(
                        passphrase.copyWith(separator: separator),
                      );
                    },
                  );
                }),
                const SizedBox(height: AppSpacing.s),
                TextField(
                  controller: _separator,
                  enableIMEPersonalizedLearning: false,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(AppLimits.wordSeparator),
                  ],
                  decoration: InputDecoration(
                    hintText: l10n.generatorSeparator,
                  ),
                  onChanged: (text) =>
                      _updatePassphrase(passphrase.copyWith(separator: text)),
                ),
              ]),
            if (charset.isEnabled)
              _section(l10n.entryPassword, [
                _QuantityControl(
                  label: l10n.generatorLength,
                  value: charset.length,
                  maximum: AppLimits.generatedLength,
                  onChanged: (value) =>
                      _updateCharset(charset.copyWith(length: value)),
                ),
                _equalChips(['A-Z', 'a-z', '0-9', '!@#'], (index, label) {
                  final group = [
                    CharGroup.upperCase,
                    CharGroup.lowerCase,
                    CharGroup.digits,
                    CharGroup.specials,
                  ][index];
                  return FilterChip(
                    showCheckmark: false,
                    tooltip: _groupLabel(l10n, group),
                    label: label,
                    selected: charset.groups.contains(group),
                    onSelected:
                        charset.groups.length == 1 &&
                            charset.groups.contains(group)
                        ? null
                        : (selected) => _toggleGroup(group, selected),
                  );
                }),
                ExpansionTile(
                  title: Text(l10n.generatorAdvanced),
                  children: [
                    for (final group in [
                      CharGroup.minus,
                      CharGroup.underline,
                      CharGroup.space,
                      CharGroup.brackets,
                      CharGroup.specialsExtended,
                    ])
                      CheckboxListTile(
                        title: Text(_groupLabel(l10n, group)),
                        subtitle: group == CharGroup.space
                            ? null
                            : Text(group.chars),
                        value: charset.groups.contains(group),
                        onChanged:
                            charset.groups.length == 1 &&
                                charset.groups.contains(group)
                            ? null
                            : (selected) =>
                                  _toggleGroup(group, selected ?? false),
                      ),
                    SwitchListTile(
                      title: Text(
                        l10n.generatorExcludeLookAlike(lookAlikeChars),
                      ),
                      value: charset.excludeLookAlike,
                      onChanged: (value) => _updateCharset(
                        charset.copyWith(excludeLookAlike: value),
                      ),
                    ),
                    SwitchListTile(
                      title: Text(l10n.generatorAtLeastOne),
                      value: charset.atLeastOneFromEachGroup,
                      onChanged: (value) => _updateCharset(
                        charset.copyWith(atLeastOneFromEachGroup: value),
                      ),
                    ),
                  ],
                ),
              ]),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) => ExpandableSection(
    title: title,
    collapsible: false,
    margin: const EdgeInsets.symmetric(vertical: AppSpacing.s),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.m,
          0,
          AppSpacing.m,
          AppSpacing.m,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ],
  );

  Widget _equalChips(
    List<String> labels,
    Widget Function(int, Widget) buildChip,
  ) => LayoutBuilder(
    builder: (context, constraints) {
      final style = Theme.of(context).textTheme.labelLarge;
      var labelWidth = 0.0;
      for (final label in labels) {
        final painter = TextPainter(
          text: TextSpan(text: label, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        if (painter.width > labelWidth) labelWidth = painter.width;
        painter.dispose();
      }
      final width = (labelWidth + AppSpacing.m * 2).clamp(
        0.0,
        constraints.maxWidth,
      );
      return Wrap(
        spacing: AppSpacing.s,
        runSpacing: AppSpacing.s,
        children: [
          for (var index = 0; index < labels.length; index++)
            SizedBox(
              width: width,
              child: buildChip(
                index,
                SizedBox(
                  width: width - AppSpacing.m * 2,
                  child: Text(
                    labels[index],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    softWrap: false,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );

  static String _profileDescription(AppLocalizations l10n, String name) =>
      switch (name) {
        'Simple12' => l10n.generatorProfileSimple,
        'Special12' => l10n.generatorProfileSpecial,
        'Password64' => l10n.generatorProfileLong,
        'Passphrase7' => l10n.generatorProfileWords,
        _ => l10n.generatorProfileCombined,
      };

  static String _groupLabel(AppLocalizations l10n, CharGroup group) =>
      switch (group) {
        CharGroup.upperCase => l10n.generatorUpperCase,
        CharGroup.lowerCase => l10n.generatorLowerCase,
        CharGroup.digits => l10n.generatorDigits,
        CharGroup.minus => l10n.generatorMinus,
        CharGroup.underline => l10n.generatorUnderline,
        CharGroup.space => l10n.generatorSpace,
        CharGroup.specials => l10n.generatorSpecials,
        CharGroup.specialsExtended => l10n.generatorSpecialsExtended,
        CharGroup.brackets => l10n.generatorBrackets(CharGroup.brackets.chars),
      };
}

class _QuantityControl extends StatefulWidget {
  const _QuantityControl({
    required this.label,
    required this.value,
    required this.maximum,
    required this.onChanged,
  });
  final String label;
  final int value;
  final int maximum;
  final ValueChanged<int> onChanged;

  @override
  State<_QuantityControl> createState() => _QuantityControlState();
}

class _QuantityControlState extends State<_QuantityControl> {
  late final TextEditingController _controller;
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '${widget.value}');
    _focus.addListener(_focusChanged);
  }

  void _focusChanged() {
    if (!_focus.hasFocus) _commit();
  }

  void _commit() {
    final value = (int.tryParse(_controller.text) ?? widget.value).clamp(
      1,
      widget.maximum,
    );
    _controller.text = '$value';
    if (value != widget.value) widget.onChanged(value);
  }

  @override
  void didUpdateWidget(covariant _QuantityControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value &&
        int.tryParse(_controller.text) != widget.value) {
      _controller.text = '${widget.value}';
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_focusChanged);
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(widget.label),
      Row(
        children: [
          IconButton(
            tooltip: '${widget.label} −',
            icon: const Icon(Icons.remove),
            onPressed: widget.value > 1
                ? () => widget.onChanged(widget.value - 1)
                : null,
          ),
          Expanded(
            child: Semantics(
              label: widget.label,
              child: TextField(
                key: ValueKey('generator-quantity-${widget.maximum}'),
                controller: _controller,
                focusNode: _focus,
                enableIMEPersonalizedLearning: false,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                decoration: const InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                ),
                onTap: () => _controller.selection = TextSelection(
                  baseOffset: 0,
                  extentOffset: _controller.text.length,
                ),
                onChanged: (text) {
                  final value = int.tryParse(text);
                  if (value != null && value >= 1 && value <= widget.maximum) {
                    widget.onChanged(value);
                  }
                },
                onEditingComplete: () {
                  _commit();
                  _focus.unfocus();
                },
                onTapOutside: (_) => _focus.unfocus(),
              ),
            ),
          ),
          IconButton(
            tooltip: '${widget.label} +',
            icon: const Icon(Icons.add),
            onPressed: widget.value < widget.maximum
                ? () => widget.onChanged(widget.value + 1)
                : null,
          ),
        ],
      ),
      Slider(
        min: 1,
        max: widget.maximum.toDouble(),
        divisions: widget.maximum - 1,
        label: '${widget.value}',
        value: widget.value.clamp(1, widget.maximum).toDouble(),
        semanticFormatterCallback: (value) =>
            '${widget.label}: ${value.round()}',
        onChanged: (value) => widget.onChanged(value.round()),
      ),
    ],
  );
}

/// Nome del profilo da salvare.
class _ProfileNameDialog extends StatefulWidget {
  const _ProfileNameDialog();

  @override
  State<_ProfileNameDialog> createState() => _ProfileNameDialogState();
}

class _ProfileNameDialogState extends State<_ProfileNameDialog> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    Navigator.of(context).pop(_name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppDialog(
      title: Text(l10n.generatorSaveProfile),
      body: Text(l10n.dialogProfileBody),
      content: TextField(
        controller: _name,
        autofocus: true,
        enableIMEPersonalizedLearning: false,
        inputFormatters: [
          LengthLimitingTextInputFormatter(AppLimits.fieldName),
        ],
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(labelText: l10n.generatorProfileName),
      ),
      actions: [
        AppDialogAction(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        AppDialogAction(onPressed: _save, child: Text(l10n.entryEditSave)),
      ],
    );
  }
}
