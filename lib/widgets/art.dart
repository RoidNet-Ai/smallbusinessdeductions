import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';

/// The app's one drawing style: flat cut-paper shapes, no outlines, a deep
/// pine wash behind a persimmon object, brass only for money. Every screen
/// opens with one of these, so a picture carries the idea before the words do.
enum Scene {
  hero,
  vehicle,
  home,
  equipment,
  software,
  marketing,
  professional,
  travel,
  meals,
  education,
  insurance,
  retirement,
  financial,
  startup,
  contractors,
  premises,
  payroll,
  gifts,
  depreciation,
  inventory,
  phone,
  banking,
  taxes,
  debts,
  covers,
  limit,
  locked,
  keep,
  mistake,
  book,
  calculator,
  log,
  settings,
  welcome,
}

/// Which scene belongs to a longer read. Every guide gets its own, so a guide
/// about a mileage rate opens with a car and not a generic book.
Scene sceneForGuide(String id) => switch (id) {
      'g-how-it-works' => Scene.covers,
      'g-mileage' => Scene.travel,
      'g-mileage-lock' => Scene.vehicle,
      'g-home-office' => Scene.home,
      'g-quarterly' => Scene.taxes,
      'g-records' => Scene.keep,
      'g-records-letter' => Scene.log,
      'g-audit-folder' => Scene.book,
      'g-first-year' => Scene.startup,
      'g-full-return' => Scene.professional,
      'g-se-qbi' => Scene.financial,
      'g-season' => Scene.calculator,
      'g-product-return' => Scene.premises,
      'g-stock-count' => Scene.inventory,
      'g-first-employee' => Scene.payroll,
      'g-mixed-use' => Scene.equipment,
      'g-home-exclusive' => Scene.home,
      'g-travel-trip' => Scene.travel,
      'g-separate-money' => Scene.banking,
      'g-underpayment' => Scene.taxes,
      'g-receipt-habit' => Scene.keep,
      'g-subscription-sweep' => Scene.software,
      _ => Scene.hero,
    };

/// The second picture inside a longer read, partway down the page, so a guide
/// is not one wall of text under one illustration.
Scene sceneAccentForGuide(String id) => switch (id) {
      // the paragraph on finding out during an audit
      'g-how-it-works' => Scene.mistake,
      // the paragraph that says an app on the phone is enough
      'g-mileage' => Scene.phone,
      // the paragraph on depreciation closing the rate
      'g-mileage-lock' => Scene.locked,
      // the paragraph on the square-foot calculation
      'g-home-office' => Scene.calculator,
      // the paragraph on moving a share aside each time a client pays
      'g-quarterly' => Scene.banking,
      // the paragraph on separate accounts and one place for everything
      'g-records' => Scene.settings,
      // the paragraph on what goes in the folder
      'g-audit-folder' => Scene.keep,
      // the paragraph on keeping the originals
      'g-records-letter' => Scene.book,
      // the paragraph on reading the quarterly totals
      'g-first-year' => Scene.log,
      // the paragraph on the tax lines at the end
      'g-full-return' => Scene.taxes,
      // the paragraph on income tax on the profit
      'g-se-qbi' => Scene.professional,
      // the paragraph on working the families never claimed
      'g-season' => Scene.covers,
      // the paragraph on market fees and the November ads
      'g-product-return' => Scene.marketing,
      // the paragraph on valuing what is on the shelf
      'g-stock-count' => Scene.premises,
      // the paragraph on holding back tax from each wage
      'g-first-employee' => Scene.contractors,
      // the paragraph on the receipt that never got written
      'g-mixed-use' => Scene.calculator,
      // the paragraph on the room that is also a guest room
      'g-home-exclusive' => Scene.limit,
      // the paragraph on the hotel folio
      'g-travel-trip' => Scene.meals,
      // the paragraph on the tax share moved aside
      'g-separate-money' => Scene.settings,
      // the paragraph on the June recalculation
      'g-underpayment' => Scene.calculator,
      // the paragraph on the lost paper
      'g-receipt-habit' => Scene.phone,
      // the paragraph on the renewal dates
      'g-subscription-sweep' => Scene.log,
      _ => Scene.hero,
    };

/// Which scene belongs to a family of deductions.
Scene sceneForFamily(String id) => switch (id) {
      'vehicle' => Scene.vehicle,
      'home' => Scene.home,
      'equipment' => Scene.equipment,
      'software' => Scene.software,
      'marketing' => Scene.marketing,
      'professional' => Scene.professional,
      'travel' => Scene.travel,
      'meals' => Scene.meals,
      'education' => Scene.education,
      'insurance' => Scene.insurance,
      'retirement' => Scene.retirement,
      'financial' => Scene.financial,
      'startup' => Scene.startup,
      'contractors' => Scene.contractors,
      'premises' => Scene.premises,
      'payroll' => Scene.payroll,
      'gifts' => Scene.gifts,
      'depreciation' => Scene.depreciation,
      'inventory' => Scene.inventory,
      'phone' => Scene.phone,
      'banking' => Scene.banking,
      'taxes' => Scene.taxes,
      'debts' => Scene.debts,
      _ => Scene.hero,
    };

class SceneArt extends StatelessWidget {
  const SceneArt(
    this.scene, {
    super.key,
    this.height = 132,
    this.radius = 18,
  });

