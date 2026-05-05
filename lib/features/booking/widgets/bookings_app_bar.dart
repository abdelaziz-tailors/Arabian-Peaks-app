import 'package:arabian_peaks_app/core/helpers/utils/preferences_helper.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/shared/component/appbars/custom_app_bar.dart';
import 'package:flutter/material.dart';

class BookingsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BookingsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final String? role = PreferencesHelper.getUserRole();
    final bool isCompany = role != null && role != 'normal';

    return CustomAppBar(
      title:
          isCompany
              ? context.strings.company_registration
              : context.strings.booking,
    );
  }
}
