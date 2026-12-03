import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/source_form_controller.dart';
import '../../core/platform/adaptive.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/source.dart';

class SourceFormView extends GetView<SourceFormController> {
  const SourceFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final editing = controller.sourceId != null;
    return AdaptiveScaffold(
      title: editing ? 'Edit source' : 'Add source',
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
        children: [
          SectionHeader(
            title: editing ? 'Update playlist' : 'Connect a playlist',
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => TextField(
              controller: controller.nameController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: 'Source name',
                errorText: controller.nameError,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => AdaptiveSegmentedControl<SourceType>(
              segments: const [
                AdaptiveSegment(value: SourceType.m3u, label: 'M3U'),
                AdaptiveSegment(value: SourceType.xtream, label: 'Xtream'),
              ],
              value: controller.type,
              onChanged: controller.setType,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => controller.type == SourceType.m3u
                ? _urlField(
                    label: 'M3U URL',
                    textController: controller.urlController,
                    errorText: controller.urlError,
                  )
                : Column(
                    children: [
                      _urlField(
                        label: 'Server URL',
                        textController: controller.serverController,
                        errorText: controller.serverError,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextField(
                        controller: controller.usernameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: 'Username',
                          errorText: controller.usernameError,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextField(
                        controller: controller.passwordController,
                        obscureText: !controller.passwordVisible,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          errorText: controller.passwordError,
                          suffixIcon: AdaptiveIconButton(
                            tooltip: controller.passwordVisible
                                ? 'Hide password'
                                : 'Show password',
                            onPressed: controller.togglePasswordVisibility,
                            materialIcon: controller.passwordVisible
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            cupertinoIcon: controller.passwordVisible
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Obx(
            () => PrimaryButton(
              label: 'Test connection',
              isLoading: controller.isLoading,
              onPressed: controller.testConnection,
              icon: Icons.wifi_tethering,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(() {
            final succeeded = controller.connectionSucceeded;
            final message = controller.resultMessage;
            if (message == null || succeeded == null) {
              return const SizedBox.shrink();
            }
            if (succeeded) {
              return EmptyState(
                title: 'Connection ready',
                message: message,
                icon: Icons.check_circle_outline,
              );
            }
            return ErrorState(
              title: 'Connection failed',
              message: message,
              onRetry: controller.testConnection,
            );
          }),
        ],
      ),
    );
  }

  Widget _urlField({
    required String label,
    required TextEditingController textController,
    required String? errorText,
  }) => TextField(
    controller: textController,
    keyboardType: TextInputType.url,
    textInputAction: TextInputAction.next,
    decoration: InputDecoration(labelText: label, errorText: errorText),
  );
}
