import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/core/shared/component/appbars/custom_app_bar.dart';
import 'package:arabian_peaks_app/core/shared/component/inputs/custom_textfield_widget.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';


class RegionsScreen extends StatefulWidget {
  final TextEditingController? controller;
  final TextEditingController? regionsId;
  const RegionsScreen({super.key, this.controller, this.regionsId});

  @override
  State<RegionsScreen> createState() => _RegionsScreenState();
}

class _RegionsScreenState extends State<RegionsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          mounted
              ? Provider.of<CompanyController>(
                context,
                listen: false,
              ).loadRegions()
              : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final regionProvider = Provider.of<CompanyController>(context);

    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: context.strings.city,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: CustomTextFieldWidget(
              hintText: context.strings.search_for_region,
              onChanged: (query) => regionProvider.search(query),
            ),
          ),
          Expanded(
            child:
                regionProvider.regions.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: regionProvider.regions.length,
                      itemBuilder: (context, index) {
                        final region = regionProvider.regions[index];
                        return GestureDetector(
                          onTap: () {
                            regionProvider.regionTitle = region.title;
                            regionProvider.regionId = '${region.id}';
                            regionProvider.setRegions(
                              widget.controller!,
                              widget.regionsId!,
                            );
                            Navigator.pop(context, region);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                            margin: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset('assets/svg/LocationIcon.svg'),
                                SizedBox(width: 8),
                                Text(
                                  region.title,
                                  style: TextStyles().getTitleStyle(),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
