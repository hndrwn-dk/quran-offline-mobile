import 'package:flutter/material.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/quran_script_text.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';

class TextSettingsDialog extends ConsumerStatefulWidget {
  const TextSettingsDialog({super.key});

  @override
  ConsumerState<TextSettingsDialog> createState() => _TextSettingsDialogState();
}

class _TextSettingsDialogState extends ConsumerState<TextSettingsDialog> {
  double _currentArabicSize = 24.0;
  double _currentTranslationSize = 16.0;
  bool _showTransliteration = false;
  bool _showTranslation = true;
  bool _showTafsir = false;
  String _currentLanguage = 'en';
  QuranScript _currentScript = QuranScript.uthmani;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsProvider);
    _currentArabicSize = settings.arabicFontSize;
    _currentTranslationSize = settings.translationFontSize;
    _showTransliteration = settings.showTransliteration;
    _showTranslation = settings.showTranslation;
    _showTafsir = settings.showTafsir;
    _currentLanguage = settings.language;
    _currentScript = settings.quranScript;
  }

  String _getLanguageName(String lang, String appLanguage) {
    return switch (lang) {
      'id' => AppLocalizations.getSettingsText('language_name_indonesian', appLanguage),
      'en' => AppLocalizations.getSettingsText('language_name_english', appLanguage),
      'zh' => AppLocalizations.getSettingsText('language_name_chinese', appLanguage),
      'ja' => AppLocalizations.getSettingsText('language_name_japanese', appLanguage),
      'ur' => AppLocalizations.getSettingsText('language_name_urdu', appLanguage),
      _ => lang,
    };
  }

  Future<void> _applySettings() async {
    final settings = ref.read(settingsProvider);
    if (_currentArabicSize != settings.arabicFontSize) {
      await ref.read(settingsProvider.notifier).updateArabicFontSize(_currentArabicSize);
    }
    if (_currentTranslationSize != settings.translationFontSize) {
      await ref.read(settingsProvider.notifier).updateTranslationFontSize(_currentTranslationSize);
    }
    if (_showTransliteration != settings.showTransliteration) {
      await ref.read(settingsProvider.notifier).updateShowTransliteration(_showTransliteration);
    }
    if (_showTranslation != settings.showTranslation) {
      await ref.read(settingsProvider.notifier).updateShowTranslation(_showTranslation);
    }
    if (_showTafsir != settings.showTafsir) {
      await ref.read(settingsProvider.notifier).updateShowTafsir(_showTafsir);
    }
    if (_currentScript != settings.quranScript) {
      await ref.read(settingsProvider.notifier).updateQuranScript(_currentScript);
    }
    if (_currentLanguage != settings.language) {
      await ref.read(settingsProvider.notifier).updateLocale(_currentLanguage);
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  _TextSettingsLayout _layoutFor(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    if (height < 640) {
      return const _TextSettingsLayout(
        sheetHeightFactor: 0.94,
        horizontalPadding: 20,
        sectionGap: 12,
        cardRadius: 18,
        compactToggles: true,
      );
    }
    if (height < 800) {
      return const _TextSettingsLayout(
        sheetHeightFactor: 0.90,
        horizontalPadding: 20,
        sectionGap: 16,
        cardRadius: 20,
        compactToggles: true,
      );
    }
    return const _TextSettingsLayout(
      sheetHeightFactor: 0.86,
      horizontalPadding: 20,
      sectionGap: 18,
      cardRadius: 20,
      compactToggles: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final settings = ref.watch(settingsProvider);
    final appLanguage = settings.appLanguage;
    final layout = _layoutFor(context);
    final viewHeight = MediaQuery.sizeOf(context).height;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final sheetHeight = (viewHeight * layout.sheetHeightFactor)
        .clamp(360.0, viewHeight - MediaQuery.paddingOf(context).top - 16);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        height: sheetHeight,
        decoration: BoxDecoration(
          color: colorScheme.canvas,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppTheme.sheetRadius),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                layout.horizontalPadding,
                12,
                layout.horizontalPadding,
                layout.sectionGap,
              ),
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 5,
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppLocalizations.getSettingsText('text_settings_title', appLanguage),
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: layout.horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _SettingsCard(
                      colorScheme: colorScheme,
                      radius: layout.cardRadius,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _FontSizeSlider(
                            label: AppLocalizations.getSettingsText(
                              'text_settings_arabic_size',
                              appLanguage,
                            ),
                            value: _currentArabicSize,
                            min: 16,
                            max: 48,
                            divisions: 32,
                            sizeLabel: AppLocalizations.getSettingsText(
                              'text_settings_size_label',
                              appLanguage,
                            ),
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                            onChanged: (value) => setState(() => _currentArabicSize = value),
                          ),
                          _SettingsDivider(colorScheme: colorScheme),
                          _FontSizeSlider(
                            label: AppLocalizations.getSettingsText(
                              'text_settings_translation_size',
                              appLanguage,
                            ),
                            value: _currentTranslationSize,
                            min: 12,
                            max: 32,
                            divisions: 20,
                            sizeLabel: AppLocalizations.getSettingsText(
                              'text_settings_size_label',
                              appLanguage,
                            ),
                            colorScheme: colorScheme,
                            textTheme: textTheme,
                            onChanged: (value) =>
                                setState(() => _currentTranslationSize = value),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: layout.sectionGap),
                    _SettingsCard(
                      colorScheme: colorScheme,
                      radius: layout.cardRadius,
                      child: _ScriptPicker(
                        value: _currentScript,
                        appLanguage: appLanguage,
                        onChanged: (value) =>
                            setState(() => _currentScript = value),
                      ),
                    ),
                    SizedBox(height: layout.sectionGap),
                    _SettingsCard(
                      colorScheme: colorScheme,
                      radius: layout.cardRadius,
                      padding: EdgeInsets.zero,
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          childrenPadding: EdgeInsets.zero,
                          shape: const RoundedRectangleBorder(),
                          collapsedShape: const RoundedRectangleBorder(),
                          title: Text(
                            AppLocalizations.getSettingsText('language_title', appLanguage),
                            style: textTheme.titleSmall?.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          subtitle: Text(
                            _getLanguageName(_currentLanguage, appLanguage),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          children: VerseTranslation.codes.map((lang) {
                            return RadioListTile<String>(
                              title: Text(_getLanguageName(lang, appLanguage)),
                              value: lang,
                              groupValue: _currentLanguage,
                              dense: true,
                              visualDensity: VisualDensity.compact,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _currentLanguage = value);
                                }
                              },
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    SizedBox(height: layout.sectionGap),
                    _SettingsCard(
                      colorScheme: colorScheme,
                      radius: layout.cardRadius,
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _CompactSwitchTile(
                            title: AppLocalizations.getSettingsText(
                              'show_transliteration_title',
                              appLanguage,
                            ),
                            value: _showTransliteration,
                            compact: layout.compactToggles,
                            onChanged: (value) =>
                                setState(() => _showTransliteration = value),
                          ),
                          _SettingsDivider(colorScheme: colorScheme),
                          _CompactSwitchTile(
                            title: AppLocalizations.getSettingsText(
                              'show_translation_title',
                              appLanguage,
                            ),
                            value: _showTranslation,
                            compact: layout.compactToggles,
                            onChanged: (value) =>
                                setState(() => _showTranslation = value),
                          ),
                          _SettingsDivider(colorScheme: colorScheme),
                          _CompactSwitchTile(
                            title: AppLocalizations.getSettingsText(
                              'show_tafsir_title',
                              appLanguage,
                            ),
                            value: _showTafsir,
                            compact: layout.compactToggles,
                            onChanged: (value) => setState(() => _showTafsir = value),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: layout.sectionGap),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                layout.horizontalPadding,
                8,
                layout.horizontalPadding,
                12 + safeBottom,
              ),
              color: colorScheme.canvas,
              child: FilledButton(
                onPressed: _applySettings,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  textStyle: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: Text(AppLocalizations.getSettingsText('apply', appLanguage)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Arabic script for the Reader and Juz view, each option labelled in its
/// own script so the reader sees the difference before applying.
class _ScriptPicker extends StatelessWidget {
  const _ScriptPicker({
    required this.value,
    required this.appLanguage,
    required this.onChanged,
  });

  final QuranScript value;
  final String appLanguage;
  final ValueChanged<QuranScript> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.getSettingsText('text_settings_script', appLanguage),
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            AppLocalizations.getSettingsText(
              'text_settings_script_subtitle',
              appLanguage,
            ),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final script in QuranScript.values) ...[
                if (script != QuranScript.values.first) const SizedBox(width: 10),
                Expanded(
                  child: _ScriptOption(
                    script: script,
                    selected: script == value,
                    label: AppLocalizations.getSettingsText(
                      script == QuranScript.indopak
                          ? 'script_indopak'
                          : 'script_uthmani',
                      appLanguage,
                    ),
                    onTap: () => onChanged(script),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ScriptOption extends StatelessWidget {
  const _ScriptOption({
    required this.script,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final QuranScript script;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sample = QuranScriptText.bismillah(script);
    final foreground = selected ? colorScheme.primary : colorScheme.onSurface;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected
            ? colorScheme.primary.withValues(alpha: 0.08)
            : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? colorScheme.primary : colorScheme.hairline,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          key: Key('script_option_${script.name}'),
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              children: [
                // Scale the sample down to fit the tile so the whole
                // bismillah stays visible in the wider IndoPak font.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    sample.text,
                    maxLines: 1,
                    softWrap: false,
                    textDirection: TextDirection.rtl,
                    style: QuranArabicText.arabicDisplayStyle(
                      fontSize: sample.fontSize(17),
                      color: foreground,
                      height: 1.6,
                      fontFamily: sample.fontFamily,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(
                    color: foreground,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TextSettingsLayout {
  const _TextSettingsLayout({
    required this.sheetHeightFactor,
    required this.horizontalPadding,
    required this.sectionGap,
    required this.cardRadius,
    required this.compactToggles,
  });

  final double sheetHeightFactor;
  final double horizontalPadding;
  final double sectionGap;
  final double cardRadius;
  final bool compactToggles;
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.colorScheme,
    required this.radius,
    required this.child,
    this.padding = const EdgeInsets.symmetric(vertical: 4),
  });

  final ColorScheme colorScheme;
  final double radius;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colorScheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  const _SettingsDivider({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 16,
      color: colorScheme.hairline,
    );
  }
}

class _FontSizeSlider extends StatelessWidget {
  const _FontSizeSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.sizeLabel,
    required this.colorScheme,
    required this.textTheme,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String sizeLabel;
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '$sizeLabel: ${value.toInt()}',
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                min.toInt().toString(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Expanded(
                child: Slider(
                  value: value,
                  min: min,
                  max: max,
                  divisions: divisions,
                  label: value.toInt().toString(),
                  onChanged: onChanged,
                ),
              ),
              Text(
                max.toInt().toString(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactSwitchTile extends StatelessWidget {
  const _CompactSwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    this.compact = false,
    this.trailing,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool compact;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SwitchListTile(
      title: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
      value: value,
      dense: compact,
      visualDensity: compact ? VisualDensity.compact : VisualDensity.standard,
      // Compact rows keep a little vertical room so the switch does not
      // touch the hairlines between rows (the sheet body scrolls).
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onChanged: onChanged,
    );
  }
}
