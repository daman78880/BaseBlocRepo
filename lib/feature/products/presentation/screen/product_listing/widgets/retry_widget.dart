import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RetryWidget extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;
  final bool fromPagination;
  const RetryWidget({
    super.key,
    required this.error,
    required this.onRetry,
    this.fromPagination = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error: $error"),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text("Retry")),
          fromPagination ? SizedBox(height: 20.h) : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
