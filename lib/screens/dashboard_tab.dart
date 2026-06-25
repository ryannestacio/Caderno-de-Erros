import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/error_type.dart';
import '../models/status_revisao.dart';
import '../providers/caderno_provider.dart';
import '../theme.dart';

class DashboardData {
  final int total;
  final int revisadas;
  final int duvida;
  final int pendentes;
  final List<MapEntry<String, int>> porMateria;
  final List<MapEntry<ErrorType, int>> porTipo;

  DashboardData({
    required this.total,
    required this.revisadas,
    required this.duvida,
    required this.pendentes,
    required this.porMateria,
    required this.porTipo,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DashboardData &&
          runtimeType == other.runtimeType &&
          total == other.total &&
          revisadas == other.revisadas &&
          duvida == other.duvida &&
          pendentes == other.pendentes &&
          porMateria == other.porMateria &&
          porTipo == other.porTipo;

  @override
  int get hashCode =>
      total.hashCode ^
      revisadas.hashCode ^
      duvida.hashCode ^
      pendentes.hashCode ^
      porMateria.hashCode ^
      porTipo.hashCode;
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<CadernoProvider, DashboardData>(
      selector: (context, provider) {
        final total = provider.questions.length;
        final revisadas = provider.questions
            .where((q) => q.statusRevisao == StatusRevisao.revisado)
            .length;
        final duvida = provider.questions
            .where((q) => q.statusRevisao == StatusRevisao.duvida)
            .length;
        final pendentes = provider.questions
            .where((q) => q.statusRevisao == StatusRevisao.pendente)
            .length;

        final porMateria = provider.getQuestoesPorMateria().entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        final porTipo = ErrorType.values
            .map(
              (tipo) => MapEntry(
                tipo,
                provider.questions.where((q) => q.tipoErro == tipo).length,
              ),
            )
            .where((entry) => entry.value > 0)
            .toList();

        return DashboardData(
          total: total,
          revisadas: revisadas,
          duvida: duvida,
          pendentes: pendentes,
          porMateria: porMateria,
          porTipo: porTipo,
        );
      },
      builder: (context, data, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxWidth < 980;
                  final itemWidth = compact
                      ? (constraints.maxWidth - 12) / 2
                      : (constraints.maxWidth - 36) / 4;

                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _StatCard(
                          value: data.total.toString(),
                          label: 'Total de Erros',
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatCard(
                          value: data.revisadas.toString(),
                          label: 'Revisadas',
                          color: AppTheme.success,
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatCard(
                          value: data.duvida.toString(),
                          label: 'Com Dúvida',
                          color: AppTheme.destructive,
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatCard(
                          value: data.pendentes.toString(),
                          label: 'Pendentes',
                          color: AppTheme.warning,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stacked = constraints.maxWidth < 980;
                  final chartWidth = stacked
                      ? constraints.maxWidth
                      : (constraints.maxWidth - 16) / 2;

                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      SizedBox(
                        width: chartWidth,
                        child: _ChartCard(
                          title: 'Erros por Matéria',
                          child: _MateriaChart(entries: data.porMateria),
                        ),
                      ),
                      SizedBox(
                        width: chartWidth,
                        child: _ChartCard(
                          title: 'Tipos de Erro',
                          child: _TipoErroChart(entries: data.porTipo),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 328),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          SizedBox(height: 260, child: child),
        ],
      ),
    );
  }
}

class _MateriaChart extends StatelessWidget {
  const _MateriaChart({required this.entries});

  final List<MapEntry<String, int>> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Center(
        child: Text(
          'Nenhum dado disponível.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      );
    }

    final visibleEntries = entries.take(5).toList();
    if (visibleEntries.isEmpty) {
      return Center(
        child: Text(
          'Nenhum dado disponível.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      );
    }

    double maxY = 0;
    try {
      maxY = visibleEntries
          .map((entry) => entry.value)
          .reduce((current, next) => current > next ? current : next)
          .toDouble();
    } catch (e) {
      debugPrint('Erro ao calcular maxY: $e');
      return Center(
        child: Text(
          'Erro ao renderizar gráfico',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(right: 12, top: 8),
      child: BarChart(
        BarChartData(
          maxY: maxY == 0 ? 1 : maxY + 0.4,
          alignment: BarChartAlignment.spaceAround,
          barTouchData: BarTouchData(enabled: false),
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= visibleEntries.length) {
                    return const SizedBox.shrink();
                  }

                  final label = visibleEntries[index].key;
                  final parts = label.split(' ');
                  final shortLabel = parts.length > 1
                      ? '${parts.first}\n${parts[1]}...'
                      : label;

                  return Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      shortLabel,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              left: BorderSide(color: AppTheme.textSecondary, width: 1),
            ),
          ),
          barGroups: [
            for (var index = 0; index < visibleEntries.length; index++)
              BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: visibleEntries[index].value.toDouble(),
                    width: 66,
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TipoErroChart extends StatelessWidget {
  const _TipoErroChart({required this.entries});

  final List<MapEntry<ErrorType, int>> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Center(
        child: Text(
          'Nenhum dado disponível.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      );
    }

    final total = entries.fold<int>(0, (sum, entry) => sum + entry.value);
    if (total <= 0) {
      return Center(
        child: Text(
          'Nenhum dado disponível.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      );
    }

    final chartColors = <ErrorType, Color>{
      ErrorType.attentionLack: AppTheme.primary,
      ErrorType.missingContent: const Color(0xFFFFD76A),
      ErrorType.bankTrick: const Color(0xFFF0A23C),
      ErrorType.interpretation: const Color(0xFFDB8C00),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 420;

        try {
          final legend = Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final entry in entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: chartColors[entry.key] ?? AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          '${entry.key.displayName} ${(entry.value / total * 100).round()}%',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppTheme.primaryDark,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );

          final chart = PieChart(
            PieChartData(
              centerSpaceRadius: 50,
              sectionsSpace: 1.5,
              startDegreeOffset: 180,
              sections: entries
                  .map(
                    (entry) => PieChartSectionData(
                      value: entry.value.toDouble(),
                      color: chartColors[entry.key] ?? AppTheme.primary,
                      radius: 56,
                      title: '',
                    ),
                  )
                  .toList(),
            ),
          );

          if (compact) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                legend,
                const SizedBox(height: 16),
                SizedBox(width: 220, height: 220, child: chart),
              ],
            );
          }

          return Row(
            children: [
              SizedBox(width: 150, child: legend),
              Expanded(
                child: Center(
                  child: SizedBox(width: 230, height: 230, child: chart),
                ),
              ),
            ],
          );
        } catch (e) {
          debugPrint('Erro ao renderizar gráfico de tipos: $e');
          return Center(
            child: Text(
              'Erro ao renderizar gráfico',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
            ),
          );
        }
      },
    );
  }
}
