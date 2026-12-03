import 'package:get/get.dart';

class HomeController extends GetxController {
  final Rx<int> _selectedTabIndex = 0.obs;
  int get selectedTabIndex => _selectedTabIndex.value;

  void changeTab(int index) {
    if (index >= 0 && index < 5) _selectedTabIndex.value = index;
  }
}
