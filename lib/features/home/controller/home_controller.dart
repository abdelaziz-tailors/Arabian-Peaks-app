import 'package:arabian_peaks_app/features/booking/screens/booking_screen.dart';
import 'package:arabian_peaks_app/features/profile/screens/profile_screen.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import  'package:flutter/material.dart';

import '../../wishlist/screens/wishlist_screen.dart';
import '../domain/domain/home_repo_interface.dart';
import '../screens/home_screen.dart';

class HomeController with ChangeNotifier{
  HomeRepositoryInterface homeRepoInterface ;
  HomeController({required this.homeRepoInterface});
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  final List<Widget> screens = [
    const HomeScreen(),
     BookingScreen(),
    const WishlistScreen(),
     ProfileScreen(),
  ];



  final List<dynamic> iconList = [
    Images.homeIcon, // المتجر
    Images.calendarNav,
    Images.favoriteNav, // التوقع
    Images.profileNav,
  ];

  final List<dynamic> iconListActive = [
    'assets/svg/home-3.svg', // المتجر
    'assets/svg/calendar-2.svg',
    'assets/svg/like-2.svg', // التوقع
    'assets/svg/profile-2.svg',
  ];

}