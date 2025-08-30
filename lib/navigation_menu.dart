import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stylish/features/shope/screens/home/home.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: Obx(
        () => Container(
          decoration: const BoxDecoration(
            color: Colors.white, // لون خلفية شريط التنقل
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), // حافة علوية يسرى بقيمة 20
              topRight: Radius.circular(20), // حافة علوية يمنى بقيمة 20
            ),
            // يمكنك إضافة ظل هنا إذا أردت
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1),
            ],
          ),
          child: NavigationBar(
            height: 80,
            elevation: 0,
            backgroundColor: Colors.transparent,
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (index) =>
                controller.selectedIndex.value = index,
            destinations: [
              const NavigationDestination(
                icon: Icon(Iconsax.home),
                label: "Home",
              ),
              const NavigationDestination(
                icon: Icon(Icons.local_grocery_store_outlined),
                label: "Store",
              ),
              const NavigationDestination(
                icon: Icon(Icons.favorite_border),
                label: "Favorite",
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
      // body: controller.screens[controller.selectedIndex.value],
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    Container(color: Colors.lime),
    Container(color: Colors.amber),
    Container(color: Colors.blueAccent),
  ];
}
