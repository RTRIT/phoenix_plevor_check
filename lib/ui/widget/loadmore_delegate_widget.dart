import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loadmore/loadmore.dart';

class LoadMoreDelegateWidget extends LoadMoreDelegate {
  const LoadMoreDelegateWidget();

  @override
  Widget buildChild(LoadMoreStatus status, {LoadMoreTextBuilder builder = DefaultLoadMoreTextBuilder.chinese}) {
    if (status == LoadMoreStatus.fail) {
      return Text(
        'K_31'.tr,
        style: Get.textTheme.bodyMedium,
      );
    }
    if (status == LoadMoreStatus.idle) {
      return Text(
        'K_32'.tr,
        style: Get.textTheme.bodyMedium,
      );
    }
    if (status == LoadMoreStatus.loading) {
      return Container(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              width: 24.w,
              height: 24.h,
              child: const CircularProgressIndicator(),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'K_33'.tr,
                style: Get.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }
    if (status == LoadMoreStatus.nomore) {
      return Text(
        'K_34'.tr,
        style: Get.textTheme.bodyMedium,
      );
    }

    return const Text('');
  }
}
