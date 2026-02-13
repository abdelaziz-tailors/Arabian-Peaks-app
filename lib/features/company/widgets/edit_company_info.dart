import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../helpers/validator.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import 'company_pick_image.dart';
import 'country_widget.dart';

class EditCompanyProfileScreen extends StatefulWidget {
  final String image;
  final String country;
  final String name;
  final String description;
  const EditCompanyProfileScreen({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.country,
  });

  @override
  State<EditCompanyProfileScreen> createState() =>
      _EditCompanyProfileScreenState();
}

class _EditCompanyProfileScreenState extends State<EditCompanyProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CompanyController>(context, listen: false);
    provider.companyNameController.text = widget.name;
    provider.companyDescriptionController.text = widget.description;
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
          title: '${getTranslated('edit_company_info', context)}',
        ),
        body: Consumer<CompanyController>(
          builder: (
            BuildContext context,
            CompanyController view,
            Widget? child,
          ) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 12),
                        CompanyPickImage(image: widget.image),
                        SizedBox(height: 26),
                        CustomText('${getTranslated('company_name', context)}'),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          borderColor: Colors.white,
                          height: 12,
                          controller: view.companyNameController,
                          hintText:
                              '${getTranslated('enter_company_name', context)}',
                          textInputType: TextInputType.text,

                          validator: Validator.validateUsername,
                        ),
                        SizedBox(height: 12),
                        CustomText('${getTranslated('country', context)}'),
                        SizedBox(height: 8),
                        CountryWidget(country: widget.country),
                        SizedBox(height: 12),
                        CustomText('${getTranslated('description', context)}'),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          controller: view.companyDescriptionController,
                          hintText:
                              '${getTranslated('enter_description', context)}',
                          maxLines: 3,
                          borderColor: Colors.white,
                          readOnly: view.userAddCompany != null ? true : false,
                        ),
                        SizedBox(height: 12),
                        // Save Button
                        CustomButton(
                          loading: view.isLoading,
                          loadColor: Colors.white,
                          title: '${getTranslated('save', context)}',
                          textColor: Colors.white,
                          color: ColorResources.primaryColor2700,
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              view.updateCompany(context);
                            }
                          },
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
