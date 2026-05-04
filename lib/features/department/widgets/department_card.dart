import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:arabian_peaks_app/features/department/widgets/update_department_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../domain/models/all_department_model.dart';
import 'department_details_screen.dart';

class DepartmentCard extends StatelessWidget {
  final AllDepartments allDepartments;
  const DepartmentCard({super.key, required this.allDepartments});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return DepartmentDetailsScreen(
                departmentId: '${allDepartments.id}',
              );
            },
          ),
        );
      },
      child: SizedBox(
        width: double.infinity,
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  allDepartments.name ?? '',
                  style: TextStyles().getRegularStyle().copyWith(
                    color: ColorResources.primaryColor2700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  allDepartments.description ?? '',
                  style: TextStyles().getSupDescriptionStyle(),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Text(
                                context.strings.employees,
                                style: TextStyles().getSupTitleStyle(
                                  fontSize: 16,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '${allDepartments.employeesCount ?? '0'}',
                                style: TextStyles().getRegularStyle().copyWith(
                                  color: ColorResources.primaryColor2700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _showDeleteSheet(context),
                      child: SvgPicture.asset(
                        width: 25,
                        height: 25,
                        'assets/svg/delete_icon.svg',
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (
                              context,
                              animation,
                              secondaryAnimation,
                            ) {
                              return UpdateDepartmentScreen(
                                name: allDepartments.name ?? '',
                                description: allDepartments.description ?? '',
                                id: '${allDepartments.id ?? ''}',
                              );
                            },
                          ),
                        );
                      },
                      child: SvgPicture.asset(
                        width: 25,
                        height: 25,
                        'assets/svg/EditIcon.svg',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: const Color(0xffFCFCFC),
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 280,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Center(
                child: Container(
                  height: 4,
                  width: 72,
                  decoration: BoxDecoration(
                    color: ColorResources.primaryColor2700,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 1.5),
                        ),
                        child: const Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                context.strings.remove_department,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  context.strings.remove_department_confirm,
                  style: TextStyles().getSupTitleStyle().copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: context.strings.cancel,
                        color: ColorResources.primaryColor2700,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Consumer<DepartmentController>(
                        builder: (
                          BuildContext context,
                          DepartmentController value,
                          Widget? child,
                        ) {
                          return CustomButton(
                            onTap: () {
                              value.deleteDepartment(
                                context,
                                departmentID: allDepartments.id ?? '',
                              );
                            },
                            title: context.strings.yes_remove,
                            textColor: const Color(0xffEF676B),
                            loadColor: const Color(0xffEF676B),
                            loading: value.isLoading,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
