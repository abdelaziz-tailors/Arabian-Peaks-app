import 'package:arabian_peaks_app/features/notification/controller/notification_controller.dart';
import 'package:arabian_peaks_app/features/search/controller/search_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/images.dart';
import '../../auth/controller/auth_controller.dart';
import '../../boats/controller/boats_controller.dart';
import '../../boats/screens/best_boats.dart';
import '../../boats/screens/recommended_boats.dart';
import '../../notification/screens/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    fcm();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthController>(context, listen: false).getCountry(context);
      Provider.of<NotificationController>(
        context,
        listen: false,
      ).fetchNotification(context);
      final boatsController = Provider.of<BoatsController>(
        context,
        listen: false,
      );
      Provider.of<SearchResultsController>(
        context,
        listen: false,
      ).fetchSearchResults(context);
      boatsController.fetchBestBoats();
      boatsController.fetchRecommendedBoats();
    });
  }

  void fcm() async {
    await Provider.of<AuthController>(
      context,
      listen: false,
    ).updateToken(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        backgroundColor: ColorResources.primaryColor2700,
        color: Colors.white,
        onRefresh: () async {
          await Provider.of<SearchResultsController>(
            context,
            listen: false,
          ).fetchSearchResults(context);
          if (context.mounted) {
            await Provider.of<BoatsController>(
              context,
              listen: false,
            ).fetchBestBoats();
          }
          if (context.mounted) {
            await Provider.of<BoatsController>(
              context,
              listen: false,
            ).fetchRecommendedBoats();
          }
          if (context.mounted) {
            await Provider.of<NotificationController>(
              context,
              listen: false,
            ).fetchNotification(context);
          }
          if (context.mounted) {
            await Provider.of<AuthController>(
              context,
              listen: false,
            ).getCountry(context);
          }
        },
        child: SafeArea(
          child: ListView(
            children: [
              SizedBox(height: 24),
              _appBar(),
              SizedBox(height: 12),
              _headerText(),
              SizedBox(height: 12),
              // ---------------------- best boats section ------------------------ //
              const BestBoats(),
              SizedBox(height: 12),
              // ---------------------- recommended boats section ------------------------ //
              Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 16.0),
                child: Text(
                  style: TextStyles().getRegularStyle().copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                  '${getTranslated("recommended_boats", context)}',
                ),
              ),
              SizedBox(height: 12),
              const RecommendedBoats(),
              SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerText() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${getTranslated("discover_our_best_offers_and", context)}',
            style: TextStyles().getSupDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
          Text(
            '${getTranslated("get_unforgettable", context)}',
            style: TextStyles().getDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '${getTranslated("experience", context)}',
            style: TextStyles().getDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: ColorResources.primaryColor2700,
            ),
          ),
          SizedBox(height: 12),
          Text(
            '${getTranslated("best_boats", context)}',
            style: TextStyles().getRegularStyle().copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appBar() {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 20),
      margin: EdgeInsetsDirectional.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadiusDirectional.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(width: 100, height: 24, Images.appLogo),
          const Spacer(),
          GestureDetector(
            onTap: () {
              // push(PassengersDe5tails());
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return NotificationScreen();
                  },
                ),
              );
            },
            child: Badge(
              backgroundColor: ColorResources.primaryColor600,
              label: Text(
                '${Provider.of<NotificationController>(context).notificationModel?.data?.count ?? 0}',
              ),
              child: SvgPicture.asset(Images.notificationiconsvg),
            ),
          ),
        ],
      ),
    );
  }
}
