import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/question.dart';
import '../models/error_type.dart';
import '../models/status_revisao.dart';

class CadernoProvider extends ChangeNotifier {
  List<Question> _questions = [];
  List<Question> get questions => _questions;

  Future<void> init() async {
    await _loadQuestions();
  }

  void addQuestion(Question question) {
    _questions.add(question);
    _saveQuestions();
    notifyListeners();
  }

  void updateQuestion(Question question) {
    final index = _questions.indexWhere((q) => q.id == question.id);
    if (index != -1) {
      _questions[index] = question;
      _saveQuestions();
      notifyListeners();
    }
  }

  void deleteQuestion(String id) {
    _questions.removeWhere((q) => q.id == id);
    _saveQuestions();
    notifyListeners();
  }

  void toggleStatusRevisao(String id) {
    final index = _questions.indexWhere((q) => q.id == id);
    if (index != -1) {
      final current = _questions[index].statusRevisao;
      final next = current == StatusRevisao.pendente
          ? StatusRevisao.revisado
          : current == StatusRevisao.revisado
          ? StatusRevisao.duvida
          : StatusRevisao.pendente;

      _questions[index] = _questions[index].copyWith(statusRevisao: next);
      _saveQuestions();
      notifyListeners();
    }
  }

  // Getters para filtros
  List<String> getMaterias() {
    return _questions.map((q) => q.materia).toSet().toList()..sort();
  }

  List<Question> filterByMateria(String materia) {
    return _questions.where((q) => q.materia == materia).toList();
  }

  List<Question> filterByTipoErro(ErrorType tipo) {
    return _questions.where((q) => q.tipoErro == tipo).toList();
  }

  List<Question> getQuestoes() {
    return _questions;
  }

  List<Question> getFiltered({String? materia, ErrorType? tipoErro}) {
    return _questions.where((q) {
      bool materiaMatch = materia == null || q.materia == materia;
      bool tipoMatch = tipoErro == null || q.tipoErro == tipoErro;
      return materiaMatch && tipoMatch;
    }).toList();
  }

  // Persistência
  Future<void> _saveQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final questionsJson = jsonEncode(_questions.map((q) => q.toMap()).toList());
    await prefs.setString('questoes', questionsJson);
  }

  Future<void> _loadQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final questionsJson = prefs.getString('questoes');

    if (questionsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(questionsJson);
        _questions = decoded.map((q) => Question.fromMap(q)).toList();
      } catch (e) {
        _questions = [];
      }
    }
    notifyListeners();
  }

  // Data para Dashboard
  Map<String, int> getQuestoesPorMateria() {
    final map = <String, int>{};
    for (var q in _questions) {
      map[q.materia] = (map[q.materia] ?? 0) + 1;
    }
    return map;
  }

  Map<String, int> getQuestoesPorTipoErro() {
    final map = <String, int>{};
    for (var q in _questions) {
      map[q.tipoErro.displayName] = (map[q.tipoErro.displayName] ?? 0) + 1;
    }
    return map;
  }

  Map<String, int> getQuestoesPorStatus() {
    final map = <String, int>{};
    for (var q in _questions) {
      map[q.statusRevisao.label] = (map[q.statusRevisao.label] ?? 0) + 1;
    }
    return map;
  }
}
