import '../models.dart';
import '../widgets/art.dart';

class ReturnStep {
  const ReturnStep(this.scene, this.titleEn, this.titleAr, this.en, this.ar);
  final Scene scene;
  final String titleEn, titleAr, en, ar;
  String title(bool ar) => ar ? titleAr : titleEn;
  String body(bool arabic) => arabic ? ar : en;
}

class ReturnExample {
  const ReturnExample(this.id, this.titleEn, this.titleAr, this.leadEn,
      this.leadAr, this.steps);
  final String id, titleEn, titleAr, leadEn, leadAr;
  final List<ReturnStep> steps;

  Guide get guide => Guide(
    id, titleEn, titleAr, leadEn, leadAr,
    steps.map((step) => '${step.titleEn}: ${step.en}').join('\n\n'),
    steps.map((step) => '${step.titleAr}: ${step.ar}').join('\n\n'),
  );
}

/// Fictional 2026 US sole proprietor. Dollar figures are whole dollars.
const photographyReturn = ReturnExample(
  'g-full-return',
  'Schedule C: a service business', 'Schedule C: نشاط خدمي',
  'A photographer goes from sales and receipts to the personal return.',
  'مصوّرة مستقلة تنتقل من المبيعات والإيصالات إلى الإقرار الشخصي.',
  [
    ReturnStep(Scene.book, '1. Gather the year’s records', '1. اجمع سجلات السنة',
      'This fictional US sole proprietor uses the cash method in 2026. Gather the payments received, refunds, processor statements, invoices, receipts and the mileage log. Unpaid invoices are not receipts in this cash-method example. Do not add a Form 1099 amount again if the payment is already in your sales records.',
      'في هذا المثال، تعمل المصوّرة في الولايات المتحدة بصفة مالكة فردية وتستخدم الأساس النقدي في 2026. اجمع المدفوعات المستلمة والمبالغ المستردّة وكشوف معالج الدفع والفواتير والإيصالات وسجل الأميال. لا تدخل الفواتير غير المدفوعة في الإيراد المقبوض في هذا المثال. ولا تضف مبلغًا من Form 1099 إذا سبق تسجيل الدفعة ضمن المبيعات.'),
    ReturnStep(Scene.log, '2. Reconcile receipts and refunds', '2. طابق الإيرادات والمبالغ المستردّة',
      'Schedule C, Part I: show 96,000 of gross receipts and 1,200 in customer refunds or allowances. Net receipts are 94,800. There is no inventory cost in this example. Match gross sales to processor reports before fees; a net deposit is not the gross sale.',
      'في الجزء الأول من Schedule C: سجّل 96,000 إيرادًا إجماليًا و1,200 مبالغ أعيدت للعملاء أو تخفيضات. صافي الإيراد 94,800. لا توجد تكلفة مخزون في المثال. طابق المبيعات الإجمالية مع تقارير معالج الدفع قبل الرسوم؛ فصافي الإيداع ليس المبيعات الإجمالية.'),
    ReturnStep(Scene.vehicle, '3. Enter the everyday expenses', '3. أدخل المصروفات المعتادة',
      'Advertising: 2,400. Vehicle: 6,237, from 4,200 business miles × 0.725 plus 4,200 × 0.76 for the two 2026 periods. Fees: 2,880. Contract labor: 6,500. Insurance: 1,450. Professional fees: 1,100. Office costs: 780. Studio rent: 1,800. Repairs: 320. Supplies: 2,100. Business licenses and taxes: 460. Travel: 1,900. Qualifying client meals: 620, half of 1,240. Other expenses: 2,400. Do not count the vehicle’s fuel and repairs again when using the mileage rate.',
      'الإعلان 2,400. السيارة 6,237: احسب 4,200 ميل عمل × 0.725، ثم 4,200 × 0.76 لفترتي 2026. الرسوم 2,880. عمل المتعاقدين 6,500. التأمين 1,450. الأتعاب المهنية 1,100. المكتب 780. إيجار الاستوديو 1,800. الإصلاحات 320. المستلزمات 2,100. ضرائب النشاط والتراخيص 460. السفر 1,900. وجبات عملاء مؤهلة 620، أي نصف 1,240. مصروفات أخرى 2,400. لا تخصم وقود السيارة وإصلاحاتها مرة أخرى عند استخدام سعر الميل.'),
    ReturnStep(Scene.equipment, '4. Review equipment and home office', '4. راجع المعدات والمكتب المنزلي',
      'The camera kit cost 4,800. Assume it was placed in service in 2026, used only for business and qualifies for a full 4,800 bonus depreciation deduction reported with Form 4562. Separately, 150 eligible square feet × 5 gives a 750 simplified home-office deduction in this example. Keep proof of purchase, use and the eligible office area. Not every purchase or room qualifies.',
      'بلغت تكلفة معدات التصوير 4,800. نفترض أنها وُضعت في الخدمة في 2026، واستُخدمت للنشاط فقط، وتأهّلت لخصم استهلاك إضافي كامل قدره 4,800 يُبلّغ عنه مع Form 4562. وللمكتب المنزلي المؤهل: 150 قدمًا مربعة × 5 = 750 بالطريقة المبسطة في المثال. احفظ إثبات الشراء والاستخدام ومساحة المكتب المؤهلة. لا يتأهل كل شراء أو كل غرفة.'),
    ReturnStep(Scene.calculator, '5. Calculate Schedule C net profit', '5. احسب صافي الربح في Schedule C',
      'The expenses above, including equipment and home office, total 36,497. Subtract from 94,800: net profit is 58,303 on Schedule C line 31. Net profit is not the tax bill. For the 6,500 paid directly to an eligible US contractor, check the 2026 Form 1099-NEC rules separately; the general threshold for qualifying payments is 2,000, not 600.',
      'إجمالي المصروفات أعلاه، بما فيها المعدات والمكتب المنزلي، 36,497. اطرحها من 94,800: صافي الربح 58,303 في السطر 31 من Schedule C. صافي الربح ليس الضريبة المستحقة. وللـ6,500 المدفوعة مباشرة لمتعاقد أمريكي مؤهل، راجع قواعد Form 1099-NEC لعام 2026 منفصلةً؛ الحد العام للدفعات المؤهلة 2,000 لا 600.'),
    ReturnStep(Scene.taxes, '6. Carry the profit to Form 1040', '6. انقل الربح إلى Form 1040',
      'Schedule C profit flows through Schedule 1. Assuming no wage income using the Social Security wage base, the regular Schedule SE calculation is about 8,238: 58,303 × 92.35% × 15.3%. The tax flows through Schedule 2; about 4,119 is a separate adjustment through Schedule 1, not a Schedule C expense. Check QBI separately using the correct-year form: eligibility and taxable income can limit it. Combine other income, deductions, credits and payments on Form 1040 before figuring the final balance. Nothing in this example determines your tax due.',
      'ينتقل ربح Schedule C عبر Schedule 1. إذا لم توجد أجور تُحتسب ضمن سقف الضمان الاجتماعي، يكون حساب Schedule SE العادي نحو 8,238: ‏58,303 × 92.35% × 15.3%. تنتقل الضريبة عبر Schedule 2، ويكون نحو 4,119 تعديلًا منفصلًا عبر Schedule 1، وليس مصروفًا في Schedule C. افحص خصم QBI منفصلًا بنموذج السنة الصحيحة؛ شروط الأهلية والدخل الخاضع للضريبة قد يحدّان منه. اجمع بقية الدخل والخصومات والائتمانات والمدفوعات في Form 1040 قبل حساب الرصيد النهائي. لا يحدّد هذا المثال ضريبتك.'),
  ],
);

