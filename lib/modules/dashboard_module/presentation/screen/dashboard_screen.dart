import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/watchlist_module/datasource/datasource/watchlist_stream_datasource.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/repository/watch_list_data_repository_impl.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen_container.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/bloc/watchlist_bloc.dart';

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
              currentIndex = 0;
              setState(() {});
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_border_outlined),
                label: "Watchlist",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: "Orders",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bolt_sharp),
                label: "GTT+",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work_outline_rounded),
                label: "Portfolio",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_balance_wallet_outlined),
                label: "Funds",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_2_outlined),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
