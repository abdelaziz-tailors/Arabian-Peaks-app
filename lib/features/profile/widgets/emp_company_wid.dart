import 'package:arabian_peaks_app/core/widgets/custom_network_image.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import '../domain/models/profile_model.dart';

class EmpCompanyWid extends StatelessWidget {
  const EmpCompanyWid({super.key, this.company});
  final Company? company;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        CustomNetworkImage(
          url:
              company?.logo ??
              'https://d2jhcfgvzjqsa8.cloudfront.net/storage/2022/04/download.png',
          width: double.infinity,
          height: 150,
          fit: BoxFit.cover, errorImage: 'https://d2jhcfgvzjqsa8.cloudfront.net/storage/2022/04/download.png'
        ),
        CompanyInfoTile(title: company?.name ?? '', value: 'Company Name'),
        CompanyInfoTile(
          title: company?.description ?? '',
          value: 'Description',
        ),
      ],
    );
  }
}

class CompanyInfoTile extends StatelessWidget {
  const CompanyInfoTile({super.key, required this.title, required this.value});
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 24,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(8),
      child: _buildTabItem(title: title, value: value),
    );
  }

  Widget _buildTabItem({required String title, required String value}) {
    return Container(
      width: double.infinity,
      height: 48,
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Text('$value: '),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyles().getSupTitleStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
