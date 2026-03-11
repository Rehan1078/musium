import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../viewmodel/library_view_model.dart';

class LibraryFilterBar extends StatelessWidget {
  final LibraryViewModel vm = Get.find();

  LibraryFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: vm.filters.length,
        itemBuilder: (context, index) {
          return Obx(() {
            final isSelected = vm.selectedFilterIndex.value == index;

            return GestureDetector(
              onTap: () => vm.selectFilter(index),
              child: Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white30),
                ),
                child: Text(
                  vm.filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.black : AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

}