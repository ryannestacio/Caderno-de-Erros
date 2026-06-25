enum ErrorType { attentionLack, missingContent, bankTrick, interpretation }

extension ErrorTypeExtension on ErrorType {
  String get displayName {
    switch (this) {
      case ErrorType.attentionLack:
        return 'Falta de Aten\u00e7\u00e3o';
      case ErrorType.missingContent:
        return 'Conte\u00fado N\u00e3o Visto';
      case ErrorType.bankTrick:
        return 'Pegadinha da Banca';
      case ErrorType.interpretation:
        return 'Interpreta\u00e7\u00e3o';
    }
  }

  String get key => toString().split('.').last;
}
