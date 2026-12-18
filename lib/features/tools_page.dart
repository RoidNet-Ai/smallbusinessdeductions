import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;

import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import 'checklist_page.dart';
import 'not_deductible_page.dart';
import 'quarterly_page.dart';
import '../tax_engine.dart';
import '../widgets.dart';
import '../widgets/art.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key, required this.store});

  final Store store;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tools = [
      (0, s['toolMileage'], Scene.vehicle),
      (1, s['toolHomeOffice'], Scene.home),
      (2, s['toolQuarterly'], Scene.taxes),
      (3, s['toolNotDeductible'], Scene.mistake),
      (4, s['toolChecklist'], Scene.log),
      (5, s['toolQuarterlyDates'], Scene.taxes),
    ];
    return Scaffold(
      body: PageBody(child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            SceneArt(Scene.calculator, height: 150, radius: 20),
            const SizedBox(height: 16),
            Text(
              s['homeClauses'],
              style: theme.textTheme.headlineSmall?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s['toolsLead'],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF6B6255),
              ),
            ),
            const SizedBox(height: 16),
            for (final (index, title, scene) in tools)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: SizedBox(
                      width: 52,
                      child: SceneArt(scene, height: 52, radius: 12),
                    ),
                    title: Text(title, style: theme.textTheme.titleMedium),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => index == 3
                            ? const NotDeductiblePage()
                            : index == 4
                                ? ChecklistPage(store: store)
                                : index == 5
                                    ? QuarterlyPage(store: store)
                                    : CalculatorPage(
                                        kind: index, title: title),
                      ),
                    ),
                  ),
                ),
              ),
            SectionTitle(s['ratesTitle']),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final rate in mileageRates)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                rate.label,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                            Text(
                              '${rate.centsPerMile.toStringAsFixed(rate.centsPerMile == rate.centsPerMile.roundToDouble() ? 0 : 1)} c',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: AppConfig.seed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      s['ratesNote'],
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF7A7266),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            NoteBox(s.disclaimerText),
          ],
        ),
      )),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.kind, required this.title});

  final int kind;
  final String title;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _a = TextEditingController();
  final _b = TextEditingController();
  double _rate = mileageRates.first.centsPerMile;

  @override
  void initState() {
    super.initState();
    switch (widget.kind) {
      case 0:
        _a.text = '1200';
      case 1:
        _a.text = '150';
        _b.text = '5';
      case 2:
        _a.text = '12000';
        _b.text = '22';
    }
  }

  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    super.dispose();
  }

  double _v(TextEditingController c) =>
      double.tryParse(c.text.replaceAll(',', '.').trim()) ?? 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = _v(_a);
    final b = _v(_b);
    final List<Widget> fields;
    final List<(String, String)> results;
    switch (widget.kind) {
      case 0:
        final deduction = mileageDeduction(miles: a, centsPerMile: _rate);
        fields = [
          _field(s['calcMiles'], _a),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['calcMileRate'],
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppConfig.seed,
                  ),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<double>(
                  initialValue: _rate,
                  items: [
                    for (final rate in mileageRates)
                      DropdownMenuItem(
                        value: rate.centsPerMile,
                        child: Text('${rate.label}  ${rate.centsPerMile} c'),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => _rate = value ?? _rate),
                ),
              ],
            ),
          ),
        ];
        results = [(s['calcDeduction'], money(deduction))];
      case 1:
        final rate = b <= 0 ? 5.0 : b;
        final deduction = simplifiedHomeOffice(
          squareFeet: a,
          ratePerSquareFoot: rate,
        );
        fields = [
          _field(s['calcSquareFeet'], _a),
          _field(s['calcRatePerFoot'], _b),
        ];
        results = [
          (s['calcDeduction'], money(deduction)),
          (s['calcCapped'], a > 300 ? s['yes'] : s['no']),
        ];
      default:
        final estimate = quarterlySetAside(
          netProfit: a,
          incomeTaxRatePercent: b,
        );
        fields = [
          _field(s['calcNetProfit'], _a),
          _field(s['calcIncomeRate'], _b),
        ];
        results = [
          (s['calcSeTax'], money(estimate.selfEmployment)),
          (s['calcIncomeTax'], money(estimate.incomeTax)),
          (s['calcSetAside'], money(estimate.total)),
        ];
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: PageBody(child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          ...fields,
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppConfig.seed,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                for (final (label, value) in results)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            label,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        Text(
                          value,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          NoteBox(s.disclaimerText),
        ],
      )),
    );
  }

  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppConfig.seed,
                ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }
}
