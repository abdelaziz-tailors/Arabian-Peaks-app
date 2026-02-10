import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../controller/boats_controller.dart';
import '../widgets/best_boats_item.dart';

class BestBoats extends StatelessWidget {
  const BestBoats({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BoatsController>(
      builder: (
        BuildContext context,
        BoatsController bestBoats,
        Widget? child,
      ) {
        final model = bestBoats.bestBoatsModel?.data;
        return Padding(
          padding: EdgeInsetsDirectional.only(start: 16),
          child: SizedBox(
            height: 285,
            child:
                model != null
                    ? model.isNotEmpty
                        ? ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder:
                              (context, index) =>
                                  BestBoatsItem(bestBoats: model[index]),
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
        width: 260,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 130,
              width: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Container(height: 16, width: 200, color: Colors.white),
            SizedBox(height: 4),
            Container(height: 12, width: 150, color: Colors.white),
            SizedBox(height: 4),
            Container(height: 12, width: 180, color: Colors.white),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(height: 30, width: 30, color: Colors.white),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
