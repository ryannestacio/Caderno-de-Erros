import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/error_type.dart';
import '../models/question.dart';
import '../models/status_revisao.dart';
import '../providers/caderno_provider.dart';
import '../screens/question_detail_dialog.dart';
import '../theme.dart';
import '../utils/helpers.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
  });

  final Question question;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        final actions = _CardActions(question: question);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _showDetails(context),
            borderRadius: BorderRadius.circular(16),
            child: Ink(
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
                boxShadow: AppTheme.softShadow,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (compact) ...[
                      _CardTags(question: question),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: actions,
                      ),
                    ] else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _CardTags(question: question)),
                          const SizedBox(width: 16),
                          actions,
                        ],
                      ),
                    const SizedBox(height: 16),
                    Text(
                      question.enunciado,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          const TextSpan(text: 'Gabarito: '),
                          TextSpan(
                            text: question.gabarito,
                            style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (question.explicacao.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.noteBackground,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: RichText(
                          text: TextSpan(
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                            children: [
                              const TextSpan(
                                text: 'Por que errei: ',
                                style: TextStyle(fontWeight: FontWeight.w900),
                              ),
                              TextSpan(text: question.explicacao),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            question.banca.isEmpty ? 'Sem banca' : question.banca,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          formatDate(question.criadoEm),
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => QuestionDetailDialog(question: question),
    );
  }
}

class _CardTags extends StatelessWidget {
  const _CardTags({required this.question});

  final Question question;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _TagChip(
          label: question.materia,
          backgroundColor: AppTheme.surface,
          textColor: AppTheme.textPrimary,
          borderColor: AppTheme.border,
        ),
        if (question.assunto.trim().isNotEmpty)
          _TagChip(
            label: question.assunto,
            backgroundColor: AppTheme.chipDark,
            textColor: AppTheme.primary,
          ),
        _TagChip(
          label: question.tipoErro.displayName,
          backgroundColor: AppTheme.noteBackground,
          textColor: AppTheme.textPrimary,
          borderColor: AppTheme.primary.withValues(alpha: 0.45),
        ),
      ],
    );
  }
}

class _CardActions extends StatelessWidget {
  const _CardActions({required this.question});

  final Question question;

  Color get _statusColor {
    switch (question.statusRevisao) {
      case StatusRevisao.pendente:
        return AppTheme.warning;
      case StatusRevisao.revisado:
        return AppTheme.success;
      case StatusRevisao.duvida:
        return AppTheme.destructive;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CadernoProvider>();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            provider.toggleStatusRevisao(question.id);
          },
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: _statusColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  question.statusRevisao == StatusRevisao.revisado
                      ? Icons.check_circle_outline_rounded
                      : question.statusRevisao == StatusRevisao.duvida
                      ? Icons.help_outline_rounded
                      : Icons.schedule_rounded,
                  size: 18,
                  color: _statusColor,
                ),
                const SizedBox(width: 8),
                Text(
                  question.statusRevisao.label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: _statusColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        _ActionIcon(
          icon: Icons.open_in_new_rounded,
          color: AppTheme.textPrimary,
          tooltip: question.link.trim().isEmpty
              ? 'Abrir detalhes'
              : 'Abrir quest\u00e3o no navegador',
          onTap: () => _openQuestion(context),
        ),
        const SizedBox(width: 4),
        _ActionIcon(
          icon: Icons.delete_outline_rounded,
          color: AppTheme.destructive,
          tooltip: 'Excluir quest\u00e3o',
          onTap: () => _confirmDelete(context, provider),
        ),
      ],
    );
  }

  void _confirmDelete(BuildContext context, CadernoProvider provider) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir quest\u00e3o'),
          content: const Text(
            'Deseja remover esta quest\u00e3o do caderno de erros?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                provider.deleteQuestion(question.id);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Quest\u00e3o exclu\u00edda com sucesso.'),
                  ),
                );
              },
              child: const Text(
                'Excluir',
                style: TextStyle(color: AppTheme.destructive),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openQuestion(BuildContext context) async {
    final link = question.link.trim();
    if (link.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => QuestionDetailDialog(question: question),
      );
      return;
    }

    final uri = Uri.tryParse(link);
    if (uri != null && await launchUrl(uri)) {
      return;
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('N\u00e3o foi poss\u00edvel abrir o link da quest\u00e3o.'),
        ),
      );
    }
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 22, color: color),
        ),
      ),
    );
  }
}
