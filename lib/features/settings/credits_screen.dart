import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/constants/app_credits.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:quran_offline/features/home/widgets/home_backdrop.dart';
import 'package:quran_offline/features/settings/settings_link_actions.dart';
import 'package:quran_offline/features/settings/widgets/settings_menu_app_bar.dart';
import 'package:quran_offline/features/settings/widgets/settings_sections.dart';

/// Every source the app uses, each row linking to its page or licence.
class CreditsScreen extends ConsumerWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(settingsProvider).appLanguage;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    String text(String key) => AppLocalizations.getSettingsText(key, lang);

    return Scaffold(
      backgroundColor: HomeBackdrop.topTint(colorScheme),
      appBar: const SettingsMenuAppBar(),
      body: HomeBackdrop(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            16,
            8,
            16,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      text('data_sources_title'),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    text('credits_intro'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.45,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            for (final section in AppCredits.sections) ...[
              SettingsSectionCard(
                title: text(section.titleKey),
                children: [
                  for (final entry in section.entries)
                    _CreditRow(
                      title: entry.name,
                      subtitle: entry.detail,
                      trailing: AppIcons.external,
                      onTap: () =>
                          SettingsLinkActions.openCredit(context, entry.url),
                    ),
                ],
              ),
              const SizedBox(height: 14),
            ],
            SettingsSectionCard(
              title: text('credits_section_software'),
              children: [
                _CreditRow(
                  title: text('credits_licenses_title'),
                  subtitle: text('credits_licenses_subtitle'),
                  trailing: AppIcons.chevronRight,
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: 'Quran Offline',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CreditRow extends StatelessWidget {
  const _CreditRow({
    required this.title,
    required this.trailing,
    required this.onTap,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final AppIconData trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 13,
                height: 1.35,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
      trailing: AppIcon(trailing, size: 18),
      onTap: onTap,
    );
  }
}
