import 'package:uuid/uuid.dart';
import 'error_type.dart';
import 'status_revisao.dart';

class Question {
  final String id;
  final String link;
  final String materia;
  final String assunto;
  final String banca;
  final String enunciado;
  final String gabarito;
  final String explicacao;
  final ErrorType tipoErro;
  final StatusRevisao statusRevisao;
  final DateTime criadoEm;

  Question({
    String? id,
    required this.link,
    required this.materia,
    required this.assunto,
    required this.banca,
    required this.enunciado,
    required this.gabarito,
    required this.explicacao,
    required this.tipoErro,
    this.statusRevisao = StatusRevisao.pendente,
    DateTime? criadoEm,
  }) : id = id ?? const Uuid().v4(),
       criadoEm = criadoEm ?? DateTime.now();

  Question copyWith({
    String? id,
    String? link,
    String? materia,
    String? assunto,
    String? banca,
    String? enunciado,
    String? gabarito,
    String? explicacao,
    ErrorType? tipoErro,
    StatusRevisao? statusRevisao,
    DateTime? criadoEm,
  }) {
    return Question(
      id: id ?? this.id,
      link: link ?? this.link,
      materia: materia ?? this.materia,
      assunto: assunto ?? this.assunto,
      banca: banca ?? this.banca,
      enunciado: enunciado ?? this.enunciado,
      gabarito: gabarito ?? this.gabarito,
      explicacao: explicacao ?? this.explicacao,
      tipoErro: tipoErro ?? this.tipoErro,
      statusRevisao: statusRevisao ?? this.statusRevisao,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'link': link,
      'materia': materia,
      'assunto': assunto,
      'banca': banca,
      'enunciado': enunciado,
      'gabarito': gabarito,
      'explicacao': explicacao,
      'tipoErro': tipoErro.key,
      'statusRevisao': statusRevisao.value,
      'criadoEm': criadoEm.toIso8601String(),
    };
  }

  static Question fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      link: map['link'] ?? '',
      materia: map['materia'],
      assunto: map['assunto'] ?? '',
      banca: map['banca'] ?? '',
      enunciado: map['enunciado'],
      gabarito: map['gabarito'],
      explicacao: map['explicacao'],
      tipoErro: ErrorType.values.firstWhere(
        (e) => e.key == map['tipoErro'],
        orElse: () => ErrorType.attentionLack,
      ),
      statusRevisao: StatusRevisao.values.firstWhere(
        (e) => e.value == map['statusRevisao'],
        orElse: () => StatusRevisao.pendente,
      ),
      criadoEm: DateTime.parse(map['criadoEm']),
    );
  }
}
