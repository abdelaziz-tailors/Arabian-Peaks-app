import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/features/home/controller/home_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../helpers/validator.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/dialog/ log_out_confirmation_dialog_widget.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/toast_helper.dart';
import '../../department/screens/department_screen.dart';
import '../../home/widgets/bottom_nav_bar.dart';
import '../widgets/company_pick_image.dart';
import '../widgets/country_widget.dart';

class CompanyScreen extends StatefulWidget {
  final bool? isProfile ;
  const CompanyScreen({super.key,  this.isProfile= false});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  String? selectedCountry;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CompanyController>(context, listen: false);
    provider.clearTextControllers();
    provider.sendUserAddCompany(null);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          onBackPress: (){
            widget.isProfile == true ? Navigator.pop(context) :  showCupertinoModalPopup(context: context, builder: (_) => const LogOutConfirmationDialogWidget());
          },
          showIcon: true,
          title: '${getTranslated('company_registration', context)}',
        ),
        body: Consumer<CompanyController>(
          builder: (BuildContext context, CompanyController view, Widget? child) {
            return  Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 12,
                        ),
                        Text("${getTranslated('add_your_company', context)}", style: TextStyles().getRegularStyle()),
                        // SizedBox(
                        //   height: 8,
                        // ),
                        // Text(
                        //     '${getTranslated('lorem_text', context)}',
                        //     style: TextStyles().getSupDescriptionStyle().copyWith(
                        //         fontWeight: FontWeight.w100,
                        //         fontSize: 16,
                        //         color: const Color(0xff2E2E34)
                        //     )
                        // ),
                        SizedBox(
                          height: 12,
                        ),
                        const CompanyPickImage(),
                        SizedBox(height: 26),
                         CustomText('${getTranslated('company_name', context)}'),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          borderColor: Colors.white,
                          height: 12,
                          controller: view.companyNameController,
                          hintText: '${getTranslated('enter_company_name', context)}',
                          textInputType: TextInputType.text,
                          readOnly:  view.userAddCompany!=null ? true : false,
                          validator: Validator.validateUsername,
                        ),
                        SizedBox(height: 12),
                         CustomText('${getTranslated('country', context)}'),
                        SizedBox(height: 8),
                        const CountryWidget(),
                        SizedBox(height: 12),
                         CustomText('${getTranslated('description', context)}'),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          controller: view.companyDescriptionController,
                          hintText: "${getTranslated('enter_description', context)}",
                          maxLines: 3,
                          borderColor: Colors.white,
                          readOnly:  view.userAddCompany!=null ? true : false,
                        ),
                        SizedBox(height: 12),
                        // ------------------------------- Add Departments ----------------------------------- //
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12
                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xffE3F0FB)
                          ),
                          child: Row(
                            children: [
                              Text(
                                '${getTranslated('add_departments', context)}',
                                style: TextStyles().getSupTitleStyle(fontSize: 16),
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: (){
                                  view.userAddCompany!=null?Navigator.push(context, MaterialPageRoute(builder: (context) => const DepartmentsScreen())) : ToastHelper.showWarning('Please add your company first!');

                                },
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white
                                  ),
                                  child: const Icon(Icons.add),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 32),
                        // Save Button
                        view.userAddCompany!=null ?  CustomButton(
                          title: '${getTranslated('go_home', context)}',
                          textColor: Colors.white,
                          color: ColorResources.primaryColor2700,
                          onTap: () {
                            Navigator.pushAndRemoveUntil(context,

                                MaterialPageRoute(builder: (context) => const BottomNavBar()), (route) => false);
                          },
                        ) :  CustomButton(
                          loading: view.isLoading,
                          loadColor: Colors.white,
                          title: '${getTranslated('save', context)}',
                          textColor: Colors.white,
                          color: ColorResources.primaryColor2700,
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              view.addCompany(context);
                            }
                          },
                        ),
                        SizedBox(height: 12),
                       widget.isProfile == true ? Container() : Visibility(
                          visible: view.userAddCompany!=null ? false  : true ,
                          child: CustomButton(
                            title: '${getTranslated('skip_now', context)}',
                            textColor: ColorResources.primaryColor2700,
                            color: ColorResources.white,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(context,

                                  MaterialPageRoute(builder: (context) => const BottomNavBar()), (route) => false);
                              Provider.of<HomeController>(context,listen: false).setCurrentIndex(0) ;
                            },
                          ),
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ) ;
          },
        ),
      ),
    );
  }
}
