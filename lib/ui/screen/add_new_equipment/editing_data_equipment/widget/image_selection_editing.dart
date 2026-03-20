import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';

class ImageSelectionEditing extends StatelessWidget {
  final FormValue photo;
  final Function(FormValue) onRemove;

  const ImageSelectionEditing(
      {super.key, required this.photo, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 100.w,
        height: 100.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          image: DecorationImage(
            image: CachedNetworkImageProvider(photo.value ?? ''),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.topRight,
          child: InkWell(
            borderRadius: BorderRadius.circular(4.r),
            onTap: () {
              onRemove(photo);
            },
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Icon(
                Icons.close,
                size: 12.w,
                color: Colors.black,
              ),
            ),
          ),
        ));
  }
}
