import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/features/employees/widgets/update_employee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/widgets/animated_list_view_widget.dart';
import '../../../core/shared/widgets/my_image_widget.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../department/widgets/department_not_found_widget.dart';
import '../domain/models/employee_in_department_model.dart';

class EmployeeCardWidget extends StatefulWidget {
  final List<Employees> employees;
  final bool loadEmployee;
  final String departmentID;
  const EmployeeCardWidget({
    super.key,
    required this.employees,
    required this.loadEmployee,
    required this.departmentID,
  });

  @override
  State<EmployeeCardWidget> createState() => _EmployeeCardWidgetState();
}

class _EmployeeCardWidgetState extends State<EmployeeCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Skeletonizer(
        enabled: widget.loadEmployee,
        child:
            widget.employees.isNotEmpty
                ? ListView.builder(
                  itemCount: widget.employees.length,
                  itemBuilder: (BuildContext context, int index) {
                    final model = widget.employees[index];
                    return AnimatedListItem(
                      index: index,
                      child: Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              // Profile Image
                              MyImageWidget(
                                imageUrl:
                                    (model.image?.isNullOrEmpty() ?? true)
                                        ? 'https://iqsc.org/wp-content/uploads/2017/02/pict-employee-male-business-people-vector-stencils-library.png-diagram-flowchart-example.png'
                                        : model.image!,
                                errorImage: 'https://iqsc.org/wp-content/uploads/2017/02/pict-employee-male-business-people-vector-stencils-library.png-diagram-flowchart-example.png'
                              ),
                              const SizedBox(width: 16),
                              // Employee Details
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      model.fullName ?? '',
                                      style: TextStyles()
                                          .getRegularStyle()
                                          .copyWith(
                                            color:
                                                ColorResources.primaryColor2700,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      model.roleAtDepartment ?? '',
                                      style: TextStyles()
                                          .getSupDescriptionStyle()
                                          .copyWith(
                                            color: ColorResources.black950,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      model.phone ?? '',
                                      style: TextStyles()
                                          .getSupDescriptionStyle()
                                          .copyWith(
                                            color: ColorResources.black950,
                                          ),
                                    ),
                                    Text(
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      model.email ?? '',
                                      style: TextStyles()
                                          .getSupDescriptionStyle()
                                          .copyWith(
                                            color: ColorResources.black950,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              Column(
                                children: [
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
                                            return UpdateEmployee(
                                              id: '${model.id ?? ''}',
                                              fullName: model.fullName ?? '',
                                              email: model.email ?? '',
                                              phone: model.phone ?? '',
                                              roleAtDepartment:
                                                  model.roleAtDepartment ?? '',
                                              image:
                                                  (model.image?.isNullOrEmpty() ??
                                                          true)
                                                      ? 'https://iqsc.org/wp-content/uploads/2017/02/pict-employee-male-business-people-vector-stencils-library.png-diagram-flowchart-example.png'
                                                      : model.image!,
                                              departmentId: widget.departmentID,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    child: SvgPicture.asset(
                                      'assets/svg/EditIcon.svg',
                                      height: 25,
                                      width: 25,
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  GestureDetector(
                                    onTap: () {
                                      _showDeleteSheet(
                                        context,
                                        employeeId: model.id,
                                        departmentID: widget.departmentID,
                                      );
                                    },
                                    child: SvgPicture.asset(
                                      'assets/svg/delete_icon.svg',
                                      height: 25,
                                      width: 25,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                )
                : DepartmentNotFound(title: context.strings.no_employees),
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context, {
    required employeeId,
    required departmentID,
  }) {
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
                          border: Border.all(color: Colors.black, width: 1.5),
                        ),
                        child: const Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                context.strings.remove_employee,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  textAlign: TextAlign.center,
                  context.strings.remove_employee_message,
                  style: TextStyles().getSupDescriptionStyle(),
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
                      child: Consumer<EmployeesController>(
                        builder: (
                          BuildContext context,
                          EmployeesController value,
                          Widget? child,
                        ) {
                          return CustomButton(
                            onTap: () {
                              value.deleteEmployee(
                                context,
                                employeeId: employeeId,
                                departmentID: departmentID,
                              );
                            },
                            title: context.strings.yes_remove,
                            textColor: const Color(0xffEF676B),
                            color: Colors.white,
                            loadColor: const Color(0xffEF676B),
                            loading: value.isDeleteEmployee,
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
