import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helpers/utils/validator.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/custom_text.dart';
import '../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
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
          title: context.strings.edit_company_info,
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
                        CustomText(context.strings.company_name),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          borderColor: Colors.white,
                          height: 12,
                          controller: view.companyNameController,
                          hintText:
                              context.strings.enter_company_name,
                          textInputType: TextInputType.text,

                          validator: Validator.validateUsername,
                        ),
                        SizedBox(height: 12),
                        CustomText(context.strings.country),
                        SizedBox(height: 8),
                        CountryWidget(country: widget.country),
                        SizedBox(height: 12),
                        CustomText(context.strings.description),
                        SizedBox(height: 8),
                        CustomTextFormFiled(
                          controller: view.companyDescriptionController,
                          hintText:
                              context.strings.enter_description,
                          maxLines: 3,
                          borderColor: Colors.white,
                          readOnly: view.userAddCompany != null ? true : false,
                        ),
                        SizedBox(height: 12),
                        // Save Button
                        CustomButton(
                          loading: view.isLoading,
                          loadColor: Colors.white,
                          title: context.strings.save,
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
