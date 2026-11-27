import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Ad banner placeholder / integration point for the ad-supported free tier.
///
/// On Android and iOS release builds, wire `google_mobile_ads` `BannerAd` here.
/// On Web, renders a subtle non-intrusive footer slot.
class AdBannerSlot extends StatelessWidget {
  const AdBannerSlot({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Text(
        kIsWeb
            ? 'Vaddi Pro • Free Offline Edition'
            : 'Ad Space (Configure AdMob Unit ID for Release)',
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
