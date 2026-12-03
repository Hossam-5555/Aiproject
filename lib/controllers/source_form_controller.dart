import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../data/models/source.dart';
import 'settings_controller.dart';

class SourceFormController extends GetxController {
  final Rx<SourceType> _type = SourceType.m3u.obs;
  final Rx<bool> _passwordVisible = false.obs;
  final Rx<bool> _isLoading = false.obs;
  final Rx<String?> _resultMessage = Rx<String?>(null);
  final Rx<String?> _nameError = Rx<String?>(null);
  final Rx<String?> _urlError = Rx<String?>(null);
  final Rx<String?> _serverError = Rx<String?>(null);
  final Rx<String?> _usernameError = Rx<String?>(null);
  final Rx<String?> _passwordError = Rx<String?>(null);
  final Rx<String?> _sourceId = Rx<String?>(null);
  final Rx<bool?> _connectionSucceeded = Rx<bool?>(null);
  final nameController = TextEditingController();
  final urlController = TextEditingController();
  final serverController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  SourceType get type => _type.value;
  bool get passwordVisible => _passwordVisible.value;
  bool get isLoading => _isLoading.value;
  String? get resultMessage => _resultMessage.value;
  String? get nameError => _nameError.value;
  String? get urlError => _urlError.value;
  String? get serverError => _serverError.value;
  String? get usernameError => _usernameError.value;
  String? get passwordError => _passwordError.value;
  String? get sourceId => _sourceId.value;
  bool? get connectionSucceeded => _connectionSucceeded.value;

  // Set true to exercise the mock connection failure state.
  bool simulateConnectionError = false;

  @override
  void onInit() {
    super.onInit();
    _sourceId.value = Get.parameters['id'];
    final arguments = Get.arguments;
    if (arguments is Map && arguments['type'] is String) {
      _type.value = arguments['type'] == SourceType.xtream.name
          ? SourceType.xtream
          : SourceType.m3u;
    }
    final id = _sourceId.value;
    if (id == null) return;
    final sources = Get.find<SettingsController>().sources;
    final source = sources.firstWhereOrNull((item) => item.id == id);
    if (source == null) return;
    _type.value = source.type;
    nameController.text = source.name;
    urlController.text = source.url;
    serverController.text = source.server;
    usernameController.text = source.username;
    passwordController.text = source.password;
  }

  void setType(SourceType value) {
    _type.value = value;
    _clearErrors();
  }

  void toggleType() => setType(
    _type.value == SourceType.m3u ? SourceType.xtream : SourceType.m3u,
  );

  void togglePasswordVisibility() =>
      _passwordVisible.value = !_passwordVisible.value;

  bool validate() {
    _nameError.value = nameController.text.trim().isEmpty
        ? 'Enter a source name.'
        : null;
    _urlError.value =
        _type.value == SourceType.m3u && !_isValidUrl(urlController.text.trim())
        ? 'Enter a valid playlist URL.'
        : null;
    _serverError.value =
        _type.value == SourceType.xtream &&
            !_isValidUrl(serverController.text.trim())
        ? 'Enter a valid server URL.'
        : null;
    _usernameError.value =
        _type.value == SourceType.xtream &&
            usernameController.text.trim().isEmpty
        ? 'Enter a username.'
        : null;
    _passwordError.value =
        _type.value == SourceType.xtream && passwordController.text.isEmpty
        ? 'Enter a password.'
        : null;
    return _nameError.value == null &&
        _urlError.value == null &&
        _serverError.value == null &&
        _usernameError.value == null &&
        _passwordError.value == null;
  }

  Future<bool> testConnection() async {
    _resultMessage.value = null;
    _connectionSucceeded.value = null;
    if (!validate()) return false;
    _isLoading.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _isLoading.value = false;
    _resultMessage.value = simulateConnectionError
        ? 'Could not connect. Check your source details.'
        : 'Connection successful.';
    _connectionSucceeded.value = !simulateConnectionError;
    return !simulateConnectionError;
  }

  bool _isValidUrl(String value) =>
      Uri.tryParse(value)?.hasAbsolutePath == true &&
      (value.startsWith('https://') || value.startsWith('http://'));

  void _clearErrors() {
    _urlError.value = null;
    _serverError.value = null;
    _usernameError.value = null;
    _passwordError.value = null;
  }

  @override
  void onClose() {
    nameController.dispose();
    urlController.dispose();
    serverController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
