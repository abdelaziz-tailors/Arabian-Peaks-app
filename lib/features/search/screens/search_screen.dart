import 'package:arabian_peaks_app/features/company/screens/regions_screen.dart';
import 'package:arabian_peaks_app/features/search/controller/search_controller.dart';
import 'package:arabian_peaks_app/core/shared/component/inputs/custom_textfield_widget.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/widgets/no_data_found_screen.dart'
    show NoDataFoundScreen;
import '../../../core/helpers/utils/custom_themes.dart';
import '../../boats/domain/models/all_boat_model.dart';
import '../../boats/screens/all_boat.dart';
import '../../company/controller/company_controller.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController locationIdController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  @override
  void initState() {
    searchController.clear();
    locationController.clear();
    locationIdController.clear();
    capacityController.clear();
    super.initState();
  }

  @override
  dispose() {
    super.dispose();
    searchController.dispose();
    capacityController.dispose();
    locationController.dispose();
    locationIdController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchViewModel = Provider.of<SearchResultsController>(
      context,
      listen: false,
    );

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          showIcon: true,
          title: context.strings.search,
          onBackPress: () {
            Navigator.pop(context);
            searchViewModel.fetchSearchResults(context);
          },
        ),
        body: RefreshIndicator(
          backgroundColor: ColorResources.primaryColor2700,
          color: Colors.white,
          onRefresh: () async {
            await Provider.of<SearchResultsController>(
              context,
              listen: false,
            ).fetchSearchResults(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTextFieldWidget(
                        icon: 'assets/svg/search.svg',
                        borderColor: Colors.transparent,
                        controller: searchController,
                        inputType: TextInputType.text,
                        hintText: context.strings.search,
                        inputAction: TextInputAction.search,
                        onChanged: (value) {
                          searchViewModel.fetchSearchResults(
                            context,
                            name: value,
                            location: locationController.text,
                            passengersCapacity: capacityController.text,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          backgroundColor: const Color(0xffFCFCFC),
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16.0),
                            ),
                          ),
                          builder: (context) {
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context)
                                        .viewInsets
                                        .bottom, // لتحريك `bottomSheet` عند ظهور الكيبورد
                              ),
                              child: DraggableScrollableSheet(
                                expand: false,
                                maxChildSize: 0.9,
                                initialChildSize: 0.50,
                                builder:
                                    (_, controller) => _buildFilterUI(
                                      controller,
                                      searchViewModel,
                                    ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: SvgPicture.asset('assets/svg/candle.svg'),
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: searchController.text.isNotEmpty,
                  child: const SizedBox(height: 12),
                ),
                Visibility(
                  visible: searchController.text.isNotEmpty,
                  child: Row(
                    children: [
                      Text(
                        '${context.strings.results_for} ‘${searchController.text}’',
                        style: TextStyles().getTitleStyle(fontSize: 16),
                      ),
                      Spacer(),
                      Text(
                        '${searchViewModel.allBoatModel?.data?.length ?? '0'}',
                        style: TextStyles()
                            .getTitleStyle(fontSize: 16)
                            .copyWith(color: ColorResources.primaryColor2700),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child:
                      context.watch<SearchResultsController>().isLoading
                          ? Center(
                            child: CircularProgressIndicator(
                              color: ColorResources.primaryColor2700,
                            ),
                          )
                          : searchViewModel.allBoatModel == null
                          ? SizedBox()
                          : searchViewModel.allBoatModel!.data!.isEmpty
                          ? SingleChildScrollView(
                            child: NoDataFoundScreen(
                              text: context.strings.no_data_found,
                              desc: '',
                            ),
                          )
                          : const AllBoat(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterUI(
    ScrollController controller,
    SearchResultsController viewModel,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          SizedBox(height: 12),
          Center(
            child: Container(
              width: 70,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: ColorResources.primaryColor2700,
              ),
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Container(),
              const Spacer(),
              Center(
                child: Text(
                  context.strings.search_filter,
                  style: TextStyles().getRegularStyle(),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: SvgPicture.asset('assets/svg/CloseIcon.svg'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // أمثلة على الخيارات
          Row(
            spacing: 6,
            children: [
              SvgPicture.asset(Images.capcityicon),
              Text(
                context.strings.capacity,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 8),
          CustomTextFieldWidget(
            hintText: context.strings.ex,
            controller: capacityController,
            borderColor: Colors.transparent,
          ),
          SizedBox(height: 12),
          Row(
            spacing: 6,
            children: [
              SvgPicture.asset(Images.locationicon),
              Text(
                context.strings.city,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 8),
          CustomTextFieldWidget(
            hintText: context.strings.ex,
            controller: locationController,
            borderColor: Colors.transparent,
            readOnly: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => RegionsScreen(
                        controller: locationController,
                        regionsId: locationIdController,
                      ),
                ),
              );
            },
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomButton(
                  onTap: () {
                    capacityController.clear();
                    locationController.clear();
                    // تطبيق الفلتر
                  },
                  title: context.strings.clear_all,
                  color: Colors.white,
                  textColor: ColorResources.primaryColor2700,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  onTap: () {
                    viewModel.fetchSearchResults(
                      context,
                      name: searchController.text,
                      location:
                          Provider.of<CompanyController>(
                            context,
                            listen: false,
                          ).regionId,
                      passengersCapacity: capacityController.text,
                    );
                    Navigator.pop(context);
                  },
                  title: context.strings.apply,
                  textColor: Colors.white,
                  color: ColorResources.primaryColor2700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BoatItem extends StatefulWidget {
  final AllBoatData boat;

  const BoatItem({super.key, required this.boat});

  @override
  State<BoatItem> createState() => _BoatItemState();
}

class _BoatItemState extends State<BoatItem> {
  late bool _isFav; // Track favorite status

  @override
  void initState() {
    super.initState();
    _isFav = widget.boat.isFavourite!; // Get initial fav state
  }

  void _toggleFavorite() {
    setState(() {
      _isFav = !_isFav; // Toggle favorite state
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl:
                    widget.boat.photos!.isNotEmpty
                        ? widget.boat.photos!.first
                        : 'assets/images/placeholder.webp',
                errorWidget:
                    (context, url, error) => Image.network(
                      'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                      fit: BoxFit.fill,
                    ),
                height: 120,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.49,
                  child: Text(
                    widget.boat.name ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles()
                        .getTitleStyle(fontSize: 16)
                        .copyWith(color: ColorResources.primaryColor2700),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.48,
                  child: Row(
                    spacing: 4,
                    children: [
                      Text(
                        widget.boat.boatShape ?? '',
                        style: TextStyles().getTitleStyle().copyWith(
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorResources.primaryColor2700,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          overflow: TextOverflow.ellipsis,
                          '${widget.boat.passengersCapacity ?? ''} ${context.strings.passenger}',
                          style: TextStyles().getTitleStyle().copyWith(
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${widget.boat.locations!.isNotEmpty ? widget.boat.locations![0].title : ''}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles().getTitleStyle().copyWith(
                    fontWeight: FontWeight.w300,
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.48,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onTap: () {},
                          fontSize: 15,
                          title: context.strings.reserve_now,
                          color: ColorResources.primaryColor2700,
                          buttonRadius: 12,
                        ),
                      ),
                      SizedBox(width: 8),
                      GestureDetector(
                        onTap: _toggleFavorite,
                        child:
                            _isFav
                                ? SvgPicture.asset(
                                  'assets/svg_icon/fav.svg',
                                ) // Filled heart
                                : SvgPicture.asset(
                                  height: 22,
                                  width: 22,
                                  Images.hearticonsvg, // Empty heart
                                  colorFilter: ColorFilter.mode(
                                    Colors.black,
                                    BlendMode.srcIn,
                                  ),
                                ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
