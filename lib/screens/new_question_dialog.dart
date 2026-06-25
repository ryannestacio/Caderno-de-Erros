import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/error_type.dart';
import '../models/question.dart';
import '../providers/caderno_provider.dart';
import '../theme.dart';

class NewQuestionDialog extends StatefulWidget {
  const NewQuestionDialog({super.key});

  @override
  State<NewQuestionDialog> createState() => _NewQuestionDialogState();
}

class _NewQuestionDialogState extends State<NewQuestionDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _linkController;
  late final TextEditingController _assuntoController;
  late final TextEditingController _enunciadoController;
  late final TextEditingController _gabaritoController;
  late final TextEditingController _explicacaoController;

  String? _selectedMateria;
  String? _selectedBanca;
  ErrorType? _selectedTipoErro;

  @override
  void initState() {
    super.initState();
    _linkController = TextEditingController();
    _assuntoController = TextEditingController();
    _enunciadoController = TextEditingController();
    _gabaritoController = TextEditingController();
    _explicacaoController = TextEditingController();
  }

  @override
  void dispose() {
    _linkController.dispose();
    _assuntoController.dispose();
    _enunciadoController.dispose();
    _gabaritoController.dispose();
    _explicacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nova Quest\u00e3o',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Preencha os campos para adicionar um novo erro ao caderno.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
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
                TextFormField(
                  controller: _linkController,
                  decoration: const InputDecoration(
                    labelText: 'Link da quest\u00e3o',
                    hintText: 'https://...',
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 560;
                    final fieldWidth = compact
                        ? constraints.maxWidth
                        : (constraints.maxWidth - 12) / 2;

                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: fieldWidth,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedMateria,
                            decoration: const InputDecoration(
                              labelText: 'Mat\u00e9ria *',
                            ),
                            items: AppConstants.materias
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
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Selecione uma mat\u00e9ria.';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                          width: fieldWidth,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedBanca,
                            decoration: const InputDecoration(labelText: 'Banca'),
                            items: AppConstants.bancas
                                .map(
                                  (banca) => DropdownMenuItem<String>(
                                    value: banca,
                                    child: Text(banca),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedBanca = value;
                              });
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _assuntoController,
                  decoration: const InputDecoration(labelText: 'Assunto'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _enunciadoController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Enunciado *',
                    hintText: 'Cole o texto da quest\u00e3o',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o enunciado.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.noteBackground,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.primary.withValues(alpha: 0.34),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pulo do Gato',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Registre o gabarito, o tipo de erro e o aprendizado.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _gabaritoController,
                        decoration: const InputDecoration(labelText: 'Gabarito *'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Informe o gabarito.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<ErrorType>(
                        initialValue: _selectedTipoErro,
                        decoration: const InputDecoration(
                          labelText: 'Tipo de Erro *',
                        ),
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
                        validator: (value) {
                          if (value == null) {
                            return 'Selecione um tipo de erro.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _explicacaoController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Por que errei? *',
                          hintText: 'Explique o erro e o aprendizado',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Explique por que voc\u00ea errou.';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancelar'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _saveQuestion,
                      child: const Text('Salvar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveQuestion() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<CadernoProvider>();
    provider.addQuestion(
      Question(
        link: _linkController.text.trim(),
        materia: _selectedMateria!,
        assunto: _assuntoController.text.trim(),
        banca: _selectedBanca ?? '',
        enunciado: _enunciadoController.text.trim(),
        gabarito: _gabaritoController.text.trim(),
        explicacao: _explicacaoController.text.trim(),
        tipoErro: _selectedTipoErro!,
      ),
    );

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quest\u00e3o adicionada com sucesso.'),
      ),
    );
  }
}
