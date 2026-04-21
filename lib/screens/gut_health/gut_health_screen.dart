import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_colors.dart';
import '../../models/supplement.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';

class GutHealthScreen extends StatelessWidget {
  const GutHealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stages = [
      (
        '1. Remove',
        'Eliminate inflammatory triggers, processed foods, alcohol',
        AppColors.error,
        Icons.delete_outline,
      ),
      (
        '2. Repopulate',
        'Probiotics (50B CFU), 30+ plant species/week, fermented foods',
        AppColors.warning,
        Icons.eco,
      ),
      (
        '3. Repair',
        'L-Glutamine, Zinc Carnosine, Collagen, bone broth',
        AppColors.phase2,
        Icons.healing,
      ),
      (
        '4. Rebalance',
        'Stress management, sleep quality, maintenance protocol',
        AppColors.success,
        Icons.balance,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Gut Health')),
      body: Stack(
        children: [
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.pillarGut.withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: '4-Stage Gut Protocol'),
                const SizedBox(height: 12),
                ...stages.asMap().entries.map((entry) {
                  final i = entry.key;
                  final s = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child:
                        EliteCard(
                              child: Row(
                                children: [
                                  Container(
                                    width: 52,
                                    height: 52,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          s.$3.withOpacity(0.30),
                                          s.$3.withOpacity(0.08),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: s.$3.withOpacity(0.4),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: s.$3.withOpacity(0.25),
                                          blurRadius: 14,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Icon(s.$4, color: s.$3, size: 24),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s.$1,
                                          style: TextStyle(
                                            color: s.$3,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 15,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          s.$2,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 380.ms, delay: (i * 80).ms)
                            .slideX(begin: 0.06, end: 0),
                  );
                }),
                const SizedBox(height: 24),
                const SectionHeader(title: 'Daily Gut Checklist'),
                const SizedBox(height: 10),
                EliteCard(
                  child: Column(
                    children: const [
                      _CheckItem('30+ plant species this week'),
                      _CheckItem('1 serving fermented food today'),
                      _CheckItem('Probiotic taken with breakfast'),
                      _CheckItem('L-Glutamine AM + PM (5g each)'),
                      _CheckItem('Zinc Carnosine with meal'),
                      _CheckItem('Avoided trigger foods'),
                      _CheckItem('≥ 37g fiber today'),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 250.ms),
                const SizedBox(height: 24),
                const SectionHeader(title: 'Biomarkers to Track'),
                const SizedBox(height: 10),
                EliteCard(
                  child: Column(
                    children: const [
                      _BiomarkerRow(
                        'Zonulin',
                        '< 48 ng/mL',
                        'Gut permeability',
                      ),
                      _BiomarkerRow(
                        'Calprotectin',
                        '< 50 µg/g',
                        'Inflammation',
                      ),
                      _BiomarkerRow(
                        'Secretory IgA',
                        '510–2,010 µg/mL',
                        'Immune defense',
                      ),
                      _BiomarkerRow('Shannon Index', '> 3.0', 'Diversity'),
                      _BiomarkerRow(
                        'SCFAs (Butyrate)',
                        '> 15%',
                        'Microbiome function',
                      ),
                      _BiomarkerRow(
                        'hsCRP',
                        '< 1.0 mg/L',
                        'Systemic inflammation',
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 350.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckItem extends StatefulWidget {
  final String label;
  const _CheckItem(this.label);
  @override
  State<_CheckItem> createState() => _CheckItemState();
}

class _CheckItemState extends State<_CheckItem> {
  bool _checked = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        gradient: _checked
            ? LinearGradient(
                colors: [
                  AppColors.success.withOpacity(0.14),
                  AppColors.success.withOpacity(0.02),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _checked
              ? AppColors.success.withOpacity(0.35)
              : Colors.transparent,
        ),
      ),
      child: CheckboxListTile(
        value: _checked,
        onChanged: (v) => setState(() => _checked = v ?? false),
        activeColor: AppColors.success,
        title: Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            decoration: _checked ? TextDecoration.lineThrough : null,
            color: _checked ? AppColors.textMuted : AppColors.textPrimary,
          ),
        ),
        dense: true,
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }
}

class _BiomarkerRow extends StatelessWidget {
  final String name;
  final String target;
  final String desc;
  const _BiomarkerRow(this.name, this.target, this.desc);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              name,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.12),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.success.withOpacity(0.3)),
              ),
              child: Text(
                target,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.success,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(desc, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
