import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/dashboard_module/presentation/screen/dashboard_screen.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/screens/edit_watch_list_screen_container.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen_container.dart';
import 'package:watch_list_app/utils/app_routes.dart';

void main() {
  runApp(Root());
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          initialRoute: AppRoutes.dashboardScreen,
          routes: {
            AppRoutes.dashboardScreen: (context) => const DashboardScreen(),
            AppRoutes.watchlistScreen: (context) => const WatchlistScreenContainer(),
            AppRoutes.editWatchListScreen: (context) => const EditWatchListScreenContainer(),
          },
          theme: ThemeData(
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15.r),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: 10.0.w,
                  vertical: 10.0.h,
                ),
              ),
            ),
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15.r),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: 10.0.w,
                  vertical: 10.0.h,
                ),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 10.h,
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(15.r),
              ),
            ),
          ),
        );
      },
    );
  }
}
