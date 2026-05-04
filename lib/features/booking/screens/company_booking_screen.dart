import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../widgets/all_page_screen.dart';

class CompanyBookingScreen extends StatefulWidget {
  const CompanyBookingScreen({
    super.key,
    this.showIcon = true,
    this.showAppBar = true,
  });
  final bool showIcon, showAppBar;

  @override
  State<CompanyBookingScreen> createState() => _CompanyBookingScreenState();
}

class _CompanyBookingScreenState extends State<CompanyBookingScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.showAppBar
              ? CustomAppBar(
                showIcon: widget.showIcon,

                title: context.strings.booking,
              )
              : null,
      body: RefreshIndicator(
        backgroundColor: ColorResources.primaryColor2700,
        color: Colors.white,
        onRefresh: () async {
          await Provider.of<BookingController>(
            context,
            listen: false,
          ).fetchCompanyReservations(context);
        },
        child: Column(
          children: [
            Expanded(
              child: _buildTabScreen(''), // استخدم دالة لإضافة RefreshIndicator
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
        ).fetchCompanyReservations(context);
      },
      child: AllPageScreen(
        status: status,
        isCompany: true,
      ), // تأكد أن الشاشة تحتوي على ListView
    );
  }
}
