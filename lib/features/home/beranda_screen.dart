import 'dart:async';
import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/support_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/widgets/floating_nav_bar.dart';
import 'package:quran_offline/core/utils/responsive.dart';
import 'package:quran_offline/features/home/widgets/home_collection_section.dart';
import 'package:quran_offline/features/home/widgets/home_backdrop.dart';
import 'package:quran_offline/features/home/widgets/home_hero_card.dart';
import 'package:quran_offline/features/home/widgets/home_search_section.dart';
import 'package:quran_offline/features/home/widgets/home_whats_new_card.dart';
import 'package:quran_offline/features/read/widgets/last_read_card.dart';
import 'package:quran_offline/features/read/widgets/weekly_reflection_card.dart';
import 'package:quran_offline/features/settings/about_screen.dart';
import 'package:quran_offline/features/settings/settings_screen.dart';
import 'package:quran_offline/features/support/support_heart_mark.dart';
import 'package:quran_offline/features/support/support_sheet.dart';

class BerandaScreen extends ConsumerStatefulWidget {
  const BerandaScreen({super.key});

  @override
  ConsumerState<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends ConsumerState<BerandaScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(ref.read(readingCoverageProvider).onHomeVisible());
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final appLanguage = settings.appLanguage;
    final colorScheme = Theme.of(context).colorScheme;
    final isLargeScreen = Responsive.isLargeScreen(context);

    // Home sections carry a 10dp side inset (half the column gap); the body
    // adds the rest of the screen gutter: 20dp on phones, 32dp on wide layouts.
    const phoneBody = Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeHeroCard(),
          HomeWhatsNewCard(),
          LastReadCard(forHome: true),
          HomeSearchSection(),
          WeeklyReflectionCard(forHome: true),
          HomeCollectionSection(),
          SizedBox(height: 8),
        ],
      ),
    );

    const tabletBody = Padding(
      padding: EdgeInsets.fromLTRB(22, 0, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeHeroCard(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeWhatsNewCard(),
                    LastReadCard(forHome: true),
                    HomeSearchSection(),
                    WeeklyReflectionCard(forHome: true),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeCollectionSection(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: HomeBackdrop.topTint(colorScheme),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 48,
        centerTitle: false,
        backgroundColor: HomeBackdrop.topTint(colorScheme),
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: HomeBackdrop.overlayStyle(colorScheme),
        flexibleSpace: HomeBackdrop.cornerArcFlexibleSpace(colorScheme),
        leadingWidth: 48,
        leading: IconButton(
          icon: const AppIcon(AppIcons.menu),
          iconSize: 22,
          tooltip:
              AppLocalizations.getSettingsText('about_header', appLanguage),
          onPressed: () {
            Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                builder: (context) => const AboutScreen(),
              ),
            );
          },
        ),
        actions: [
          SupportAppBarButton(
            tooltip: AppLocalizations.supportTooltip(appLanguage),
            onPressed: () => showSupportSheet(context),
          ),
          IconButton(
            icon: const AppIcon(AppIcons.settings),
            iconSize: 22,
            tooltip:
                AppLocalizations.getSettingsText('settings_title', appLanguage),
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      const SettingsScreen(showBackButton: true),
                ),
              );
            },
          ),
        ],
      ),
      body: HomeBackdrop(
        child: FloatingNavBarInset(
          child: SafeArea(
            top: false,
            bottom: false,
            child: SingleChildScrollView(
              child: isLargeScreen ? tabletBody : phoneBody,
            ),
          ),
        ),
      ),
    );
  }
}
