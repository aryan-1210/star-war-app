import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:star_wars_app/helper/colors.dart';

import '../../models/character.dart';
import '../../services/api_service.dart';

class CharacterController extends GetxController {
  final RxList<Character> characters = <Character>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreData = true.obs;

  late final ScrollController scrollController;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController()..addListener(_handleScroll);
    _loadInitialData();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _handleScroll() {
    if (scrollController.position.extentAfter < 200 &&
        hasMoreData.value &&
        !isLoading.value) {
      _loadMoreData();
    }
  }

  Future<void> _loadInitialData() async {
    isLoading.value = true;
    isError.value = false;

    try {
      final data = await ApiService.getCharacters(page: currentPage.value);
      final results = (data['results'] as List<dynamic>).cast<Map<String, dynamic>>();

      characters.assignAll(
        results.map((json) => Character.fromJson(json)).toList(),
      );

      hasMoreData.value = data['next'] != null;
      if (hasMoreData.value) currentPage.value++;
    } catch (e) {
      _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadMoreData() async {
    if (!hasMoreData.value) return;

    isLoading.value = true;

    try {
      final data = await ApiService.getCharacters(page: currentPage.value);
      final results = (data['results'] as List<dynamic>).cast<Map<String, dynamic>>();

      characters.addAll(
        results.map((json) => Character.fromJson(json)).toList(),
      );

      hasMoreData.value = data['next'] != null;
      if (hasMoreData.value) currentPage.value++;
    } catch (e) {
      _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void _handleError(Object error) {
    isError.value = true;
    errorMessage.value = error.toString();
    Get.snackbar(
      'Force Disruption',
      'Cannot reach the API. Check connection.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.RED,
      colorText: AppColor.WHITE,
      duration: const Duration(seconds: 3),
    );
  }

  Future<void> refreshData() async {
    currentPage.value = 1;
    characters.clear();
    hasMoreData.value = true;
    await _loadInitialData();
  }
}