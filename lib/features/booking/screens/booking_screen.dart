import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/booking/screens/company_booking_screen.dart';
import 'package:arabian_peaks_app/features/booking/widgets/bookings_app_bar.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../widgets/all_page_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BookingsAppBar(),
      body: Consumer<BookingController>(
        builder: (_, controller, _) {
          return controller.currentMainTab == 1? CompanyBookingScreen(
            showIcon: false,
            showAppBar: false,
          ): RefreshIndicator(
            backgroundColor: ColorResources.primaryColor2700,
            color: Colors.white,
            onRefresh: () async {
              await Provider.of<BookingController>(
                context,
                listen: false,
              ).fetchReservations(context, status: '');
            },
            child: Column(
              children: [
                TabBar(
                  controller: _tabController,
                  indicatorColor: ColorResources.primaryColor2700,
                  labelColor: ColorResources.primaryColor2700,
                  unselectedLabelColor: Colors.black54,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: [
                    Tab(text: '${getTranslated("all", context)}'),
                    Tab(text: '${getTranslated("pending", context)}'),
                    Tab(text: '${getTranslated("confirmed", context)}'),
                    Tab(text: '${getTranslated("completed", context)}'),
                    Tab(text: '${getTranslated("canceled", context)}'),
                  ],
                  onTap: (val) {
                    Provider.of<BookingController>(
                      context,
                      listen: false,
                    ).bookingReservationModel?.data?.clear();
                  },
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildTabScreen(''), // استخدم دالة لإضافة RefreshIndicator
                      _buildTabScreen('pending'),
                      _buildTabScreen('confirmed'),
                      _buildTabScreen('completed'),
                      _buildTabScreen('cancelled'),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  Widget _buildTabScreen(String status) {
    return RefreshIndicator(
      backgroundColor: ColorResources.primaryColor2700,
      color: Colors.white,
      onRefresh: () async {
        await Provider.of<BookingController>(
          context,
          listen: false,
        ).fetchReservations(context, status: status);
      },
      child: AllPageScreen(status: status), // تأكد أن الشاشة تحتوي على ListView
    );
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "pending":
        return ColorResources.pending;
      case 'upcoming':
        return ColorResources.upcoming;
      case 'ongoing':
        return Colors.green.withValues(alpha: 0.5);
      case 'completed':
        return ColorResources.completed;
      case 'confirmed':
        return ColorResources.confirmedColor;
      default:
        return const Color(0xffFBFCC5).withValues(alpha: 0.5); // Default color
    }
  }
}
