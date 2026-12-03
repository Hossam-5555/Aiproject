import 'package:get/get.dart';

class OnboardingController extends GetxController {
  static const int pageCount = 3;
  final Rx<int> _pageIndex = 0.obs;
  final Rx<String?> _selectedSource = Rx<String?>(null);
  int get pageIndex => _pageIndex.value;
  String? get selectedSource => _selectedSource.value;
  List<bool> get pageDots =>
      List<bool>.generate(pageCount, (index) => index == _pageIndex.value);

  void next() {
    if (_pageIndex.value < pageCount - 1) _pageIndex.value++;
  }

  void skip() => _pageIndex.value = pageCount - 1;

  void setPage(int index) {
    if (index >= 0 && index < pageCount) _pageIndex.value = index;
  }

  void selectSource(String value) => _selectedSource.value = value;
}
