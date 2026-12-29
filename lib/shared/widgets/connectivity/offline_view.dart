import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../buttons/prism_button.dart';

/// Empty state shown in place of network-dependent content when the last
/// request failed with a [NetworkException]. Purely reactive — there's no
/// connectivity polling involved, just a message and a manual retry.
class OfflineView extends StatelessWidget {
  const OfflineView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 56),
            const SizedBox(height: 12),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 200,
              child: PrismButton(label: 'Retry', onPressed: onRetry),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: 200,
              child: PrismButton(
                label: 'View Favourites',
                variant: PrismButtonVariant.outlined,
                onPressed: () => context.push('/profile/favorites'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