  final Scene scene;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: _ScenePainter(scene: scene),
          isComplex: true,
        ),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  _ScenePainter({required this.scene});

  final Scene scene;

  @override
  void paint(Canvas canvas, Size size) {
    final p = _Pen(canvas, size);
    p.wash();
    switch (scene) {
      case Scene.hero:
        _hero(p);
      case Scene.vehicle:
        _vehicle(p);
      case Scene.home:
        _home(p);
      case Scene.equipment:
        _equipment(p);
      case Scene.software:
        _software(p);
      case Scene.marketing:
        _marketing(p);
      case Scene.professional:
        _professional(p);
      case Scene.travel:
        _travel(p);
      case Scene.meals:
        _meals(p);
      case Scene.education:
        _education(p);
      case Scene.insurance:
        _insurance(p);
      case Scene.retirement:
        _retirement(p);
      case Scene.financial:
        _financial(p);
      case Scene.startup:
        _startup(p);
      case Scene.contractors:
        _contractors(p);
      case Scene.premises:
        _premises(p);
      case Scene.payroll:
        _payroll(p);
      case Scene.gifts:
        _gifts(p);
      case Scene.depreciation:
        _depreciation(p);
      case Scene.inventory:
        _inventory(p);
      case Scene.phone:
        _phone(p);
      case Scene.banking:
        _banking(p);
      case Scene.taxes:
        _taxes(p);
      case Scene.debts:
        _debts(p);
      case Scene.covers:
        _covers(p);
      case Scene.limit:
        _limit(p);
      case Scene.locked:
        _locked(p);
      case Scene.keep:
        _keep(p);
      case Scene.mistake:
        _mistake(p);
      case Scene.book:
        _book(p);
      case Scene.calculator:
        _calculator(p);
      case Scene.log:
        _log(p);
      case Scene.settings:
        _settings(p);
      case Scene.welcome:
        _welcome(p);
    }
  }

  // ---------------------------------------------------------------- scenes

  void _hero(_Pen p) {
    for (var i = 0; i < 3; i++) {
      final x = 0.1 + i * 0.035;
      final y = 0.52 - i * 0.06;
      p.cardFill(x, y, 0.3, 0.36, p.chalk, r: 0.012, tilt: -0.06 + i * 0.03);
      p.bar(x + 0.035, y + 0.07, 0.16, 0.014, p.mutedSoft);
      p.bar(x + 0.035, y + 0.12, 0.2, 0.014, p.mutedSoft);
      p.bar(x + 0.035, y + 0.17, 0.11, 0.014, p.mutedSoft);
    }
    p.arrow(0.44, 0.66, 0.56, 0.5, p.accent, 0.022);
    p.cardFill(0.58, 0.3, 0.3, 0.44, p.cardColor, r: 0.02);
    p.bar(0.615, 0.36, 0.15, 0.016, p.pine);
    for (var i = 0; i < 4; i++) {
      p.bar(0.615, 0.43 + i * 0.06, i == 3 ? 0.1 : 0.2, 0.013, p.hair);
    }
    p.cardFill(0.6, 0.62, 0.2, 0.05, p.accent, r: 0.012);
    p.coin(0.86, 0.24, 0.055, p.brass);
    p.coin(0.9, 0.72, 0.04, p.brass);
  }

  void _vehicle(_Pen p) {
    p.bar(0.06, 0.7, 0.88, 0.02, p.pineMid);
    for (var i = 0; i < 5; i++) {
      p.bar(0.1 + i * 0.18, 0.755, 0.08, 0.012, p.hair);
    }
    p.rr(0.18, 0.38, 0.46, 0.24, p.chalk, r: 0.03);
    p.rr(0.5, 0.28, 0.2, 0.18, p.chalk, r: 0.03);
    p.rr(0.53, 0.31, 0.14, 0.1, p.pineMid, r: 0.02);
    p.rr(0.2, 0.42, 0.24, 0.1, p.pineMid, r: 0.02);
    p.circle(0.3, 0.63, 0.055, p.pine);
    p.circle(0.3, 0.63, 0.022, p.chalk);
    p.circle(0.56, 0.63, 0.055, p.pine);
    p.circle(0.56, 0.63, 0.022, p.chalk);
    p.circle(0.82, 0.2, 0.07, p.brass);
    p.bar(0.76, 0.34, 0.12, 0.014, p.accent);
    p.bar(0.79, 0.39, 0.08, 0.014, p.accent);
  }

  void _home(_Pen p) {
    p.rr(0.08, 0.14, 0.34, 0.34, p.cardColor, r: 0.02);
    p.bar(0.25, 0.16, 0.014, 0.3, p.pineMid);
    p.bar(0.1, 0.3, 0.3, 0.014, p.pineMid);
    p.rr(0.1, 0.62, 0.8, 0.03, p.pine, r: 0.01);
    p.bar(0.16, 0.65, 0.02, 0.16, p.pine);
    p.bar(0.82, 0.65, 0.02, 0.16, p.pine);
    p.rr(0.46, 0.44, 0.26, 0.18, p.chalk, r: 0.02);
    p.rr(0.5, 0.4, 0.18, 0.05, p.pineMid, r: 0.015);
    p.bar(0.66, 0.24, 0.02, 0.18, p.pine);
    p.path((path) {
      path.moveTo(0.63, 0.24);
      path.lineTo(0.71, 0.24);
      path.lineTo(0.7, 0.16);
      path.lineTo(0.64, 0.16);
      path.close();
    }, p.accent);
    p.circle(0.67, 0.15, 0.03, p.brass);
    p.bar(0.18, 0.58, 0.1, 0.04, p.pineMid);
    p.bar(0.3, 0.55, 0.07, 0.07, p.accent);
  }

  void _equipment(_Pen p) {
    p.path((path) {
      path.moveTo(0.14, 0.44);
      path.lineTo(0.66, 0.44);
      path.lineTo(0.74, 0.66);
      path.lineTo(0.06, 0.66);
      path.close();
    }, p.chalk);
    p.rr(0.18, 0.2, 0.44, 0.26, p.pine, r: 0.015);
    p.rr(0.21, 0.23, 0.38, 0.2, p.mint, r: 0.01);
    p.bar(0.24, 0.28, 0.2, 0.012, p.pineMid);
    p.bar(0.24, 0.32, 0.14, 0.012, p.pineMid);
    p.bar(0.24, 0.36, 0.24, 0.012, p.pineMid);
    p.rr(0.6, 0.5, 0.26, 0.18, p.pineMid, r: 0.03);
    p.circle(0.73, 0.59, 0.07, p.pine);
    p.circle(0.73, 0.59, 0.035, p.brass);
    p.rr(0.62, 0.46, 0.08, 0.05, p.pineMid, r: 0.01);
    p.circle(0.24, 0.76, 0.03, p.accent);
  }

  void _software(_Pen p) {
    p.rr(0.1, 0.16, 0.5, 0.34, p.cardColor, r: 0.02);
    p.bar(0.1, 0.22, 0.5, 0.05, p.mint);
    p.circle(0.14, 0.245, 0.012, p.accent);
    p.circle(0.18, 0.245, 0.012, p.brass);
    p.circle(0.22, 0.245, 0.012, p.pineMid);
    p.bar(0.16, 0.34, 0.34, 0.014, p.hair);
    p.bar(0.16, 0.4, 0.26, 0.014, p.hair);
    p.rr(0.42, 0.4, 0.48, 0.36, p.pine, r: 0.02);
    p.bar(0.42, 0.46, 0.48, 0.05, p.pineMid);
    p.circle(0.46, 0.485, 0.012, p.accent);
    p.bar(0.5, 0.58, 0.3, 0.014, p.mint);
    p.bar(0.5, 0.64, 0.2, 0.014, p.mint);
    p.rr(0.52, 0.68, 0.2, 0.045, p.accent, r: 0.01);
    p.circle(0.84, 0.3, 0.05, p.brass);
  }

  void _marketing(_Pen p) {
    p.path((path) {
      path.moveTo(0.18, 0.4);
      path.lineTo(0.5, 0.24);
      path.lineTo(0.5, 0.68);
      path.lineTo(0.18, 0.54);
      path.close();
    }, p.pine);
    p.rr(0.1, 0.4, 0.1, 0.14, p.pineMid, r: 0.02);
    for (var i = 0; i < 3; i++) {
      final r = 0.1 + i * 0.07;
      p.arc(0.52, 0.46, r, p.accent, 0.018, -0.9, 1.8);
    }
    p.bar(0.24, 0.7, 0.02, 0.12, p.pineMid);
    p.bar(0.34, 0.72, 0.02, 0.1, p.pineMid);
    p.circle(0.78, 0.22, 0.03, p.brass);
    p.circle(0.86, 0.34, 0.018, p.accent);
  }

  void _professional(_Pen p) {
    p.rr(0.16, 0.42, 0.56, 0.3, p.pine, r: 0.03);
    p.rr(0.16, 0.46, 0.56, 0.05, p.pineMid, r: 0.01);
    p.rr(0.36, 0.34, 0.16, 0.08, p.pineMid, r: 0.02);
    p.rr(0.4, 0.36, 0.08, 0.06, p.chalk, r: 0.01);
    p.cardFill(0.56, 0.24, 0.3, 0.14, p.cardColor, r: 0.015, tilt: -0.12);
    p.path((path) {
      path.moveTo(0.6, 0.31);
      path.cubicTo(0.65, 0.26, 0.68, 0.35, 0.72, 0.3);
      path.cubicTo(0.76, 0.25, 0.78, 0.33, 0.82, 0.29);
    }, null, stroke: p.accent, width: 0.012);
    p.circle(0.24, 0.78, 0.03, p.brass);
  }

  void _travel(_Pen p) {
    p.path((path) {
      path.moveTo(0.2, 0.5);
      path.lineTo(0.72, 0.3);
      path.lineTo(0.86, 0.34);
      path.lineTo(0.42, 0.56);
      path.close();
    }, p.pine);
    p.path((path) {
      path.moveTo(0.44, 0.54);
      path.lineTo(0.3, 0.68);
      path.lineTo(0.38, 0.7);
      path.lineTo(0.5, 0.58);
      path.close();
    }, p.pineMid);
    p.rr(0.14, 0.58, 0.24, 0.22, p.accent, r: 0.02);
    p.bar(0.2, 0.58, 0.012, 0.22, p.chalk);
    p.bar(0.26, 0.58, 0.012, 0.22, p.chalk);
    p.rr(0.22, 0.54, 0.08, 0.05, p.pineMid, r: 0.01);
    for (var i = 0; i < 4; i++) {
      p.circle(0.6 + i * 0.08, 0.72 - i * 0.02, 0.008, p.pineMid);
    }
  }

  void _meals(_Pen p) {
    p.circle(0.44, 0.52, 0.24, p.chalk);
    p.circle(0.44, 0.52, 0.16, p.mint);
    p.circle(0.44, 0.52, 0.09, p.brass);
    p.rr(0.74, 0.3, 0.022, 0.42, p.pine, r: 0.01);
    for (var i = 0; i < 3; i++) {
      p.bar(0.72, 0.3 + i * 0.02, 0.062, 0.012, p.pine);
    }
    p.rr(0.1, 0.34, 0.02, 0.36, p.pine, r: 0.01);
    p.rr(0.1, 0.34, 0.07, 0.06, p.pine, r: 0.02);
    p.rr(0.2, 0.62, 0.14, 0.1, p.pineMid, r: 0.02);
    p.bar(0.2, 0.62, 0.14, 0.02, p.accent);
  }

  void _education(_Pen p) {
    p.rr(0.12, 0.56, 0.26, 0.06, p.pine, r: 0.01);
    p.rr(0.14, 0.48, 0.24, 0.07, p.pineMid, r: 0.01);
    p.rr(0.11, 0.4, 0.27, 0.07, p.accent, r: 0.01);
    p.path((path) {
      path.moveTo(0.3, 0.24);
      path.lineTo(0.52, 0.3);
      path.lineTo(0.74, 0.24);
      path.lineTo(0.52, 0.16);
      path.close();
    }, p.pine);
    p.bar(0.52, 0.3, 0.02, 0.08, p.brass);
    p.circle(0.56, 0.4, 0.022, p.brass);
    p.bar(0.62, 0.6, 0.24, 0.014, p.hair);
    p.bar(0.62, 0.66, 0.18, 0.014, p.hair);
  }

  void _insurance(_Pen p) {
    p.path((path) {
      path.moveTo(0.4, 0.16);
      path.lineTo(0.64, 0.24);
      path.lineTo(0.64, 0.52);
      path.cubicTo(0.64, 0.68, 0.5, 0.76, 0.4, 0.8);
      path.cubicTo(0.3, 0.76, 0.16, 0.68, 0.16, 0.52);
      path.lineTo(0.16, 0.24);
      path.close();
    }, p.pine);
    p.path((path) {
      path.moveTo(0.28, 0.48);
      path.lineTo(0.37, 0.58);
      path.lineTo(0.53, 0.38);
    }, null, stroke: p.accent, width: 0.035);
    p.circle(0.8, 0.6, 0.06, p.brass);
    p.bar(0.72, 0.74, 0.16, 0.014, p.hair);
    p.bar(0.76, 0.8, 0.08, 0.014, p.hair);
  }

  void _retirement(_Pen p) {
    p.rr(0.28, 0.32, 0.34, 0.4, p.chalk, r: 0.08);
    p.rr(0.26, 0.3, 0.38, 0.06, p.pine, r: 0.02);
    p.rr(0.34, 0.44, 0.22, 0.2, p.mint, r: 0.02);
    for (var i = 0; i < 3; i++) {
      p.circle(0.38 + i * 0.07, 0.56 + (i.isEven ? 0.02 : 0.0), 0.032,
          i == 1 ? p.brass : p.brassSoft);
    }
    p.circle(0.74, 0.3, 0.05, p.brass);
    p.bar(0.72, 0.3, 0.04, 0.06, p.brass);
    p.bar(0.14, 0.74, 0.72, 0.014, p.hair);
  }

  void _financial(_Pen p) {
    p.path((path) {
      path.moveTo(0.16, 0.4);
      path.lineTo(0.5, 0.2);
      path.lineTo(0.84, 0.4);
      path.close();
    }, p.pine);
    for (var i = 0; i < 4; i++) {
      p.rr(0.2 + i * 0.16, 0.44, 0.07, 0.26, p.pineMid, r: 0.012);
    }
    p.bar(0.14, 0.72, 0.72, 0.03, p.pine);
    p.circle(0.66, 0.6, 0.06, p.brass);
    p.bar(0.63, 0.6, 0.06, 0.014, p.chalk);
  }

  void _startup(_Pen p) {
    p.path((path) {
      path.moveTo(0.5, 0.14);
      path.cubicTo(0.66, 0.28, 0.68, 0.5, 0.58, 0.66);
      path.lineTo(0.42, 0.66);
      path.cubicTo(0.32, 0.5, 0.34, 0.28, 0.5, 0.14);
      path.close();
    }, p.pine);
    p.circle(0.5, 0.38, 0.05, p.chalk);
    p.path((path) {
      path.moveTo(0.34, 0.56);
      path.lineTo(0.24, 0.72);
      path.lineTo(0.4, 0.68);
      path.close();
    }, p.pineMid);
    p.path((path) {
      path.moveTo(0.66, 0.56);
      path.lineTo(0.76, 0.72);
      path.lineTo(0.6, 0.68);
      path.close();
    }, p.pineMid);
    p.path((path) {
      path.moveTo(0.42, 0.68);
      path.lineTo(0.5, 0.88);
      path.lineTo(0.58, 0.68);
      path.close();
    }, p.accent);
    p.circle(0.78, 0.24, 0.03, p.brass);
    p.circle(0.24, 0.28, 0.02, p.brass);
  }

  void _contractors(_Pen p) {
    p.cardFill(0.34, 0.16, 0.32, 0.4, p.cardColor, r: 0.02);
    p.rr(0.44, 0.13, 0.12, 0.06, p.pineMid, r: 0.015);
    for (var i = 0; i < 3; i++) {
      p.circle(0.44, 0.3 + i * 0.08, 0.016, p.accent);
      p.bar(0.48, 0.295 + i * 0.08, 0.14, 0.012, p.hair);
    }
    p.circle(0.2, 0.66, 0.07, p.pine);
    p.rr(0.1, 0.74, 0.2, 0.1, p.pine, r: 0.04);
    p.circle(0.72, 0.64, 0.07, p.pineMid);
    p.rr(0.62, 0.72, 0.2, 0.1, p.pineMid, r: 0.04);
  }

  void _premises(_Pen p) {
    p.rr(0.16, 0.4, 0.68, 0.36, p.chalk, r: 0.02);
    for (var i = 0; i < 5; i++) {
      p.path((path) {
        path.moveTo(0.16 + i * 0.136, 0.4);
        path.lineTo(0.16 + i * 0.136, 0.34);
        path.lineTo(0.296 + i * 0.136, 0.34);
        path.lineTo(0.296 + i * 0.136, 0.4);
        path.arcToPoint(Offset(0.16 + i * 0.136, 0.4),
            radius: const Radius.circular(0.07));
        path.close();
      }, i.isEven ? p.accent : p.cardColor);
    }
    p.rr(0.4, 0.52, 0.2, 0.24, p.pine, r: 0.02);
    p.circle(0.56, 0.64, 0.012, p.brass);
    p.rr(0.22, 0.54, 0.12, 0.1, p.mint, r: 0.015);
    p.rr(0.66, 0.54, 0.12, 0.1, p.mint, r: 0.015);
  }

  void _payroll(_Pen p) {
    p.rr(0.5, 0.16, 0.34, 0.32, p.cardColor, r: 0.02);
    p.bar(0.5, 0.24, 0.34, 0.05, p.pine);
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 4; c++) {
        p.rr(0.54 + c * 0.07, 0.33 + r * 0.05, 0.045, 0.032,
            (r == 1 && c == 2) ? p.accent : p.hair, r: 0.008);
      }
    }
    p.circle(0.24, 0.4, 0.08, p.pine);
    p.rr(0.12, 0.5, 0.24, 0.12, p.pine, r: 0.05);
    p.circle(0.42, 0.52, 0.06, p.pineMid);
    p.rr(0.33, 0.6, 0.18, 0.1, p.pineMid, r: 0.04);
    p.bar(0.14, 0.8, 0.66, 0.014, p.hair);
  }

  void _gifts(_Pen p) {
    p.rr(0.24, 0.42, 0.44, 0.3, p.pine, r: 0.02);
    p.rr(0.2, 0.34, 0.52, 0.1, p.pineMid, r: 0.02);
    p.bar(0.44, 0.34, 0.05, 0.38, p.accent);
    p.path((path) {
      path.moveTo(0.46, 0.34);
      path.cubicTo(0.36, 0.2, 0.2, 0.28, 0.32, 0.34);
      path.close();
    }, p.accent);
    p.path((path) {
      path.moveTo(0.48, 0.34);
      path.cubicTo(0.58, 0.2, 0.74, 0.28, 0.62, 0.34);
      path.close();
    }, p.accent);
    p.circle(0.82, 0.24, 0.025, p.brass);
  }

  void _depreciation(_Pen p) {
    p.bar(0.14, 0.74, 0.72, 0.02, p.pine);
    final heights = [0.42, 0.34, 0.24, 0.14];
    for (var i = 0; i < 4; i++) {
      p.rr(0.18 + i * 0.17, 0.74 - heights[i], 0.12, heights[i],
          i == 3 ? p.accent : p.pineMid, r: 0.015);
    }
    p.bar(0.14, 0.18, 0.3, 0.02, p.pine);
    p.circle(0.72, 0.3, 0.05, p.brass);
    p.bar(0.66, 0.3, 0.12, 0.012, p.chalk);
  }

  void _inventory(_Pen p) {
    p.cardFill(0.14, 0.48, 0.26, 0.26, p.chalk, r: 0.015);
    p.cardFill(0.18, 0.22, 0.26, 0.26, p.mint, r: 0.015);
    p.bar(0.18, 0.35, 0.26, 0.02, p.pineMid);
    p.cardFill(0.46, 0.38, 0.3, 0.3, p.pine, r: 0.015);
    p.bar(0.46, 0.5, 0.3, 0.03, p.pineMid);
    p.bar(0.58, 0.38, 0.03, 0.3, p.accent);
    for (var i = 0; i < 5; i++) {
      p.bar(0.8, 0.3 + i * 0.06, i.isEven ? 0.03 : 0.02, 0.04, p.pine);
    }
  }

  void _phone(_Pen p) {
    // A log on the screen, not a route: four ruled lines, two of them ticked.
    p.rr(0.34, 0.12, 0.32, 0.6, p.pine, r: 0.04);
    p.rr(0.37, 0.17, 0.26, 0.48, p.mint, r: 0.02);
    p.bar(0.44, 0.1, 0.12, 0.02, p.pineMid);
    p.circle(0.5, 0.68, 0.016, p.chalk);
    for (var i = 0; i < 4; i++) {
      final y = 0.25 + i * 0.1;
      p.bar(0.43, y, 0.14, 0.012, p.pineMid);
      if (i < 2) {
        // a tick against the first two lines
        p.path((path) {
          path.moveTo(0.4, y + 0.005);
          path.lineTo(0.415, y + 0.025);
          path.lineTo(0.44, y - 0.02);
        }, null, stroke: p.accent, width: 0.014);
      }
    }
  }

  void _banking(_Pen p) {
    p.rr(0.14, 0.28, 0.44, 0.3, p.pine, r: 0.03);
    p.bar(0.14, 0.36, 0.44, 0.05, p.pineMid);
    p.rr(0.2, 0.46, 0.1, 0.07, p.brass, r: 0.01);
    p.bar(0.36, 0.47, 0.16, 0.014, p.mint);
    p.bar(0.36, 0.51, 0.1, 0.014, p.mint);
    p.rr(0.5, 0.5, 0.3, 0.34, p.cardColor, r: 0.02);
    p.bar(0.5, 0.56, 0.3, 0.04, p.mint);
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 3; c++) {
        p.rr(0.55 + c * 0.075, 0.63 + r * 0.06, 0.055, 0.04, p.hair,
            r: 0.008);
      }
    }
    p.rr(0.58, 0.79, 0.1, 0.05, p.accent, r: 0.01);
  }

  void _taxes(_Pen p) {
    p.cardFill(0.22, 0.12, 0.42, 0.56, p.cardColor, r: 0.02);
    p.bar(0.28, 0.2, 0.2, 0.02, p.pine);
    for (var i = 0; i < 5; i++) {
      p.bar(0.28, 0.3 + i * 0.07, i == 4 ? 0.14 : 0.26, 0.014, p.hair);
    }
    p.rr(0.28, 0.62, 0.2, 0.04, p.mint, r: 0.01);
    p.circle(0.66, 0.62, 0.12, p.accent);
    p.circle(0.66, 0.62, 0.08, p.chalk);
    p.bar(0.6, 0.62, 0.12, 0.018, p.accent);
  }

  void _debts(_Pen p) {
    p.rr(0.16, 0.2, 0.4, 0.52, p.cardColor, r: 0.02);
    for (var i = 0; i < 4; i++) {
      p.bar(0.22, 0.3 + i * 0.08, 0.28, 0.014, p.hair);
      p.bar(0.22, 0.33 + i * 0.08, 0.18, 0.014, p.hair);
    }
    p.circle(0.66, 0.5, 0.16, p.accent);
    p.path((path) {
      path.moveTo(0.58, 0.42);
      path.lineTo(0.74, 0.58);
      path.moveTo(0.74, 0.42);
      path.lineTo(0.58, 0.58);
    }, null, stroke: p.chalk, width: 0.03);
  }

  void _covers(_Pen p) {
    p.path((path) {
      path.moveTo(0.12, 0.3);
      path.lineTo(0.42, 0.3);
      path.lineTo(0.48, 0.38);
      path.lineTo(0.88, 0.38);
      path.lineTo(0.88, 0.78);
      path.lineTo(0.12, 0.78);
      path.close();
    }, p.pine);
    p.path((path) {
      path.moveTo(0.12, 0.44);
      path.lineTo(0.88, 0.44);
      path.lineTo(0.82, 0.8);
      path.lineTo(0.18, 0.8);
      path.close();
    }, p.pineMid);
    p.cardFill(0.3, 0.26, 0.34, 0.3, p.cardColor, r: 0.015, tilt: -0.04);
    p.bar(0.36, 0.34, 0.2, 0.014, p.hair);
    p.bar(0.36, 0.39, 0.14, 0.014, p.hair);
    p.bar(0.36, 0.44, 0.18, 0.014, p.accent);
    p.circle(0.76, 0.26, 0.05, p.brass);
  }

  void _limit(_Pen p) {
    p.rr(0.1, 0.44, 0.8, 0.14, p.chalk, r: 0.03);
    for (var i = 0; i < 9; i++) {
      p.bar(0.14 + i * 0.088, 0.44, 0.008, i.isEven ? 0.09 : 0.05, p.pineMid);
    }
    p.bar(0.62, 0.3, 0.03, 0.44, p.accent);
    p.circle(0.635, 0.26, 0.055, p.accent);
    p.bar(0.3, 0.68, 0.3, 0.014, p.hair);
  }

  void _locked(_Pen p) {
    // A padlock: the rule that shuts the door, not a rate on a dial.
    p.path((path) {
      path.moveTo(0.36, 0.42);
      path.lineTo(0.36, 0.3);
      path.cubicTo(0.36, 0.16, 0.64, 0.16, 0.64, 0.3);
      path.lineTo(0.64, 0.42);
    }, null, stroke: p.pineMid, width: 0.05);
    p.rr(0.28, 0.42, 0.44, 0.38, p.pine, r: 0.04);
    p.circle(0.5, 0.58, 0.045, p.chalk);
    p.bar(0.488, 0.6, 0.024, 0.09, p.chalk);
  }

  void _keep(_Pen p) {
    p.path((path) {
      path.moveTo(0.3, 0.16);
      path.lineTo(0.7, 0.16);
      path.lineTo(0.7, 0.82);
      path.lineTo(0.64, 0.76);
      path.lineTo(0.58, 0.82);
      path.lineTo(0.52, 0.76);
      path.lineTo(0.46, 0.82);
      path.lineTo(0.4, 0.76);
      path.lineTo(0.34, 0.82);
      path.lineTo(0.3, 0.76);
      path.close();
    }, p.cardColor);
    p.bar(0.36, 0.26, 0.28, 0.016, p.pine);
    for (var i = 0; i < 3; i++) {
      p.bar(0.36, 0.36 + i * 0.07, i == 2 ? 0.14 : 0.22, 0.012, p.hair);
    }
    p.bar(0.36, 0.62, 0.16, 0.03, p.accent);
    p.path((path) {
      path.moveTo(0.68, 0.24);
      path.lineTo(0.68, 0.4);
      path.cubicTo(0.68, 0.46, 0.76, 0.46, 0.76, 0.4);
      path.lineTo(0.76, 0.22);
      path.cubicTo(0.76, 0.16, 0.66, 0.16, 0.66, 0.22);
    }, null, stroke: p.brass, width: 0.016);
  }

  void _mistake(_Pen p) {
    p.path((path) {
      path.moveTo(0.5, 0.16);
      path.lineTo(0.88, 0.8);
      path.lineTo(0.12, 0.8);
      path.close();
    }, p.persimmonWash);
    p.path((path) {
      path.moveTo(0.5, 0.16);
      path.lineTo(0.88, 0.8);
      path.lineTo(0.12, 0.8);
      path.close();
    }, null, stroke: p.accent, width: 0.03);
    p.bar(0.485, 0.4, 0.03, 0.18, p.accent);
    p.circle(0.5, 0.66, 0.022, p.accent);
  }

  void _book(_Pen p) {
    p.path((path) {
      path.moveTo(0.1, 0.28);
      path.cubicTo(0.28, 0.22, 0.44, 0.26, 0.5, 0.32);
      path.lineTo(0.5, 0.78);
      path.cubicTo(0.42, 0.72, 0.26, 0.7, 0.1, 0.74);
      path.close();
    }, p.chalk);
    p.path((path) {
      path.moveTo(0.9, 0.28);
      path.cubicTo(0.72, 0.22, 0.56, 0.26, 0.5, 0.32);
      path.lineTo(0.5, 0.78);
      path.cubicTo(0.58, 0.72, 0.74, 0.7, 0.9, 0.74);
      path.close();
    }, p.mint);
    p.bar(0.5, 0.32, 0.012, 0.46, p.pineMid);
    for (var i = 0; i < 3; i++) {
      p.bar(0.18, 0.38 + i * 0.08, 0.24, 0.012, p.hair);
      p.bar(0.58, 0.38 + i * 0.08, 0.24, 0.012, p.pineMid);
    }
  }

  void _calculator(_Pen p) {
    p.rr(0.28, 0.12, 0.44, 0.68, p.pine, r: 0.04);
    p.rr(0.34, 0.18, 0.32, 0.16, p.mint, r: 0.02);
    p.bar(0.38, 0.25, 0.18, 0.03, p.pine);
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 3; c++) {
        p.rr(0.34 + c * 0.11, 0.4 + r * 0.11, 0.08, 0.08,
            (r == 2 && c == 2) ? p.accent : p.chalk, r: 0.02);
      }
    }
    p.circle(0.84, 0.24, 0.03, p.brass);
  }

  void _log(_Pen p) {
    p.rr(0.18, 0.16, 0.5, 0.64, p.cardColor, r: 0.02);
    p.bar(0.18, 0.16, 0.06, 0.64, p.pine);
    for (var i = 0; i < 4; i++) {
      p.bar(0.3, 0.28 + i * 0.1, 0.28, 0.014, p.hair);
      p.circle(0.26, 0.287 + i * 0.1, 0.012, i == 0 ? p.accent : p.hair);
    }
    p.path((path) {
      path.moveTo(0.72, 0.28);
      path.lineTo(0.84, 0.4);
      path.lineTo(0.68, 0.72);
      path.lineTo(0.58, 0.76);
      path.close();
    }, p.brass);
    p.bar(0.7, 0.76, 0.1, 0.014, p.pineMid);
  }

  void _settings(_Pen p) {
    for (var i = 0; i < 3; i++) {
      final y = 0.28 + i * 0.2;
      p.bar(0.14, y, 0.72, 0.03, p.hair);
      p.circle(i == 0 ? 0.34 : (i == 1 ? 0.62 : 0.46), y + 0.015, 0.06,
          i == 1 ? p.accent : p.pine);
    }
    p.circle(0.84, 0.72, 0.025, p.brass);
  }

  void _welcome(_Pen p) {
    for (var i = 0; i < 3; i++) {
      p.cardFill(0.14 + i * 0.06, 0.5 - i * 0.12, 0.36, 0.3,
          i == 2 ? p.pine : p.cardColor, r: 0.02);
      p.bar(0.2 + i * 0.06, 0.6 - i * 0.12, 0.22, 0.016,
          i == 2 ? p.mint : p.hair);
    }
    p.circle(0.72, 0.34, 0.07, p.accent);
    p.bar(0.66, 0.66, 0.24, 0.03, p.pineMid);
  }

  @override
  bool shouldRepaint(covariant _ScenePainter old) => old.scene != scene;
}

