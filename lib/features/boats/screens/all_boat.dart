import 'package:arabian_peaks_app/features/search/controller/search_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../controller/boats_controller.dart';
import '../widgets/all_boat_item.dart';

class AllBoat extends StatelessWidget {
  const AllBoat({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SearchResultsController>(builder: (BuildContext context, SearchResultsController allBoats, Widget? child) {
      final model = allBoats.allBoatModel?.data ;
      return model != null ?
      model.isNotEmpty ?ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => AllBoatItem(allBoat: model[index] ),
        itemCount: model.length,
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(
            height: 8,
          );
        },
      ):
      const SizedBox() :
      Expanded(child: ListView(
          shrinkWrap: true,
          children: List.generate(3, (i)=>Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: _buildShimmerEffect(),
      )))) ;
    },);
  }
  Widget _buildShimmerEffect() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: 268,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),

      ),
    );
  }

}
