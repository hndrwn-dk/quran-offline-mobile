import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/notifications/notification_navigation_handler.dart';
import 'package:quran_offline/core/providers/last_read_provider.dart';
import 'package:quran_offline/core/providers/reflection_pick_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/tab_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/system_bottom_inset.dart';
import 'package:quran_offline/core/widgets/floating_nav_bar.dart';
import 'package:quran_offline/core/widgets/home_widget_navigation.dart';
import 'package:quran_offline/core/widgets/home_widget_sync.dart';
import 'package:quran_offline/features/dua/dua_screen.dart';
import 'package:quran_offline/features/home/beranda_screen.dart';
import 'package:quran_offline/features/library/my_library_screen.dart';
import 'package:quran_offline/features/read/read_screen.dart';
import 'package:quran_offline/features/search/search_screen.dart';
import 'package:quran_offline/features/audio/global_recitation_bar.dart';
import 'package:quran_offline/features/audio/audio_download_notifications.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      registerNotificationNavigationHandler(context, ref);
      HomeWidgetNavigation.register(context, ref);
      HomeWidgetSync.updateFromRef(ref);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HomeWidgetNavigation.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      HomeWidgetSync.updateFromRef(ref);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(lastReadProvider, (_, __) {
      HomeWidgetSync.updateFromRef(ref);
    });
    ref.listen(settingsProvider, (_, __) {
      HomeWidgetSync.updateFromRef(ref);
    });
    ref.listen(reflectionPickProvider, (_, __) {
      HomeWidgetSync.updateFromRef(ref);
    });

    final currentIndex = ref.watch(currentTabProvider);
    final settings = ref.watch(settingsProvider);
    final appLanguage = settings.appLanguage;
    final keyboardOpen = imeVisible(MediaQuery.of(context));

    return AudioDownloadNotifications(
      child: Scaffold(
        extendBody: true,
        resizeToAvoidBottomInset: true,
        body: FloatingNavBarVisibility(
          visible: !keyboardOpen,
          child: IndexedStack(
            index: currentIndex,
            children: const [
              BerandaScreen(),
              ReadScreen(),
              SearchScreen(),
              DuaScreen(),
              MyLibraryScreen(),
            ],
          ),
        ),
        bottomNavigationBar: keyboardOpen
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const GlobalRecitationBar(padForSystemBottomInset: false),
                  FloatingNavBar(
                    selectedIndex: currentIndex,
                    onDestinationSelected: (index) {
                      if (index != currentIndex) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      }
                      ref.read(currentTabProvider.notifier).state = index;
                    },
                    destinations: [
                      FloatingNavDestination(
                        key: const Key('nav_home'),
                        icon: AppIcons.home,
                        selectedIcon: AppIcons.home,
                        label: AppLocalizations.getNavMenuText(
                            'home', appLanguage),
                      ),
                      FloatingNavDestination(
                        key: const Key('nav_read'),
                        icon: AppIcons.book,
                        selectedIcon: AppIcons.book,
                        label: AppLocalizations.getNavMenuText(
                            'read', appLanguage),
                      ),
                      FloatingNavDestination(
                        key: const Key('nav_search'),
                        icon: AppIcons.search,
                        selectedIcon: AppIcons.search,
                        label: AppLocalizations.getNavMenuText(
                          'search',
                          appLanguage,
                        ),
                      ),
                      FloatingNavDestination(
                        key: const Key('nav_explore'),
                        icon: AppIcons.explore,
                        selectedIcon: AppIcons.explore,
                        label:
                            AppLocalizations.getNavMenuText('dua', appLanguage),
                      ),
                      FloatingNavDestination(
                        key: const Key('nav_library'),
                        icon: AppIcons.bookmark,
                        selectedIcon: AppIcons.bookmark,
                        label: AppLocalizations.getNavMenuText(
                          'library',
                          appLanguage,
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
