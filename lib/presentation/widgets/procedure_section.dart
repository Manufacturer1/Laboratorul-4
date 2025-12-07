import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/details_controller.dart';
import 'custom_eleveted_btn.dart';

class ProcedureSection extends StatelessWidget {
  const ProcedureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetailsPageController>();


    return Obx(
          () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30, top: 5, bottom: 30),
          child: Row(
            children: [
              ...controller.tabs.asMap().entries.map(
                    (entry) {
                  int index = entry.key;
                  var tab = entry.value;

                  if (tab.active) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: CustomElevatedButton(
                        text: tab.name,
                        btnWidth: 150,
                        btnHeight: 37,
                        xPadding: 8,
                        yPadding: 8,
                        fontSize: 13,
                        onPressed: () => controller.switchTab(index),
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () => controller.switchTab(index),
                        child: Container(
                          alignment: Alignment.center,
                          width: 150,
                          height: 37,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xff71B1A1)),
                            color: Colors.transparent,
                          ),
                          child: Text(
                            tab.name,
                            style: const TextStyle(
                              color: Color(0xff71B1A1),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
