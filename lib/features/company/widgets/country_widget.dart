import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/core/shared/component/appbars/custom_app_bar.dart';
import 'package:arabian_peaks_app/core/shared/component/inputs/custom_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../auth/domain/models/countries_model.dart';

class CountryWidget extends StatelessWidget {
  final String? country;
  const CountryWidget({super.key, this.country});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, viewModel, child) {
        return viewModel.countriesModel?.data != null
            ? CountriesDropdown(
              countries: viewModel.countriesModel!.data!,
              country: country,
            )
            : Container();
      },
    );
  }
}

class CountriesDropdown extends StatefulWidget {
  final List<Data> countries;
  final String? country;

  const CountriesDropdown({super.key, required this.countries, this.country});

  @override
  State<CountriesDropdown> createState() => _CountriesDropdownState();
}

class _CountriesDropdownState extends State<CountriesDropdown> {
  Data? selectedCountry;
  List<Data> filteredCountries = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredCountries = widget.countries;

    // إذا فيه دولة جاهزة من البداية
    if (widget.country != null) {
      selectedCountry = widget.countries.firstWhere(
        (element) => element.title == widget.country,
        orElse: () => Data(id: 0, title: widget.country!),
      );
    }
  }

  void filterSearchResults(String query) {
    setState(() {
      filteredCountries =
          widget.countries
              .where(
                (country) =>
                    country.title!.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
    });
  }

  Widget _buildHighlightedText(String text, String query) {
    if (query.isEmpty) {
      return Text(
        text,
        style: TextStyles().getTitleStyle().copyWith(color: Colors.black),
      );
    }

    final matchIndex = text.toLowerCase().indexOf(query.toLowerCase());
    if (matchIndex == -1) {
      return Text(
        text,
        style: TextStyles().getTitleStyle().copyWith(color: Colors.black),
      );
    }

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: text.substring(0, matchIndex),
            style: TextStyles().getTitleStyle().copyWith(color: Colors.black),
          ),
          TextSpan(
            text: text.substring(matchIndex, matchIndex + query.length),
            style: TextStyles().getTitleStyle().copyWith(
              color: ColorResources.primaryColor2700,
            ),
          ),
          TextSpan(
            text: text.substring(matchIndex + query.length),
            style: TextStyles().getTitleStyle().copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final selected = await showModalBottomSheet<Data>(
          backgroundColor: Color(0xffFCFCFC),
          context: context,
          isScrollControlled: true,
          builder: (context) {
            return SafeArea(
              child: StatefulBuilder(
                builder: (context, setModalState) {
                  return Column(
                    children: [
                      const SizedBox(height: 34),
                      CustomAppBar(
                        showIcon: true,
                        title:
                            context.strings.select_your_country,
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: CustomTextFieldWidget(
                          hintText:
                              context.strings.search_for_a_country,
                          controller: searchController,
                          onChanged: (query) {
                            setModalState(() {
                              filteredCountries =
                                  widget.countries
                                      .where(
                                        (country) => country.title!
                                            .toLowerCase()
                                            .contains(query.toLowerCase()),
                                      )
                                      .toList();
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: filteredCountries.length,
                          itemBuilder: (context, index) {
                            final country = filteredCountries[index];
                            return ListTile(
                              title: _buildHighlightedText(
                                country.title ?? '',
                                searchController.text,
                              ),
                              onTap: () {
                                Navigator.pop(context, country);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );

        if (selected != null) {
          setState(() {
            selectedCountry = selected;
          });
          if(context.mounted) {
            Provider.of<CompanyController>(context, listen: false).countryId =
              '${selected.id}';
          }
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: Offset(0, 4), // ظل من الأسفل
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              selectedCountry?.title ??
                  widget.country ??
                  context.strings.select_your_country,
              style:
                  (selectedCountry == null && widget.country == null)
                      ? TextStyles().getRegularStyle().copyWith(
                        color: const Color(0xffD9D9DE),
                      )
                      : TextStyles().getRegularStyle(),
            ),
            const Spacer(),
            SvgPicture.asset('assets/svg/arrow down.svg'),
          ],
        ),
      ),
    );
  }
}
