import 'package:arabian_peaks_app/features/boat_details/controller/boat_details_controller.dart';
import 'package:arabian_peaks_app/features/boat_details/widgets/review_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class ReviewsContent extends StatelessWidget {

  const ReviewsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BoatDetailsController>(builder: (context, viewModel, child) {
      final products = viewModel.getBoatDetailsModel?.data;
      return ListView.builder(
        padding: const EdgeInsets.all(0),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products?.reviews?.length ?? 0,
        itemBuilder: (context, index) {
          return Padding(
            padding:  EdgeInsets.only(bottom: 8.0),
            child: ReviewCard(
              image: products?.reviews?[index].reviewer?.image ?? '',
              username: products?.reviews?[index].reviewer?.fullName ?? '',
              time: products?.reviews?[index].createdAt ?? '',
              desc: products?.reviews?[index].review ?? '',
            ),
          );
        },
      );
    });
  }
}
