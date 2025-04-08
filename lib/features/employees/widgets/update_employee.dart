import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../helpers/validator.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../shared/widgets/id_phone_validation_screen.dart';
import '../../../utils/custom_themes.dart';
import 'employees_pick_image.dart';


class UpdateEmployee extends StatefulWidget {
  final String departmentId;
  final String id;
  final String image;
  final String fullName;
  final String email;
  final String phone;
  final String roleAtDepartment;
  const UpdateEmployee({super.key,required this.id, required this.fullName, required this.email, required this.phone, required this.roleAtDepartment, required this.image, required this.departmentId});

  @override
  State<UpdateEmployee> createState() => _UpdateEmployeeState();
}

class _UpdateEmployeeState extends State<UpdateEmployee> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool responsibility = false;
  @override
  void initState() {
    final controller = Provider.of<EmployeesController>(context, listen:  false) ;
    controller.fullNameController.text = widget.fullName ;
    controller.emailController.text = widget.email ;
    controller.phoneController.text = widget.phone ;
    controller.roleAtDepartmentController.text = widget.roleAtDepartment ;
    controller.roleAtDepartmentController.text = widget.roleAtDepartment ;
    controller.imagePath = null ;
    widget.roleAtDepartment == 'head' ? responsibility = false : responsibility = true ;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar:  CustomAppBar(
          showIcon: true,
          title: '${getTranslated('update_employee', context)}',
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Consumer<EmployeesController>(builder: (BuildContext context, EmployeesController value, Widget? child) {
              return Column(
                children: [
                   EmployeesPickImage(image: widget.image,),
                  SizedBox(height: 12,),
                  Expanded(
                      flex: 10,
                      child: ListView(
                        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                        children: [
                           CustomText('${getTranslated('full_name', context)}'),
                          SizedBox(height: 8,),
                          CustomTextFormFiled(
                            validator: Validator.validateUsername,
                            hintText: '${getTranslated('enter_full_name', context)}',
                            borderColor: Colors.white,
                            controller: value.fullNameController,
                          ),
                          SizedBox(height: 12,),
                           CustomText('${getTranslated('email_address', context)}'),
                          SizedBox(height: 8,),
                          CustomTextFormFiled(
                            validator: Validator.validateEmail,
                            hintText: '${getTranslated('enter_email', context)}',
                            borderColor: Colors.white,
                            controller: value.emailController,
                          ),
                    IDPhoneValidationScreen(controller: value.phoneController,),
                          SizedBox(height: 12,),
                           CustomText('${getTranslated('responsibility', context)}'),
                          SizedBox(height: 8,),
                          Row(
                            children: [
                              Expanded(
                                  child: GestureDetector(
                                    onTap: (){
                                      setState(() {
                                        responsibility = !responsibility;
                                        value.roleAtDepartmentController.text = 'head' ;
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: !responsibility ? ColorResources.primaryColor2700 : Colors.transparent,
                                            border: Border.all(color:!responsibility ? ColorResources.primaryColor2700 : Colors.black,width: 1.5
                                            ),
                                          ),
                                          child: Visibility(
                                              visible: !responsibility,
                                              child: Icon(Icons.check,size: 20,color: Colors.white,)),
                                        ),
                                        SizedBox(width: 12,),
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                color: Colors.white
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 8
                                              ),
                                              child: Text(
                                                '${getTranslated('head', context)}',
                                                style: TextStyles().getSupTitleStyle(fontSize: 16),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              ),
                              SizedBox(width: 12,),
                              Expanded(
                                  child: GestureDetector(
                                    onTap: (){
                                      setState(() {
                                        responsibility = !responsibility;
                                        value.roleAtDepartmentController.text = 'employee' ;

                                      });
                                    },
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: responsibility ? ColorResources.primaryColor2700 : Colors.transparent,
                                            border: Border.all(color:responsibility ? ColorResources.primaryColor2700 : Colors.black,width: 1.5
                                            ),
                                          ),
                                          child: Visibility(
                                              visible: responsibility,
                                              child: Icon(Icons.check,size: 20,color: Colors.white,)),
                                        ),
                                        SizedBox(width: 12,),
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                color: Colors.white
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 8
                                              ),
                                              child: Text(
                                                '${getTranslated('employee', context)}',
                                                style: TextStyles().getSupTitleStyle(fontSize: 16),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              ),
                            ],
                          )
                        ],
                      )),
                  const Spacer(),
                  CustomButton(
                    onTap:(){
                      if(_formKey.currentState!.validate()){
                        value.updateEmployees(context, id: widget.id, departmentId: widget.departmentId);
                      }
                    },
                    title: '${getTranslated('save', context)}',
                    color: ColorResources.primaryColor2700,
                    loading: value.isNewEmployee,
                    loadColor: Colors.white,
                  ) ,
                  SizedBox(height: 16,),
                  CustomButton(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    title: '${getTranslated('cancel', context)}',
                    textColor: ColorResources.primaryColor2700,
                    color: ColorResources.white,
                  ) ,
                  SizedBox(height: 30,),

                ],
              ) ;
            },),
          ),
        ),
      ),
    );
  }
}
