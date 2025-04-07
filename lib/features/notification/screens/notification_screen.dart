import 'package:arabian_peaks_app/features/notification/controller/notification_controller.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/widgets/animated_list_view_widget.dart';
import '../../../utils/custom_themes.dart';
import 'package:intl/intl.dart';
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationController = Provider.of<NotificationController>(context, listen: false);
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: '${getTranslated('notification', context)}',
      ),
      body: Consumer<NotificationController>(
        builder: (context, notificationController, child) {
          return notificationController.isLoading ? const Center(child: CircularProgressIndicator()) :
          notificationController.notificationModel!.data!.isEmpty ?   Column(
            children: [
              Center(child: SvgPicture.asset(
                  width: 304,
                  height: 304,
                  Images.notificationImage)),
              SizedBox(height: 22),
              Text(
                '${getTranslated('no_notices', context)}',
                style: TextStyles().getSupTitleStyle(fontSize: 20),
              ),
              SizedBox(height: 12),
              Text(
                textAlign: TextAlign.center,
                style: TextStyles().getSupDescriptionStyle(),
                '${getTranslated('You_do_not_have_notices_yet', context)}',
              )
            ],
          ) : ListView.builder(
            itemCount: notificationController.notificationModel?.data?.length,
            itemBuilder: ( context, index){
              return AnimatedListItem(index: index, child: Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 8,
                right: 16,
                left: 16
                ),
                decoration: BoxDecoration(
                    color:Colors.white,
                    borderRadius: BorderRadius.circular(12)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.transparent,
                          radius: 24,
                          child: SvgPicture.asset(
                            Images.notificationImage,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${notificationController.notificationModel?.data?[index].title}',
                              style: TextStyles().getSupTitleStyle(fontSize: 16),
                            ),
                            SizedBox(height: 4),
                            Text(
                              DateFormat("dd MMM yyyy, hh:mm a").format(DateTime.parse(notificationController.notificationModel?.data?[index].createdAt ?? '')),
                              style: TextStyles().getSupDescriptionStyle(),
                            ),
                          ],
                        ),
                      ],
                ),
                    const SizedBox(height: 8),
                    Text(
                      '${notificationController.notificationModel?.data?[index].body}',
                      style: TextStyles().getSupDescriptionStyle(),
                    ),
                  ],
                )
              ),);
            },
          ) ;
        }
      ),
    );
  }
}
