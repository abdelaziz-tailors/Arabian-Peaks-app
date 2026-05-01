import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../controller/profile_controller.dart';

class LogoutAllDevicesRow extends StatefulWidget {
  const LogoutAllDevicesRow({super.key});

  @override
  State<LogoutAllDevicesRow> createState() => _LogoutAllDevicesRowState();
}

class _LogoutAllDevicesRowState extends State<LogoutAllDevicesRow> {
  @override
  Widget build(BuildContext context) {
    final profileViewModel = context.watch<ProfileController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: (){
            Provider.of<ProfileController>(context, listen: false).changeLogoutAllDevices();
          },
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: !profileViewModel.logoutAllDevices ? ColorResources.primaryLightColor :  ColorResources.primaryColor2700,
                width: 2,
              ),
              color: !profileViewModel.logoutAllDevices ? Colors.transparent :  ColorResources.primaryColor2700,
          ),
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
        SizedBox(width: 12,),
        Flexible(
          child: Text(
            context.strings.logout_all_devices,
            style: TextStyles().getRegularStyle().copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            softWrap: true,
          ),
        ),
      ],
    );
  }
}