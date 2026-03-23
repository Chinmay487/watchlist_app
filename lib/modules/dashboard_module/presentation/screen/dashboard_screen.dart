import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen_container.dart';
import 'package:watch_list_app/utils/strings.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: [
            const WatchlistScreenContainer(),
          ][currentIndex],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 5.0.w),
          child: BottomNavigationBar(
            backgroundColor: Color(0xffEEEEEE),
            elevation: 0.0,
            unselectedItemColor: Colors.grey,
            selectedItemColor: Colors.black,
            selectedLabelStyle: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 10.sp,
            ),
            unselectedLabelStyle: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w700,
              fontSize: 10.sp,
            ),
            currentIndex: currentIndex,
            onTap: (value) {
              // currentIndex = value;
              // NOTE : For Demo purpose only setting currentIndex to 0 as no design provided for other screens
              currentIndex = 0;
              setState(() {});
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_border_outlined),
                label: AppStrings.watchList,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: AppStrings.orders,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bolt_sharp),
                label: AppStrings.gtt,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work_outline_rounded),
                label: AppStrings.portfolio,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_balance_wallet_outlined),
                label: AppStrings.funds,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_2_outlined),
                label: AppStrings.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
