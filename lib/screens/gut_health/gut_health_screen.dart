import 'package:flutter/material.dart';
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: '4-Stage Gut Protocol'),
            const SizedBox(height: 12),
            ...stages.map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: EliteCard(
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: s.$3.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(s.$4, color: s.$3, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.$1,
                              style: TextStyle(
                                color: s.$3,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              s.$2,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            const SectionHeader(title: 'Daily Gut Checklist'),
            const SizedBox(height: 8),
            EliteCard(
              child: Column(
                children: [
                  _CheckItem('30+ plant species this week'),
                  _CheckItem('1 serving fermented food today'),
                  _CheckItem('Probiotic taken with breakfast'),
                  _CheckItem('L-Glutamine AM + PM (5g each)'),
                  _CheckItem('Zinc Carnosine with meal'),
                  _CheckItem('Avoided trigger foods'),
                  _CheckItem('\u226537g fiber today'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const SectionHeader(title: 'Biomarkers to Track'),
            const SizedBox(height: 8),
            EliteCard(
              child: Column(
                children: [
                  _BiomarkerRow('Zonulin', '<48 ng/mL', 'Gut permeability'),
                  _BiomarkerRow(
                    'Calprotectin',
                    '<50 \u00b5g/g',
                    'Inflammation',
                  ),
                  _BiomarkerRow(
                    'Secretory IgA',
                    '510-2,010 \u00b5g/mL',
                    'Immune defense',
                  ),
                  _BiomarkerRow('Shannon Index', '>3.0', 'Diversity'),
                  _BiomarkerRow(
                    'SCFAs (Butyrate)',
                    '>15%',
                    'Microbiome function',
                  ),
                  _BiomarkerRow('hsCRP', '<1.0 mg/L', 'Systemic inflammation'),
                ],
              ),
            ),
          ],
        ),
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
    return CheckboxListTile(
      value: _checked,
      onChanged: (v) => setState(() => _checked = v ?? false),
      title: Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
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
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(name, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Expanded(
            flex: 2,
            child: Text(
              target,
              style: TextStyle(
                color: AppColors.success,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(desc, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
