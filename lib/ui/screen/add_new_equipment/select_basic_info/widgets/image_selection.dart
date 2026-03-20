import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phoenix_plevor_check/model/equipment/wizard_info_model.dart';

class ImageSelection extends StatelessWidget {
  final PhotoWizardModel photo;
  final bool isSelected;
  final Function(PhotoWizardModel) onSelected;

  const ImageSelection({
    super.key,
    required this.photo,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onSelected(photo);
      },
      child: Column(
        children: [
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              image: DecorationImage(
                image: CachedNetworkImageProvider(photo.url ?? ''),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Checkbox(
            value: isSelected,
            onChanged: (value) {
              onSelected(photo);
            },
          ),
        ],
      ),
    );
  }
}
