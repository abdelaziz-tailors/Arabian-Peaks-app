import 'package:arabian_peaks_app/core/helpers/utils/preferences_helper.dart';
import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/booking/screens/company_booking_screen.dart';
import 'package:arabian_peaks_app/features/booking/widgets/bookings_app_bar.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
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
    final String? role = PreferencesHelper.getUserRole();
    final bool isCompany = role != null && role != 'normal';
    return Scaffold(
      appBar: const BookingsAppBar(),
      body:
          isCompany
              ? CompanyBookingScreen(showIcon: false, showAppBar: false)
              : RefreshIndicator(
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
                        Tab(text: context.strings.all),
                        Tab(text: context.strings.pending),
                        Tab(text: context.strings.confirmed),
                        Tab(text: context.strings.completed),
                        Tab(text: context.strings.canceled),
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
                          _buildTabScreen(''),
                          _buildTabScreen('pending'),
                          _buildTabScreen('confirmed'),
                          _buildTabScreen('completed'),
                          _buildTabScreen('cancelled'),
                        ],
                      ),
                    ),
                  ],
                ),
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
      child: AllPageScreen(status: status),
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
