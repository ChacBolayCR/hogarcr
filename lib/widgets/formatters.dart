import '../models/property.dart';

String formatCrc(int value) => '₡${_formatNumber(value)}';

String compactPrice(int value) {
  if (value >= 1000000) {
    final millions = value / 1000000;
    return '₡${millions.toStringAsFixed(millions >= 100 ? 0 : 1)}M';
  }
  return formatCrc(value);
}

String formatMoney(int value, Currency currency) {
  final formatted = _formatNumber(value);
  return '${currency.symbol}$formatted';
}

String formatListingPrice(Property property) {
  final price = formatMoney(property.price, property.currency);
  return property.isForRent ? '$price / mes' : price;
}

String _formatNumber(int value) {
  final chars = value.toString().split('').reversed.toList();
  final buffer = StringBuffer();
  for (var i = 0; i < chars.length; i++) {
    if (i > 0 && i % 3 == 0) buffer.write('.');
    buffer.write(chars[i]);
  }
  return buffer.toString().split('').reversed.join();
}
