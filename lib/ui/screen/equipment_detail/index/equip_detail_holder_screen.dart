import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/detail/equipment_detail_tabs.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/equipment_documents_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/equipment_histories_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/equipment_properties_widget.dart';

class EquipmentDetailHolder extends StatefulWidget {
  const EquipmentDetailHolder({
    Key? key,
    this.model,
    this.properties,
    this.documents,
    this.histories,
  }) : super(key: key);

  final EquipmentDetailModel? model;
  final List<PropertyModel>? properties;
  final List<DocumentModel>? documents;
  final List<HistoryModel>? histories;

  @override
  State<EquipmentDetailHolder> createState() => _EquipmentDetailHolderState();
}

class _EquipmentDetailHolderState extends State<EquipmentDetailHolder> {
  /// Controller to handle PageView and also handles initial page
  final _pageController = PageController(initialPage: 0);

  int maxCount = 5;

  int _selectedIndex = 0;

  List<Widget> widgets = [];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            [
              EquipmentDetailtabs(model: widget.model),
              EquipmentPropertiesWidget(properties: widget.properties),
              EquipmentDocumentWidget(documents: widget.documents),
              EquipmentHistoriesWidget(histories: widget.histories),
            ][_selectedIndex]
          ]),
      extendBody: true,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          MoltenBottomNavigationBar(
            curve: Curves.fastEaseInToSlowEaseOut,
            selectedIndex: _selectedIndex,
            domeCircleColor: Get.theme.canvasColor,
            barColor: Get.theme.colorScheme.primary,
            domeHeight: 25,
            barHeight: 60,
            onTabChange: (clickedIndex) {
              setState(() {
                _selectedIndex = clickedIndex;
              });
            },
            tabs: [
              MoltenTab(
                icon: Icon(
                  Icons.list,
                  color: Get.theme.colorScheme.inversePrimary,
                ),
                title: Text(
                  'K_16'.tr,
                  style: TextStyle(color: Get.theme.colorScheme.inversePrimary),
                ),
              ),
              MoltenTab(
                icon: Icon(
                  Icons.featured_play_list_outlined,
                  color: Get.theme.colorScheme.inversePrimary,
                ),
                title: Text(
                  'K_40'.tr,
                  style: TextStyle(color: Get.theme.colorScheme.inversePrimary),
                ),
              ),
              MoltenTab(
                icon: Icon(
                  Icons.book_outlined,
                  color: Get.theme.colorScheme.inversePrimary,
                ),
                title: Text(
                  'K_43'.tr,
                  style: TextStyle(color: Get.theme.colorScheme.inversePrimary),
                ),
                // selectedColor: Colors.yellow,
              ),
              MoltenTab(
                icon: Icon(
                  Icons.history,
                  color: Get.theme.colorScheme.inversePrimary,
                ),
                title: Text(
                  'K_42'.tr,
                  style: TextStyle(color: Get.theme.colorScheme.inversePrimary),
                ),
                // selectedColor: Colors.yellow,
              ),
            ],
          ),
          Container(
            height: 16.h,
            color: Get.theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
