import 'package:flutter/material.dart';

import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/source_card.dart';

/// Adds or edits a mock playlist source without making a network request.
class SourceFormScreen extends StatefulWidget {
  const SourceFormScreen({super.key, this.initialSource});

  final PlaylistSource? initialSource;

  @override
  State<SourceFormScreen> createState() => _SourceFormScreenState();
}

enum _ConnectionState { idle, loading, success, error }

class _SourceFormScreenState extends State<SourceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _url;
  late final TextEditingController _server;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late SourceType _type;
  bool _obscurePassword = true;
  _ConnectionState _connection = _ConnectionState.idle;

  @override
  void initState() {
    super.initState();
    final source = widget.initialSource;
    _type = source?.type ?? SourceType.m3u;
    _name = TextEditingController(text: source?.name);
    _url = TextEditingController(text: source?.url);
    _server = TextEditingController(text: source?.server);
    _username = TextEditingController(text: source?.username);
    _password = TextEditingController();
  }

  @override
  void dispose() {
    for (final controller in [_name, _url, _server, _username, _password]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _testConnection() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _connection = _ConnectionState.loading);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(
      () => _connection = _name.text.toLowerCase().contains('error')
          ? _ConnectionState.error
          : _ConnectionState.success,
    );
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    final editing = widget.initialSource != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Edit source' : 'Add source')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
          children: [
            SectionHeader(
              title: editing ? 'Update playlist' : 'Connect a playlist',
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Source name'),
              validator: _required,
            ),
            const SizedBox(height: AppSpacing.md),
            SegmentedButton<SourceType>(
              segments: const [
                ButtonSegment(value: SourceType.m3u, label: Text('M3U')),
                ButtonSegment(value: SourceType.xtream, label: Text('Xtream')),
              ],
              selected: {_type},
              onSelectionChanged: (value) => setState(() {
                _type = value.first;
                _connection = _ConnectionState.idle;
              }),
            ),
            const SizedBox(height: AppSpacing.md),
            if (_type == SourceType.m3u) ...[
              TextFormField(
                controller: _url,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(labelText: 'M3U URL'),
                validator: _required,
              ),
            ] else ...[
              TextFormField(
                controller: _server,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(labelText: 'Server URL'),
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _username,
                decoration: const InputDecoration(labelText: 'Username'),
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _password,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                validator: _required,
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Test connection',
              isLoading: _connection == _ConnectionState.loading,
              onPressed: _testConnection,
              icon: Icons.wifi_tethering,
            ),
            const SizedBox(height: AppSpacing.md),
            if (_connection == _ConnectionState.success)
              const EmptyState(
                title: 'Connection ready',
                message:
                    'Mock connection succeeded. Your source is ready to save.',
                icon: Icons.check_circle_outline,
              ),
            if (_connection == _ConnectionState.error)
              ErrorState(
                title: 'Connection failed',
                message: 'Try another mock value or check the fields.',
                onRetry: _testConnection,
              ),
            if (_connection == _ConnectionState.idle && editing)
              SourceCard(source: widget.initialSource!),
          ],
        ),
      ),
    );
  }
}