/// A small drawing toolkit so every scene is built from the same shapes.
class _Pen {
  _Pen(this.c, Size size)
      : s = math.min(size.width, size.height),
        w = size.width,
        h = size.height;

  final Canvas c;
  final double s;
  final double w;
  final double h;

  Color get chalk => AppConfig.chalk;
  Color get cardColor => AppConfig.card;
  Color get brassSoft => AppConfig.brassSoft;
  Color get pine => AppConfig.seed;
  Color get pineMid => AppConfig.pineMid;
  Color get mint => AppConfig.mint;
  Color get accent => AppConfig.accent;
  Color get brass => AppConfig.brass;
  Color get hair => AppConfig.hair;
  Color get mutedSoft => AppConfig.hair;
  Color get persimmonWash => AppConfig.persimmonSoft;

  double ox = 0;
  double oy = 0;

  Offset _o(double x, double y) => Offset(ox + x * s, oy + y * s);

  Paint _fill(Color color) => Paint()
    ..color = color
    ..isAntiAlias = true
    ..style = PaintingStyle.fill;

  Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..isAntiAlias = true
    ..style = PaintingStyle.stroke
    ..strokeWidth = width * s
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  /// The one background every scene shares: a wide pine wash, an off-center
  /// light disc, and a soft horizontal rule that reads as a table edge.
  void wash() {
    ox = (w - s) / 2;
    oy = (h - s) / 2;
    const bg = Color(0xFFE9F0EA);
    c.drawRect(Rect.fromLTWH(0, 0, w, h), _fill(bg));
    c.drawCircle(_o(0.5, 0.5), s * 0.52, _fill(const Color(0xFFDDEBE1)));
    c.drawCircle(_o(0.86, 0.16), s * 0.16, _fill(const Color(0xFFD2E5D9)));
  }

