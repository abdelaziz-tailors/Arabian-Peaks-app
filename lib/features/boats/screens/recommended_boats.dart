import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../controller/boats_controller.dart';
import '../widgets/recommended_boats_item.dart';

class RecommendedBoats extends StatelessWidget {
  const RecommendedBoats({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BoatsController>(
      builder: (BuildContext context, BoatsController boats, Widget? child) {
        final model = boats.recommendedBoatsModel?.data;
        return Padding(
          padding: EdgeInsetsDirectional.only(start: 16),
          child: SizedBox(
            height: 160,
            child:
                model != null
                    ? model.isNotEmpty
                        ? ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder:
                              (context, index) => RecommendedBoatsItem(
                                recommendedBoats: model[index],
                              ),
                          itemCount: model.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(width: 16);
                          },
                        )
                        : const SizedBox()
                    : Padding(
                      padding: EdgeInsetsDirectional.only(end: 16),
                      child: _buildShimmerEffect(),
                    ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerEffect() {
    return Shimmer.fromColors(
      baseColor: Color(0xffE3F0FB),
      highlightColor: Color(0xffF1F9FE),
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Container(
              height: 150,
              width: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 16, width: 120, color: Colors.white),
                SizedBox(height: 4),
                Container(height: 12, width: 100, color: Colors.white),
                SizedBox(height: 4),
                Container(height: 12, width: 80, color: Colors.white),
                SizedBox(height: 12),
                SizedBox(
                  width: 156,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(height: 30, width: 30, color: Colors.white),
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
