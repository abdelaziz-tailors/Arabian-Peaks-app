import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:arabian_peaks_app/localization/language_constrants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../helpers/validator.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';

class UpdateDepartmentScreen extends StatefulWidget {
  final String id ;
  final String name ;
  final String description ;
  const UpdateDepartmentScreen({super.key, required this.name, required this.description, required this.id});

  @override
  State<UpdateDepartmentScreen> createState() => _UpdateDepartmentScreenState();
}

class _UpdateDepartmentScreenState extends State<UpdateDepartmentScreen> {

  @override
  void initState() {
    final view = Provider.of<DepartmentController>(context,listen: false) ;
    view.departmentNameController.text = widget.name ;
    view.departmentDescriptionController.text = widget.description ;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>(); // 🔑 تعريف المفتاح
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar:  CustomAppBar(
          showIcon: true,
          title: '${getTranslated('update_department', context)}',
        ),
        body: Form(
          key: formKey,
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
                              '${getTranslated('update_department', context)}',
                              style: TextStyles().getRegularStyle(),
                            ),
                            // SizedBox(height: 8),
                            // Text(
                            //   '${getTranslated('lorem_text', context)}',
                            //   style: TextStyles().getSupDescriptionStyle(),
                            // ),
                            SizedBox(height: 24.0),
                             CustomText('${getTranslated('department_name', context)}'),
                            SizedBox(height: 8),
                            CustomTextFormFiled(
                              hintText: '${getTranslated('ex_customer_service', context)}',
                              controller: value.departmentNameController,
                              borderColor: Colors.white,
                              validator: Validator.validateDepartmentName,
                            ),
                            SizedBox(height: 12),
                             CustomText('${getTranslated('department_description', context)}'),
                            SizedBox(height: 8),
                            CustomTextFormFiled(
                              controller: value.departmentDescriptionController,
                              hintText:
                              '${getTranslated('write_description', context)}',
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
                            if(formKey.currentState!.validate()){
                              value.updateDepartment(context,id: widget.id );
                            }
                          },
                          title: '${getTranslated('save', context)}',
                        ),
                        SizedBox(height: 16),
                        CustomButton(
                          onTap: () {
                            Navigator.pop(context) ;
                          },
                          title: '${getTranslated('cancel', context)}',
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
