import 'package:arabian_peaks_app/core/helpers/utils/preferences_helper.dart';
import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/features/company/screens/company_screen.dart';
import 'package:arabian_peaks_app/features/company/widgets/edit_company_info.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/features/profile/widgets/about_us_screen.dart';
import 'package:arabian_peaks_app/features/profile/widgets/contact_us_screen.dart';
import 'package:arabian_peaks_app/features/profile/widgets/emp_company_wid.dart';
import 'package:arabian_peaks_app/features/profile/widgets/setting_section_screen.dart';
import 'package:arabian_peaks_app/features/profile/widgets/terms_screen.dart';
import 'package:arabian_peaks_app/core/shared/widgets/no_data_found_screen.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/widgets/arrow_back_widget.dart';
import '../../../core/helpers/utils/colors.dart';
import 'package:http/http.dart' as http;
import '../../department/screens/department_screen.dart';
import '../widgets/update_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    _checkImageValidity(
      Provider.of<ProfileController>(
        context,
        listen: false,
      ).myProfileModel?.data?.image,
    );
    _checkImageValidityCompany(
      Provider.of<CompanyController>(
        context,
        listen: false,
      ).getMyProfileCompany?.data?.logo,
    );

    Provider.of<CompanyController>(
      context,
      listen: false,
    ).getMyCompanyProfile(context);
    Provider.of<ProfileController>(
      context,
      listen: false,
    ).getMyProfile(context);
  }

  Future<void> _handleRefresh() async {
    await Provider.of<ProfileController>(
      context,
      listen: false,
    ).getMyProfile(context);
    if (!mounted) return;
    await Provider.of<CompanyController>(
      context,
      listen: false,
    ).getMyCompanyProfile(context);
  }

  Future<void> _checkImageValidity(String? url) async {
    if (url == null || url.isEmpty) return;
    try {
      final response = await http.head(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {});
      }
    } catch (e) {
      debugPrint("خطأ في تحميل الصورة: $e");
    }
  }

  Future<void> _checkImageValidityCompany(String? url) async {
    if (url == null || url.isEmpty) return;
    try {
      final response = await http.head(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {});
      }
    } catch (e) {
      debugPrint("خطأ في تحميل الصورة: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final company = Provider.of<CompanyController>(context);
    final dep =
        Provider.of<ProfileController>(
          context,
        ).myProfileModel?.data?.department?.name;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: RefreshIndicator(
            backgroundColor: ColorResources.primaryColor2700,
            color: Colors.white,
            onRefresh: _handleRefresh,
            child:
            /*(!Provider.of<ProfileController>(
                          context,
                          listen: false,
                        ).isSwitched &&
                        Provider.of<ProfileController>(
                              context,
                              listen: false,
                            ).myProfileModel?.data?.roleAtDepartment ==
                            "head")
                    ? Column(
                      children: [
                        _buildSwitch(),
                        SizedBox(height: 12),
                        Expanded(child: CompanyBookingScreen(showIcon: false)),
                      ],
                    )
                    :*/
            ListView(
              children: [
                SizedBox(height: 8),
                _buildSwitch(),
                SizedBox(height: 12),
                (!Provider.of<ProfileController>(
                          context,
                          listen: false,
                        ).isSwitched &&
                        Provider.of<ProfileController>(
                              context,
                              listen: false,
                            ).myProfileModel!.data!.roleAtDepartment ==
                            "employee")
                    ? EmpCompanyWid(
                      company:
                          Provider.of<ProfileController>(
                            context,
                            listen: false,
                          ).myProfileModel?.data?.department?.company,
                    )
                    : !Provider.of<ProfileController>(
                      context,
                      listen: false,
                    ).isSwitched
                    ? company.getMyProfileCompany?.data == null
                        ? NoDataFoundScreen(
                          text: context.strings.no_company_found,

                          desc: context.strings.please_add_company_first,
                        )
                        : _buildCompanyProfile()
                    : _buildProfile(),
                SizedBox(height: 16),
                !Provider.of<ProfileController>(
                      context,
                      listen: false,
                    ).isSwitched
                    ? company.getMyProfileCompany?.data == null
                        ? (!Provider.of<ProfileController>(
                                  context,
                                  listen: false,
                                ).isSwitched &&
                                Provider.of<ProfileController>(
                                      context,
                                      listen: false,
                                    ).myProfileModel!.data!.roleAtDepartment ==
                                    "employee")
                            ? SizedBox.shrink()
                            : CustomButton(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                            CompanyScreen(isProfile: true),
                                  ),
                                );
                              },
                              title: context.strings.add_company,

                              color: ColorResources.primaryColor600,
                              textColor: Colors.white,
                            )
                        : _buildCompany(
                          company.getMyProfileCompany?.data?.description ?? '',
                          dep: dep,
                        )
                    : _buildTabs(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitch() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 24,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 16,
        children: [
          Expanded(
            child: InkWell(
              onTap: () {
                Provider.of<ProfileController>(context, listen: false)
                    .isSwitched = true;
                setState(() {});
              },
              child: Padding(
                padding: const EdgeInsetsDirectional.only(top: 8.0, start: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Spacer(flex: 1),
                    Text(
                      context.strings.personal,

                      style: TextStyles().getSupTitleStyle().copyWith(
                        color:
                            !Provider.of<ProfileController>(
                                  context,
                                  listen: false,
                                ).isSwitched
                                ? Colors.black
                                : ColorResources.primaryColor600,
                      ),
                    ),
                    const Spacer(flex: 2),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color:
                            !Provider.of<ProfileController>(
                                  context,
                                  listen: false,
                                ).isSwitched
                                ? Colors.transparent
                                : ColorResources.primaryColor600,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                Provider.of<ProfileController>(context, listen: false)
                    .isSwitched = false;
                setState(() {});
              },
              child: Padding(
                padding: const EdgeInsetsDirectional.only(top: 8.0, end: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Spacer(flex: 1),
                    Text(
                      context.strings.company,

                      style: TextStyles().getSupTitleStyle().copyWith(
                        color:
                            Provider.of<ProfileController>(
                                  context,
                                  listen: false,
                                ).isSwitched
                                ? Colors.black
                                : ColorResources.primaryColor600,
                      ),
                    ),
                    const Spacer(flex: 2),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color:
                            Provider.of<ProfileController>(
                                  context,
                                  listen: false,
                                ).isSwitched
                                ? Colors.transparent
                                : ColorResources.primaryColor600,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfile() {
    final load = Provider.of<ProfileController>(context).isLoading;

    return Skeletonizer(
      enabled: load,
      child: Consumer<ProfileController>(
        builder: (context, viewModel, child) {
          final products = viewModel.myProfileModel?.data;
          return Column(
            children: [
              buildCircleAvatar(image: products?.image ?? ''),
              SizedBox(height: 12),
              Consumer<CompanyController>(
                builder: (_, viewModel, _) {
                  final company = viewModel.getMyProfileCompany?.data;
                  return company?.name != null
                      ? Text(
                        company!.name!,
                        style: TextStyles().getRegularStyle(fontSize: 22),
                      )
                      : SizedBox.shrink();
                },
              ),
              Text(
                products?.fullName ?? '',
                style: TextStyles().getRegularStyle(),
              ),
              Text(
                products?.phone ?? '',
                style: TextStyles().getSupDescriptionStyle(fontSize: 13),
              ),
              SizedBox(height: 12),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 15,
                      spreadRadius: 0,
                      offset: Offset(0, 4),
                    ),
                  ],
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UpdateProfileScreen(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svg/profile_edit.svg'),
                      SizedBox(width: 8),
                      Text(
                        context.strings.edit_personal_info,

                        style: TextStyles().getRegularStyle().copyWith(
                          color: ColorResources.primaryColor600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabs() {
    List titles = [
      // context.strings.finance,
      context.strings.settings,
      context.strings.about_us,
      context.strings.contact_us,
      context.strings.terms_conditions,
      context.strings.logout,
    ];
    List icons = [
      // 'assets/svg/Finance.svg',
      'assets/svg/Settings.svg',
      'assets/svg/About_Us.svg',
      'assets/svg/Contact_Us.svg',
      'assets/svg/security-user.svg',
      'assets/svg/Logout.svg',
    ];
    List onTap = [
      //     () {
      // }, // Finance
      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SettingSectionScreen()),
        );
      }, // Setting

      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AboutUsScreen()),
        );
      }, // About Us

      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ContactUsScreen()),
        );
      }, // Contact Us

      () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => TermsAndConditionsScreen()),
        );
      }, // Terms & Conditions

      () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: const Color(0xffFCFCFC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
          ),
          builder: (context) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.3,
              // نصف الشاشة
              maxChildSize: 0.5,
              // أقصى ارتفاع للشاشة
              minChildSize: 0.3,
              // أقل ارتفاع
              builder: (_, controller) => _buildFilterUI(controller, context),
            );
          },
        );
      }, // Logout
    ];
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 24,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(8),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder:
            (context, index) => _buildTabItem(
              onTap: onTap[index],
              title: titles[index],
              icon: icons[index],
            ),
        itemCount: titles.length,
      ),
    );
  }

  Widget _buildTabItem({void Function()? onTap, title, icon}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        color: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            SvgPicture.asset('$icon'),
            SizedBox(width: 8),
            Text('$title', style: TextStyles().getSupTitleStyle(fontSize: 16)),
            const Spacer(),
            const ArrowBackWidget(icon: 'assets/svg/arrow_right.svg'),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyProfile() {
    final load = Provider.of<CompanyController>(context).isLoading;
    return Skeletonizer(
      enabled: load,
      child: Consumer<CompanyController>(
        builder: (context, viewModel, child) {
          final company = viewModel.getMyProfileCompany?.data;

          return Column(
            children: [
              buildCircleAvatar(image: company!.logo),
              SizedBox(height: 12),
              Text(company.name ?? '', style: TextStyles().getRegularStyle()),
              Text(
                company.country?.title ?? '',
                style: TextStyles().getSupDescriptionStyle(fontSize: 13),
              ),
              SizedBox(height: 12),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 15,
                      spreadRadius: 0,
                      offset: Offset(0, 4),
                    ),
                  ],
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => EditCompanyProfileScreen(
                              image: company.logo ?? '',
                              name: company.name ?? '',
                              description: company.description ?? '',
                              country: company.country?.title ?? '',
                            ),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svg/edit.svg'),
                      SizedBox(width: 8),
                      Text(
                        context.strings.edit_company_info,
                        style: TextStyles().getRegularStyle().copyWith(
                          color: ColorResources.primaryColor600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCompany(String bio, {String? dep}) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 15,
                spreadRadius: 0,
                offset: Offset(0, 4),
              ),
            ],
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.bio,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
              SizedBox(height: 8),
              Text(bio, style: TextStyles().getSupDescriptionStyle()),
            ],
          ),
        ),
        SizedBox(height: 16),
        // Departments
        if (PreferencesHelper.getUserRole()?.toLowerCase() == 'owner')
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return DepartmentsScreen();
                  },
                ),
              );
            },
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 15,
                    spreadRadius: 0,
                    offset: Offset(0, 4),
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: Row(
                children: [
                  Text(
                    context.strings.departments,
                    style: TextStyles().getSupTitleStyle(fontSize: 16),
                  ),
                  const Spacer(),
                  ArrowBackWidget(
                    height: 24,
                    width: 24,
                    icon: 'assets/svg/arrow_right.svg',
                  ),
                ],
              ),
            ),
          )
        else if (PreferencesHelper.getUserRole()?.toLowerCase() == 'head' ||
            PreferencesHelper.getUserRole()?.toLowerCase() == 'head' ||
            PreferencesHelper.getUserRole()?.toLowerCase() == 'employee')
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 15,
                  spreadRadius: 0,
                  offset: Offset(0, 4),
                ),
              ],
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      PreferencesHelper.getUserRole()?.toLowerCase() == 'owner'
                          ? context.strings.departments
                          : context.strings.department,
                      style: TextStyles().getSupTitleStyle(fontSize: 16),
                    ),
                    Text(
                      PreferencesHelper.getUserRole() ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        color: ColorResources.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  dep ?? '',
                  style: TextStyles().getSupTitleStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        // SizedBox(height: 16),
        //
        // // company reservations
        // GestureDetector(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       PageRouteBuilder(
        //         pageBuilder: (context, animation, secondaryAnimation) {
        //           return CompanyBookingScreen();
        //         },
        //       ),
        //     );
        //   },
        //   child: Container(
        //     width: double.infinity,
        //     decoration: BoxDecoration(
        //       boxShadow: [
        //         BoxShadow(
        //           color: Colors.black.withValues(alpha: 0.1),
        //           blurRadius: 15,
        //           spreadRadius: 0,
        //           offset: Offset(0, 4),
        //         ),
        //       ],
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(12),
        //     ),
        //     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        //     child: Row(
        //       children: [
        //         Text(
        //           context.strings.company_reservations,
        //           style: TextStyles().getSupTitleStyle(fontSize: 16),
        //         ),
        //         const Spacer(),
        //         ArrowBackWidget(
        //           height: 24,
        //           width: 24,
        //           icon: 'assets/svg/arrow_right.svg',
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildFilterUI(ScrollController controller, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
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
            context.strings.logout,
            style: TextStyles().getSupTitleStyle(fontSize: 16),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              context.strings.logout_confirmation,
              style: TextStyles().getSupTitleStyle().copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CustomButton(
                  onTap: () => Navigator.pop(context),
                  title: context.strings.cancel,
                  fontSize: 14,
                  color: ColorResources.primaryColor600,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: CustomButton(
                  onTap: () {
                    Provider.of<AuthController>(
                      context,
                      listen: false,
                    ).logout(context);
                  },
                  loadColor: Colors.red,
                  loading: context.watch<AuthController>().logoutLoading,
                  textColor: const Color(0xffEF676B),

                  title: context.strings.yes_logout,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildCircleAvatar({required dynamic image}) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: CircleAvatar(
        maxRadius: 45,
        backgroundColor: Colors.white,
        child: CachedNetworkImage(
          imageUrl: image ?? '',
          imageBuilder:
              (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          placeholder:
              (context, url) =>
                  Center(child: CircularProgressIndicator(color: Colors.grey)),
          errorWidget:
              (context, url, error) => SvgPicture.asset(
                'assets/svg/person.svg',
                fit: BoxFit.contain,
              ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
