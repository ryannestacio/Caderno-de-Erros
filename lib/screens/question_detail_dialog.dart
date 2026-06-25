import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/error_type.dart';
import '../models/question.dart';
import '../models/status_revisao.dart';
import '../providers/caderno_provider.dart';
import '../theme.dart';
import '../utils/helpers.dart';

class QuestionDetailDialog extends StatefulWidget {
  const QuestionDetailDialog({
    super.key,
    required this.question,
  });

  final Question question;

  @override
  State<QuestionDetailDialog> createState() => _QuestionDetailDialogState();
}

class _QuestionDetailDialogState extends State<QuestionDetailDialog> {
  late final TextEditingController _explicacaoController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _explicacaoController = TextEditingController(
      text: widget.question.explicacao,
    );
  }

  @override
  void dispose() {
    _explicacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.question;

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.materia,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        if (question.assunto.trim().isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            question.assunto,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _SectionBlock(
                title: 'Enunciado',
                child: Text(
                  question.enunciado,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionBlock(
                title: 'Gabarito',
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.noteBackground,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppTheme.primary.withValues(alpha: 0.36),
                    ),
                  ),
                  child: Text(
                    question.gabarito,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.primaryDark,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionBlock(
                title: 'Por que errei?',
                trailing: IconButton(
                  onPressed: _toggleEditing,
                  icon: Icon(
                    _isEditing ? Icons.check_rounded : Icons.edit_rounded,
                  ),
                ),
                child: _isEditing
                    ? TextFormField(
                        controller: _explicacaoController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          hintText: 'Atualize a explica\u00e7\u00e3o...',
                        ),
                      )
                    : Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.background,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: Text(
                          question.explicacao,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  children: [
                    _InfoRow(label: 'Banca', value: question.banca.ifEmpty('Sem banca')),
                    _InfoRow(label: 'Tipo de erro', value: question.tipoErro.displayName),
                    _InfoRow(label: 'Status', value: question.statusRevisao.label),
                    _InfoRow(label: 'Criada em', value: formatDate(question.criadoEm)),
                    if (question.link.trim().isNotEmpty)
                      _InfoRow(label: 'Link', value: question.link),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _deleteQuestion,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.destructive,
                        side: const BorderSide(color: AppTheme.destructive),
                      ),
                      child: const Text('Excluir'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Fechar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _toggleEditing() {
    if (_isEditing) {
      final updated = widget.question.copyWith(
        explicacao: _explicacaoController.text.trim(),
      );
      context.read<CadernoProvider>().updateQuestion(updated);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Explica\u00e7\u00e3o atualizada com sucesso.'),
        ),
      );
    }

    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _deleteQuestion() {
    final provider = context.read<CadernoProvider>();
    provider.deleteQuestion(widget.question.id);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quest\u00e3o exclu\u00edda com sucesso.'),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            trailing ?? const SizedBox.shrink(),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension on String {
  String ifEmpty(String fallback) {
    return trim().isEmpty ? fallback : this;
  }
}
