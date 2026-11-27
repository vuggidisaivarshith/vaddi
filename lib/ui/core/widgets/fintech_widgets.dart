import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:vaddi_pro/ui/core/motion/app_motion.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';

/// Clean rounded fintech card with optional tap feedback.
class FintechCard extends StatefulWidget {
  const FintechCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.color,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;

  @override
  State<FintechCard> createState() => _FintechCardState();
}

class _FintechCardState extends State<FintechCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.buttonFeedback);
    final card = Card(
      color: widget.color,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: widget.onTap == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                widget.onTap!();
              },
        onHighlightChanged: widget.onTap == null
            ? null
            : (v) => setState(() => _pressed = v),
        child: Padding(
          padding: widget.padding,
          child: widget.child,
        ),
      ),
    );

    if (widget.onTap == null) return card;

    return AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: duration,
      curve: AppMotion.standardCurve,
      child: card,
    );
  }
}

/// Accessible status pill that always pairs an icon with text (never colour alone).
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

/// Financial amount text using tabular numerals and optional hide/show masking.
class MoneyText extends StatelessWidget {
  const MoneyText(
    this.formattedAmount, {
    super.key,
    this.hide = false,
    this.style,
  });

  final String formattedAmount;
  final bool hide;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle =
        (style ?? Theme.of(context).textTheme.titleLarge)?.merge(
      AppTheme.tabularNumericStyle,
    );

    return AnimatedSwitcher(
      duration: AppMotion.resolve(context, AppMotion.cardTransition),
      child: Text(
        hide ? '₹ ••••••' : formattedAmount,
        key: ValueKey(hide ? 'hidden' : formattedAmount),
        style: effectiveStyle,
      ),
    );
  }
}

/// Subtle offline-ready indicator for the AppBar.
class OfflineBadge extends StatelessWidget {
  const OfflineBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final semantic = Theme.of(context).extension<AppSemanticColors>();
    final color = semantic?.success ?? Colors.teal;
    return Semantics(
      label: l10n.offlineStatus,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.offline_pin_outlined, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              l10n.offlineStatus,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Checkmark confirmation dialog shown ONLY after a payment is persisted.
class PaymentSuccessDialog extends StatelessWidget {
  const PaymentSuccessDialog({
    super.key,
    required this.amountFormatted,
    required this.remainingFormatted,
    required this.onShareReceipt,
  });

  final String amountFormatted;
  final String remainingFormatted;
  final VoidCallback onShareReceipt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final semantic = Theme.of(context).extension<AppSemanticColors>();
    final successColor = semantic?.success ?? Colors.green;
    final duration = AppMotion.resolve(context, AppMotion.successConfirmation);

    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.5, end: 1.0),
            duration: duration,
            curve: Curves.elasticOut,
            builder: (context, scale, child) => Transform.scale(
              scale: scale,
              child: child,
            ),
            child: CircleAvatar(
              radius: 32,
              backgroundColor: successColor.withValues(alpha: 0.15),
              child: Icon(
                Icons.check_circle_rounded,
                size: 44,
                color: successColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.paymentRecordedTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          MoneyText(
            amountFormatted,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: successColor,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            remainingFormatted,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      actions: [
        OutlinedButton.icon(
          onPressed: onShareReceipt,
          icon: const Icon(Icons.share_outlined, size: 18),
          label: Text(l10n.shareReceipt),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.doneLabel),
        ),
      ],
    );
  }
}