/// Fictional 2026 US business using opening/closing inventory. Whole dollars
/// are entered consistently in the illustration, rounding mileage to 2,304.
const productReturn = ReturnExample(
  'g-product-return',
  'Schedule C: a product business', 'Schedule C: نشاط يبيع منتجات',
  'A candle maker traces sales, inventory, marketplace fees and net profit.',
  'صانعة شموع تتتبّع المبيعات والمخزون ورسوم المنصّة وصافي الربح.',
  [
    ReturnStep(Scene.premises, '1. Start at gross sales', '1. ابدأ بإجمالي المبيعات',
      'In this fictional 2026 example, a sole proprietor sells candles online and at markets. Gross receipts are 118,000. Actual customer refunds and allowances are 4,000. Net receipts are 114,000. A damaged parcel does not reduce sales unless you refunded or credited the customer.',
      'في مثال 2026، تبيع مالكة فردية الشموع عبر الإنترنت وفي الأسواق. الإيراد الإجمالي 118,000. المبالغ التي ردّتها للعملاء والتخفيضات الفعلية 4,000، فيكون صافي الإيراد 114,000. تلف الطرد لا يخفض المبيعات ما لم تُعد المال للعميل أو تمنحه رصيدًا.'),
    ReturnStep(Scene.inventory, '2. Separate inventory from expenses', '2. افصل المخزون عن المصروفات',
      'Under the inventory method used in this example, opening inventory is 6,200, eligible purchases and production inputs are 41,000, and closing inventory is 9,400. Cost of goods sold is 37,800 (6,200 + 41,000 − 9,400). Do not deduct the same inputs again as supplies. Gross profit is 76,200, before operating expenses.',
      'بطريقة المخزون المستخدمة هنا، مخزون أول السنة 6,200، والمشتريات ومدخلات الإنتاج المؤهلة 41,000، ومخزون آخر السنة 9,400. تكلفة البضاعة المباعة 37,800 (6,200 + 41,000 − 9,400). لا تخصم المدخلات نفسها مرة أخرى كمستلزمات. إجمالي الربح قبل مصروفات التشغيل 76,200.'),
    ReturnStep(Scene.marketing, '3. Group the operating costs', '3. صنّف مصروفات التشغيل',
      'Advertising: 3,600. Business vehicle mileage: 2,304 (1,500 × 0.725 and 1,600 × 0.76, rounded to whole dollars). Marketplace fees: 6,840. Contract labor: 8,400. Two pieces of equipment: 3,200 total, assuming eligible use of the de minimis safe harbor election, reported as other expenses, not depreciation. Insurance: 2,100. Office costs: 900. Rent: 14,400. Repairs: 1,150. Non-inventory supplies: 3,300. Taxes and licenses: 780. Qualifying meals: 800. Utilities: 2,900. Other costs: 17,180, including outgoing shipping, labels, packaging not already in inventory, subscriptions and samples.',
      'الإعلان 3,600. أميال السيارة للعمل 2,304 (‏1,500 × 0.725 و1,600 × 0.76، بعد التقريب إلى الدولار). رسوم المنصّة 6,840. عمل المتعاقدين 8,400. قطعتا معدات بإجمالي 3,200، مع افتراض الأهلية لاختيار قاعدة المشتريات الصغيرة؛ تُسجّلان ضمن المصروفات الأخرى لا الاستهلاك. التأمين 2,100. المكتب 900. الإيجار 14,400. الإصلاحات 1,150. مستلزمات خارج المخزون 3,300. الضرائب والتراخيص 780. وجبات مؤهلة 800. المرافق 2,900. وتكاليف أخرى 17,180، منها الشحن للخارج والملصقات والتغليف غير المسجّل ضمن المخزون والاشتراكات والعينات.'),
    ReturnStep(Scene.calculator, '4. Check net profit', '4. تحقّق من صافي الربح',
      'Operating expenses total 67,854. Against 76,200 of gross profit, that leaves 8,346 on Schedule C line 31. Keep the inventory count and the platform’s gross-to-net report. If each of the two contractors was an eligible US payee paid 4,200 directly, check the 2026 Form 1099-NEC requirement separately from the deduction.',
      'إجمالي مصروفات التشغيل 67,854، ويُطرح من إجمالي الربح 76,200 فيتبقى 8,346 في السطر 31 من Schedule C. احفظ الجرد وتقرير المنصّة الذي يطابق المبيعات الإجمالية بصافي الإيداعات. وإذا كان كل من المتعاقدَين أمريكيًا مؤهلًا وتلقّى 4,200 مباشرة، فراجع متطلبات Form 1099-NEC لعام 2026 منفصلةً عن الخصم.'),
    ReturnStep(Scene.taxes, '5. Finish the return separately', '5. أكمل بقية الإقرار منفصلةً',
      'Use Schedule 1 for the business profit. With no wages using the Social Security wage base, regular self-employment tax is about 1,179: 8,346 × 92.35% × 15.3%. Account for the deductible half and the Schedule 2 tax separately. For Form 1040, check other income, deductions, any QBI deduction, credits and what you already paid. Sales and net profit alone do not tell you your income tax.',
      'استخدم Schedule 1 لربح النشاط. إذا لم توجد أجور تُحتسب ضمن سقف الضمان الاجتماعي، فضريبة العمل الحر العادية نحو 1,179: ‏8,346 × 92.35% × 15.3%. احسب النصف القابل للخصم وضريبة Schedule 2 كلًّا على حدة. وفي Form 1040 افحص الدخل الآخر والخصومات وأي خصم QBI والائتمانات وما دفعته أصلًا. لا تحدد المبيعات وصافي الربح وحدهما ضريبة الدخل.'),
  ],
);

ReturnExample? returnExampleFor(String id) => switch (id) {
  'g-full-return' => photographyReturn,
  'g-product-return' => productReturn,
  _ => null,
};
