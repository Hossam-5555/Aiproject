import 'package:get/get.dart';

class OnboardingController extends GetxController {
  static const int pageCount = 3;
  final Rx<int> _pageIndex = 0.obs;
  int get pageIndex => _pageIndex.value;
  List<bool> get pageDots =>
      List<bool>.generate(pageCount, (index) => index == _pageIndex.value);

  void next() {
    if (_pageIndex.value < pageCount - 1) _pageIndex.value++;
  }

  void skip() => _pageIndex.value = pageCount - 1;
}
