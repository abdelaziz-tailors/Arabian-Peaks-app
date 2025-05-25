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
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  @override
  void initState() {
    Provider.of<NotificationController>(context, listen: false).fetchNotification(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: '${getTranslated('notification', context)}',
        logo: GestureDetector(
          onTap: (){
            Provider.of<NotificationController>(context, listen: false).markAsRead(context);
          },
          child: Text(
            '${getTranslated('mark_as_read', context)}',
            style: TextStyles().getSupTitleStyle(),
          ),
        ),
      ),
      body: Consumer<NotificationController>(
        builder: (context, notificationController, child) {
          return notificationController.isLoading ? const Center(child: CircularProgressIndicator()) :
          notificationController.notificationModel!.data!.notifications!.isEmpty ?
          Column(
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
          ) :
          Padding(
            padding:EdgeInsets.symmetric(
              horizontal: 16
            ),
            child: ListView.builder(
              itemCount: notificationController.notificationModel?.data?.notifications?.length,
              itemBuilder: ( context, index){
                return Column(
                  children: [
                    AnimatedListItem(
                      index: index,
                      child: Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.transparent,
                                  radius: 40,
                                  child: SvgPicture.asset(
                                    Images.notificationImage,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      notificationController.notificationModel?.data?.notifications?[index].title??'',
                                      style: TextStyles().getSupTitleStyle(fontSize: 16),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      DateFormat("dd MMM yyyy, hh:mm a").format(DateTime.parse(notificationController.notificationModel?.data?.notifications?[index].createdAt ?? '')),
                                      style: TextStyles().getSupDescriptionStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ],
                        ),
                            const SizedBox(height: 8),
                            Text(
                              textAlign: TextAlign.start,
                              notificationController.notificationModel?.data?.notifications?[index].body??'',
                              style: TextStyles().getSupDescriptionStyle(),
                            ),
                          ],
                        ),
                      )
                    ),),
                    const SizedBox(height: 8),
                  ],
                );
              },
            ),
          ) ;
        }
      ),
    );
  }
}
