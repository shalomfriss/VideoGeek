import 'package:flutter/material.dart';
import '../models/video_bookmark.dart';
import '../widgets/platform_icon.dart';

class LoginDialog extends StatefulWidget {
  final Platform platform;

  const LoginDialog({super.key, required this.platform});

  @override
  State<LoginDialog> createState() => _LoginDialogState();
}

class _LoginDialogState extends State<LoginDialog> {
  final _formKey = GlobalKey<FormState>();
  final _accessTokenController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _accessTokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          PlatformIcon(platform: widget.platform, size: 32),
          const SizedBox(width: 12),
          Text('Connect ${_getPlatformName(widget.platform)}'),
        ],
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'To access your bookmarks from ${_getPlatformName(widget.platform)}, you need to authenticate.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              _buildInstructions(),
              const SizedBox(height: 16),
              TextFormField(
                controller: _accessTokenController,
                decoration: const InputDecoration(
                  labelText: 'Access Token',
                  hintText: 'Paste your access token here',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an access token';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _handleLogin,
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Connect'),
        ),
      ],
    );
  }

  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How to get your access token:',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          ..._getInstructionSteps(),
        ],
      ),
    );
  }

  List<Widget> _getInstructionSteps() {
    final steps = _getPlatformInstructions(widget.platform);
    return steps
        .asMap()
        .entries
        .map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${entry.key + 1}. ',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(entry.value)),
                ],
              ),
            ))
        .toList();
  }

  List<String> _getPlatformInstructions(Platform platform) {
    switch (platform) {
      case Platform.youtube:
        return [
          'Go to Google Cloud Console',
          'Create a project and enable YouTube Data API v3',
          'Create OAuth 2.0 credentials',
          'Copy the access token',
        ];
      case Platform.instagram:
        return [
          'Go to Facebook Developer Portal',
          'Create an app with Instagram Basic Display',
          'Generate an access token',
          'Copy the access token',
        ];
      case Platform.tiktok:
        return [
          'Go to TikTok Developer Portal',
          'Register your app',
          'Get user authorization',
          'Copy the access token',
        ];
      case Platform.facebook:
        return [
          'Go to Facebook Developer Portal',
          'Create an app',
          'Use Graph API Explorer to get a token',
          'Copy the access token',
        ];
    }
  }

  String _getPlatformName(Platform platform) {
    switch (platform) {
      case Platform.youtube:
        return 'YouTube';
      case Platform.instagram:
        return 'Instagram';
      case Platform.tiktok:
        return 'TikTok';
      case Platform.facebook:
        return 'Facebook';
    }
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.of(context).pop(_accessTokenController.text);
  }
}
