import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/localization/language_constrants.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';

class EmployeesScreen extends StatelessWidget {
  const EmployeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: getTranslated('employees', context),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 16
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Consumer<EmployeesController>(builder: (BuildContext context, EmployeesController value, Widget? child) {
                return Container();
              },),
            ),
            SizedBox(height: 12,),
            Column(
              children: [
                Center(
                  child: GestureDetector(
                    onTap: (){},
                    child: DottedBorder(
                      borderType: BorderType.RRect,
                      radius: Radius.circular(16),
                      dashPattern: const [6, 3],
                      color: Colors.blue,
                      strokeWidth: 1.5,
                      child: Container(
                        height: 52,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          spacing: 8,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.add, color: Colors.blue),
                            Text("${getTranslated('add_new_employee', context)}",
                                style: TextStyles().getRegularStyle().copyWith(
                                    color: ColorResources.primaryColor2700)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                CustomButton(
                  title: '${getTranslated('cancel', context)}',
                  textColor: Colors.white,
                  color: ColorResources.primaryColor2700,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 30),
              ],
            )
          ],
        ),
      ),
    );
  }
}
