import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BadgeChip extends StatelessWidget {
  const BadgeChip(this.label, {super.key, this.compact = false});

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isPositive =
        label.contains('Financiamiento') ||
        label.contains('Nueva') ||
        label.contains('Ideal');
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 9 : 11,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: isPositive
            ? AppTheme.successGreen.withValues(alpha: 0.12)
            : AppTheme.softGold.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isPositive ? AppTheme.successGreen : AppTheme.nightBlue,
          fontWeight: FontWeight.w800,
          fontSize: compact ? 11 : 12,
        ),
      ),
    );
  }
}
