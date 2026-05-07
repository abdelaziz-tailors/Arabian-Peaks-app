import 'package:arabian_peaks_app/core/helpers/utils/preferences_helper.dart';
import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:arabian_peaks_app/features/department/widgets/add_new_department.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/widgets/animated_list_view_widget.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../widgets/department_card.dart';
import '../widgets/department_not_found_widget.dart';

class DepartmentsScreen extends StatefulWidget {
  const DepartmentsScreen({super.key});

  @override
  State<DepartmentsScreen> createState() => _DepartmentsScreenState();
}

class _DepartmentsScreenState extends State<DepartmentsScreen> {
  @override
  void initState() {
    Provider.of<DepartmentController>(
      context,
      listen: false,
    ).allDepartment(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final load = context.watch<DepartmentController>().isLoading;
    return Scaffold(
      appBar: CustomAppBar(showIcon: true, title: context.strings.departments),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Consumer<DepartmentController>(
          builder: (
            BuildContext context,
            DepartmentController value,
            Widget? child,
          ) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                load
                    ? Expanded(
                      child: ListView(
                        children: List.generate(
                          7,
                          (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: _buildShimmer(),
                          ),
                        ),
                      ),
                    )
                    : Expanded(
                      child:
                          value.allDepartmentsModel?.allDepartments != null
                              ? value
                                      .allDepartmentsModel!
                                      .allDepartments!
                                      .isNotEmpty
                                  ? ListView.builder(
                                    itemCount:
                                        value
                                            .allDepartmentsModel
                                            ?.allDepartments
                                            ?.length ??
                                        0,
                                    itemBuilder: (
                                      BuildContext context,
                                      int index,
                                    ) {
                                      final model =
                                          value
                                              .allDepartmentsModel!
                                              .allDepartments![index];
                                      return AnimatedListItem(
                                        index: index,
                                        child: DepartmentCard(
                                          allDepartments: model,
                                        ),
                                      );
                                    },
                                  )
                                  : DepartmentNotFound(
                                    title: context.strings.no_departments,
                                  )
                              : const SizedBox(),
                    ),
                SizedBox(height: 8),
                Column(
                  children: [
                    if (PreferencesHelper.getUserRole() == 'owner') ...[
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                ) {
                                  return AddNewDepartment();
                                },
                              ),
                            );
                          },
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
                                vertical: 12,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                spacing: 8,
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.add,
                                    color: ColorResources.primaryColor2700,
                                  ),
                                  Text(
                                    context.strings.add_new_department,
                                    style: TextStyles()
                                        .getTitleStyle()
                                        .copyWith(
                                          color:
                                              ColorResources.primaryColor2700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                    ],
                    CustomButton(
                      title: context.strings.cancel,
                      textColor: Colors.white,
                      color: ColorResources.primaryColor2700,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade400,
      highlightColor: Colors.grey.shade200,
      child: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
      ),
    );
  }
}
