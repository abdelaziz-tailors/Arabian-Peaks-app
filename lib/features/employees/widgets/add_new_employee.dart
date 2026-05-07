import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/core/shared/component/inputs/custom_textfield_widget.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/helpers/utils/validator.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/custom_text.dart';
import '../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../core/shared/widgets/id_phone_validation_screen.dart';
import '../../../core/helpers/utils/colors.dart';
import 'employees_pick_image.dart';

class AddNewEmployee extends StatefulWidget {
  final String? id;
  const AddNewEmployee({super.key, this.id});

  @override
  State<AddNewEmployee> createState() => _AddNewEmployeeState();
}

class _AddNewEmployeeState extends State<AddNewEmployee> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool responsibility = false;

  @override
  void initState() {
    final controller = Provider.of<EmployeesController>(context, listen: false);
    controller.fullNameController.clear();
    controller.emailController.clear();
    controller.phoneController.clear();
    controller.roleAtDepartmentController.clear();
    controller.roleAtDepartmentController.clear();
    controller.imagePath = null;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          showIcon: true,
          title: context.strings.add_new_employee,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Consumer<EmployeesController>(
              builder: (BuildContext context, EmployeesController value, Widget? child) {
                return Column(
                  children: [
                    const EmployeesPickImage(),
                    const SizedBox(height: 12),
                    Expanded(
                      flex: 10,
                      child: ListView(
                        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                        children: [
                          CustomText(context.strings.full_name),
                          const SizedBox(height: 8),
                          CustomTextFormFiled(
                            validator: Validator.validateUsername,
                            hintText: context.strings.enter_full_name,
                            borderColor: Colors.white,
                            controller: value.fullNameController,
                          ),
                          const SizedBox(height: 12),
                          CustomText(context.strings.email_address),
                          const SizedBox(height: 8),
                          CustomTextFormFiled(
                            validator: Validator.validateEmail,
                            hintText: context.strings.enter_email,
                            borderColor: Colors.white,
                            controller: value.emailController,
                            textInputType: TextInputType.emailAddress,
                          ),
                          IDPhoneValidationScreen(controller: value.phoneController),
                          const SizedBox(height: 12),
                          CustomText(context.strings.password),
                          const SizedBox(height: 8),
                          CustomTextFieldWidget(
                            isPassword: true,
                            validator: Validator.validatePassword,
                            hintText: context.strings.enter_password,
                            controller: value.passwordController,
                            borderColor: Colors.white,
                          ),
                          const SizedBox(height: 12),
                          CustomText(context.strings.responsibility),
                          const SizedBox(height: 8),

                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      responsibility = false;
                                      value.roleAtDepartmentController.text = 'head';
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: !responsibility
                                              ? ColorResources.primaryColor2700
                                              : Colors.transparent,
                                          border: Border.all(
                                            color: !responsibility
                                                ? ColorResources.primaryColor2700
                                                : Colors.black,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Visibility(
                                          visible: !responsibility,
                                          child: const Icon(Icons.check, size: 20, color: Colors.white),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: Colors.white,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                            child: Text(
                                              context.strings.head,
                                              style: TextStyles().getSupTitleStyle(fontSize: 16),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      responsibility = true;
                                      value.roleAtDepartmentController.text = 'employee';
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: responsibility
                                              ? ColorResources.primaryColor2700
                                              : Colors.transparent,
                                          border: Border.all(
                                            color: responsibility
                                                ? ColorResources.primaryColor2700
                                                : Colors.black,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Visibility(
                                          visible: responsibility,
                                          child: const Icon(Icons.check, size: 20, color: Colors.white),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: Colors.white,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                            child: Text(
                                              context.strings.employee,
                                              style: TextStyles().getSupTitleStyle(fontSize: 16),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    const Spacer(),
                    CustomButton(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          value.addNewEmployees(context, id: widget.id);
                        }
                      },
                      title: context.strings.save,
                      color: ColorResources.primaryColor2700,
                      loading: value.isNewEmployee,
                      loadColor: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      title: context.strings.cancel,
                      textColor: ColorResources.primaryColor2700,
                      color: ColorResources.white,
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}