  void rr(double x, double y, double wid, double hei, Color color,
      {double r = 0.02, double tilt = 0}) {
    c.save();
    c.translate(ox + x * s, oy + y * s);
    if (tilt != 0) c.rotate(tilt);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, wid * s, hei * s),
        Radius.circular(r * s),
      ),
      _fill(color),
    );
    c.restore();
  }

  void cardFill(double x, double y, double wid, double hei, Color color,
      {double r = 0.02, double tilt = 0}) {
    c.save();
    c.translate(ox + x * s, oy + y * s);
    if (tilt != 0) c.rotate(tilt);
    final rect = Rect.fromLTWH(0, 0, wid * s, hei * s);
    c.drawRRect(
      RRect.fromRectAndRadius(rect.translate(0, 0.012 * s), Radius.circular(r * s)),
      _fill(const Color(0x14000000)),
    );
    c.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(r * s)), _fill(color));
    c.restore();
  }

  void bar(double x, double y, double wid, double hei, Color color) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ox + x * s, oy + y * s, wid * s, hei * s),
        Radius.circular(math.min(hei, wid) * s * 0.5),
      ),
      _fill(color),
    );
  }

  void circle(double x, double y, double r, Color color) {
    c.drawCircle(_o(x, y), r * s, _fill(color));
  }

  void coin(double x, double y, double r, Color color) {
    circle(x, y, r, color);
    circle(x, y, r * 0.6, AppConfig.chalk);
  }

  void path(void Function(Path) build, Color? fill,
      {Color? stroke, double width = 0.02}) {
    final p = Path();
    build(p);
    final m = Matrix4.identity()
      ..translateByDouble(ox, oy, 0, 1)
      ..scaleByDouble(s, s, 1, 1);
    final scaled = p.transform(m.storage);
    if (fill != null) c.drawPath(scaled, _fill(fill));
    if (stroke != null) c.drawPath(scaled, _stroke(stroke, width));
  }

  void arc(double cx, double cy, double r, Color color, double width,
      double start, double sweep) {
    c.drawArc(
      Rect.fromCircle(center: _o(cx, cy), radius: r * s),
      start,
      sweep,
      false,
      _stroke(color, width),
    );
  }

  void line(double x1, double y1, double x2, double y2, Color color,
      double width) {
    c.drawLine(_o(x1, y1), _o(x2, y2), _stroke(color, width));
  }

  void arrow(double x1, double y1, double x2, double y2, Color color,
      double width) {
    line(x1, y1, x2, y2, color, width);
    final angle = math.atan2(y2 - y1, x2 - x1);
    final head = 0.05;
    line(x2, y2, x2 - head * math.cos(angle - 0.6),
        y2 - head * math.sin(angle - 0.6), color, width);
    line(x2, y2, x2 - head * math.cos(angle + 0.6),
        y2 - head * math.sin(angle + 0.6), color, width);
  }
}
