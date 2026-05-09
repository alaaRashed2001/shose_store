import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension OpacityExtension on Color {
  Color changeOpacity(double opacity) => withValues(alpha: opacity);
}


extension GeneralExtension on String? {
  num toNum() {
    if (this == null || this!.isEmpty) return 0;
    String cleanString = this!.replaceAll(',', '');
    return num.tryParse(cleanString) ?? 0;
  }

  String appCurrency() {
    final formatter = NumberFormat("#,###", "en_US");

    String formattedNumber = formatter.format(toNum());
    String currency = 'SAR';

    return '$formattedNumber $currency';
  }
}
