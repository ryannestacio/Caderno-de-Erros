import 'package:intl/intl.dart';

String truncateText(String text, int maxLength) {
  if (text.length <= maxLength) {
    return text;
  }
  return '${text.substring(0, maxLength)}...';
}

String formatDate(DateTime date) {
  return DateFormat('dd/MM/yyyy').format(date);
}

String formatDateTime(DateTime dateTime) {
  return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
}

String getTimeAgo(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);

  if (difference.inDays > 365) {
    final years = (difference.inDays / 365).floor();
    return '$years ano${years != 1 ? 's' : ''} atr\u00e1s';
  }

  if (difference.inDays > 30) {
    final months = (difference.inDays / 30).floor();
    return '$months m\u00eas${months != 1 ? 'es' : ''} atr\u00e1s';
  }

  if (difference.inDays > 0) {
    return '${difference.inDays} dia${difference.inDays != 1 ? 's' : ''} atr\u00e1s';
  }

  if (difference.inHours > 0) {
    return '${difference.inHours} hora${difference.inHours != 1 ? 's' : ''} atr\u00e1s';
  }

  if (difference.inMinutes > 0) {
    return '${difference.inMinutes} minuto${difference.inMinutes != 1 ? 's' : ''} atr\u00e1s';
  }

  return 'agora mesmo';
}
