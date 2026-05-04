import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/notification/controller/notification_controller.dart';
import 'package:arabian_peaks_app/features/notification/screens/notification_screen.dart';
import 'package:arabian_peaks_app/features/search/controller/search_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';
import '../../auth/controller/auth_controller.dart';
import '../../boats/controller/boats_controller.dart';
import '../../boats/screens/best_boats.dart';
import '../../boats/screens/recommended_boats.dart';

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

      Provider.of<NotificationController>(context, listen: false)
          .fetchNotification(context);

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
    await Provider.of<AuthController>(context, listen: false)
        .updateToken(context);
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

          if (!context.mounted) return;

          await Provider.of<BoatsController>(
            context,
            listen: false,
          ).fetchBestBoats();

          if (!context.mounted) return;

          await Provider.of<BoatsController>(
            context,
            listen: false,
          ).fetchRecommendedBoats();

          if (!context.mounted) return;

          await Provider.of<NotificationController>(
            context,
            listen: false,
          ).fetchNotification(context);

          if (!context.mounted) return;

          await Provider.of<AuthController>(
            context,
            listen: false,
          ).getCountry(context);
        },
        child: SafeArea(
          child: ListView(
            children: [
              const SizedBox(height: 24),
              _appBar(),
              const SizedBox(height: 12),
              _headerText(),
              const SizedBox(height: 12),

              const BestBoats(),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
                child: Text(
                  context.strings.recommended_boats,
                  style: TextStyles()
                      .getRegularStyle()
                      .copyWith(fontWeight: FontWeight.w400),
                ),
              ),

              const SizedBox(height: 12),

              const RecommendedBoats(),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerText() {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.strings.discover_our_best_offers_and,
            style: TextStyles().getSupDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
          Text(
            context.strings.get_unforgettable,
            style: TextStyles().getDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            context.strings.experience,
            style: TextStyles().getDescriptionStyle().copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: ColorResources.primaryColor2700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.strings.best_boats,
            style: TextStyles()
                .getRegularStyle()
                .copyWith(fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }

  Widget _appBar() {
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 16,
        vertical: 20,
      ),
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadiusDirectional.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(width: 50, Images.appLogo),
          const Spacer(),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return const NotificationScreen();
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