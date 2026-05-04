import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/features/profile/widgets/profile_pick_image.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/custom_text.dart';
import '../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../core/shared/widgets/id_phone_validation_screen.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final profileViewModel = Provider.of<ProfileController>(
      context,
      listen: false,
    );
    profileViewModel.initializeControllers();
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
          title: context.strings.edit_personal_info,
        ),
        body: Consumer<ProfileController>(
          builder: (context, viewModel, child) {
            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 100,
                      child: ListView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        children: [
                          ProfilePickImage(
                            image: viewModel.myProfileModel?.data?.image,
                          ),
                          SizedBox(height: 26),
                          _buildTextField(
                            context.strings.full_name,
                            viewModel.fullNameController,
                            context.strings.enter_full_name,
                            TextInputType.text,
                            _validateRequired,
                          ),
                          SizedBox(height: 12),
                          _buildTextField(
                            context.strings.email,
                            viewModel.emailController,
                            context.strings.enter_email,
                            TextInputType.emailAddress,
                            _validateEmail,
                          ),
                          SizedBox(height: 12),
                          IDPhoneValidationScreen(
                            controller: viewModel.phoneController,
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    _buildActionButtons(viewModel),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String? hint,
    TextInputType type,
    String? Function(String?)? validator,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label),
        SizedBox(height: 8),
        CustomTextFormFiled(
          controller: controller,
          hintText: hint ?? '',
          textInputType: type,
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildActionButtons(ProfileController viewModel) {
    return Column(
      children: [
        Consumer<ProfileController>(
          builder: (
            BuildContext context,
            ProfileController value,
            Widget? child,
          ) {
            return CustomButton(
              loading: value.updateProfileLoading,
              loadColor: Colors.white,
              title: context.strings.save,
              textColor: Colors.white,
              color: ColorResources.primaryColor2700,
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  viewModel.updateProfile(context);
                }
              },
            );
          },
        ),
        SizedBox(height: 12),
        CustomButton(
          loading: viewModel.isLoading,
          title: context.strings.cancel,
          textColor: ColorResources.primaryColor2700,
          color: ColorResources.white,
          onTap: () => Navigator.pop(context),
        ),
        SizedBox(height: 12),
      ],
    );
  }

  String? _validateRequired(String? value) =>
      (value == null || value.isEmpty) ? 'This field is required' : null;
  String? _validateEmail(String? value) =>
      (value != null && RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value))
          ? null
          : 'Enter a valid email';
}
