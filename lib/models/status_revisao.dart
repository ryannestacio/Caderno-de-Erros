enum StatusRevisao { pendente, revisado, duvida }

extension StatusRevisaoExtension on StatusRevisao {
  String get label {
    switch (this) {
      case StatusRevisao.pendente:
        return 'Pendente';
      case StatusRevisao.revisado:
        return 'Revisado';
      case StatusRevisao.duvida:
        return 'D\u00favida';
    }
  }

  String get value => toString().split('.').last;
}
