import 'package:flutter/material.dart';

import '../../constant/project_colors.dart';

/// A centred picture and message, used for the empty, error and offline states.
class StatusMessage extends StatelessWidget {
  const StatusMessage({
    super.key,
    required this.asset,
    required this.title,
    this.subtitle,
    this.onRetry,
  });

  final String asset;
  final String title;
  final String? subtitle;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 18, color: ProjectColor.fourthColor);
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(asset),
            Text(title, style: style.copyWith(fontSize: 24)),
            if (subtitle != null) Text(subtitle!, style: style),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ],
        ),
      ),
    );
  }
}
