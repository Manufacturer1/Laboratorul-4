import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/details_controller.dart';
import 'custom_eleveted_btn.dart';

class ChefProfile extends StatelessWidget {
  const ChefProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final DetailsPageController controller = Get.find();

    return Obx(
          () {
        final chef = controller.chef;

        if (chef == null) {
          // Data is not loaded yet
          return const SizedBox(
            height: 70, // same height as your row
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipOval(
                    child: Image.network(
                      chef.profileImage,
                      width: 45,
                      height: 45,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 45,
                        height: 45,
                        color: Colors.grey[300],
                        child: const Icon(Icons.person, size: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chef.name,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 17,
                            color: Color(0xff71B1A1),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            chef.location,
                            style: const TextStyle(
                              color: Color(0xffA9A9A9),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              CustomElevatedButton(
                text: chef.isFollowing ? "Following" : "Follow",
                btnHeight: 37,
                btnWidth: 85,
                xPadding: 0,
                yPadding: 10,
                fontSize: 13,
                onPressed: controller.toggleFollowChef,
              ),
            ],
          ),
        );
      },
    );
  }
}
