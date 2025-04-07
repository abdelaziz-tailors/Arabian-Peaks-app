
import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../helpers/validator.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';

class AddNewDepartment extends StatefulWidget {
  const AddNewDepartment({super.key});

  @override
  State<AddNewDepartment> createState() => _AddNewDepartmentState();
}

class _AddNewDepartmentState extends State<AddNewDepartment> {
  @override
  void initState() {
    Provider.of<DepartmentController>(context, listen: false).departmentNameController.clear();
    Provider.of<DepartmentController>(context, listen: false).departmentDescriptionController.clear();
    super.initState();
  }
  final _formKey = GlobalKey<FormState>(); // 🔑 تعريف المفتاح

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: const CustomAppBar(
          showIcon: true,
          title: 'Add Department',
        ),
        body: Form(
          key: _formKey,
          child: Consumer<DepartmentController>(
            builder: (BuildContext context, DepartmentController value, Widget? child) {
              return Padding(
                padding:EdgeInsets.symmetric(
                    horizontal: 16
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                        flex: 10,
                        child:
                        ListView(
                          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                          children: [
                            Text(
                              'Add Department',
                              style: TextStyles().getRegularStyle(),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Lorem ipsum dolor sit amet consectetur.\nConsectetur non tincidunt.',
                              style: TextStyles().getSupDescriptionStyle(),
                            ),
                            SizedBox(height: 24.0),
                            const CustomText('Department Name'),
                            SizedBox(height: 8),
                            CustomTextFormFiled(
                              hintText: 'Ex: Customer Service',
                              controller: value.departmentNameController,
                              borderColor: Colors.white,
                              validator: Validator.validateDepartmentName,
                            ),
                            SizedBox(height: 12),
                            const CustomText('Department Description'),
                            SizedBox(height: 8),
                            CustomTextFormFiled(
                              controller: value.departmentDescriptionController,
                              hintText:
                              'Write a brief description of the department’s role and responsibilities within the company',
                              maxLines: 4,
                              borderColor: Colors.white,

                            ),
                          ],
                        )
                    ),
                    const Spacer(),
                    Column(
                      children: [
                        CustomButton(
                          loadColor: Colors.white,
                          loading: value.isDepartmentLoading,
                          color: ColorResources.primaryColor2700,
                          onTap: () {
                           if(_formKey.currentState!.validate()){
                             value.addNewDepartment(context);
                           }
                          },
                          title: 'Save',
                        ),
                        SizedBox(height: 16),
                        CustomButton(
                          onTap: () {
                           Navigator.pop(context);
                          },
                          title: 'Cancel',
                          textColor: ColorResources.primaryColor2700,
                          color: Colors.white,
                        ),
                      ],
                    ),
                    SizedBox(height: 30,),
                  ],
                ),
              ) ;

          },),
        ),
      ),
    );
  }
}
