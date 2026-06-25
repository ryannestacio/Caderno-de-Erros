import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/error_type.dart';
import '../providers/caderno_provider.dart';
import '../theme.dart';
import '../widgets/question_card.dart';

class QuestionsTab extends StatefulWidget {
  const QuestionsTab({super.key});

  @override
  State<QuestionsTab> createState() => _QuestionsTabState();
}

class _QuestionsTabState extends State<QuestionsTab> {
  String? _selectedMateria;
  ErrorType? _selectedTipoErro;

  @override
  Widget build(BuildContext context) {
    return Consumer<CadernoProvider>(
      builder: (context, provider, _) {
        final materias = provider.getMaterias();
        final filtered = [...provider.getFiltered(
          materia: _selectedMateria,
          tipoErro: _selectedTipoErro,
        )]..sort((a, b) => b.criadoEm.compareTo(a.criadoEm));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 900;
                final filters = Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: compact ? constraints.maxWidth : 200,
                      child: _FilterDropdown<String>(
                        value: _selectedMateria,
                        hint: 'Todas as Mat\u00e9rias',
                        items: materias
                            .map(
                              (materia) => DropdownMenuItem<String>(
                                value: materia,
                                child: Text(materia),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedMateria = value;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      width: compact ? constraints.maxWidth : 200,
                      child: _FilterDropdown<ErrorType>(
                        value: _selectedTipoErro,
                        hint: 'Todos os Erros',
                        items: ErrorType.values
                            .map(
                              (tipo) => DropdownMenuItem<ErrorType>(
                                value: tipo,
                                child: Text(tipo.displayName),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedTipoErro = value;
                          });
                        },
                      ),
                    ),
                  ],
                );

                final counter = Text(
                  '${filtered.length} quest\u00e3o(\u00f5es)',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                );

                if (compact) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      filters,
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: counter,
                      ),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: filters),
                    const SizedBox(width: 16),
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: counter,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text(
                        'Nenhuma quest\u00e3o encontrada.',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        return QuestionCard(question: filtered[index]);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  final T? value;
  final String hint;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppTheme.textSecondary,
          ),
          dropdownColor: AppTheme.surface,
          hint: Text(
            hint,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w700,
          ),
          borderRadius: BorderRadius.circular(12),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
