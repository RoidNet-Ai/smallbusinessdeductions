import '../core/strings.dart';

/// Four plain steps for claiming one family of write-offs, in the order they
/// happen in a real year: find it, price it, keep it, file it.
class FamilySteps {
  const FamilySteps(this.en, this.ar);

  final List<String> en;
  final List<String> ar;

  List<String> steps(bool isAr) => isAr ? ar : en;
}

const Map<String, FamilySteps> familySteps = {
  'vehicle': FamilySteps(
    [
      'Write down the odometer on 1 January.',
      'Log each business trip: date, place, reason, miles.',
      'Add up the business miles at the end of the year.',
      'Multiply by the rate for the months you drove.',
    ],
    [
      'اكتب قراءة العداد في 1 يناير.',
      'سجل كل رحلة عمل: التاريخ والمكان والسبب والأميال.',
      'اجمع الأميال التجارية نهاية السنة.',
      'اضربها في سعر الأشهر التي قدت فيها.',
    ],
  ),
  'home': FamilySteps(
    [
      'Measure the room you use only for work.',
      'Measure the whole home.',
      'Divide the small number by the big one.',
      'Apply that share to rent, power and insurance.',
    ],
    [
      'قس مساحة الغرفة التي تستخدمها للعمل فقط.',
      'قس مساحة المنزل كله.',
      'اقسم الرقم الصغير على الكبير.',
      'طبق الناتج على الإيجار والكهرباء والتأمين.',
    ],
  ),
  'equipment': FamilySteps(
    [
      'Keep the invoice with the date you started using it.',
      'Decide the business percentage if it is shared.',
      'Expense it this year if it is under 2,500 an item.',
      'Depreciate it instead if it is above, or elect section 179.',
    ],
    [
      'احفظ الفاتورة مع تاريخ بدء الاستخدام.',
      'حدد نسبة العمل إن كان الجهاز مشتركاً.',
      'حمّله هذه السنة إن كان أقل من 2500 للصنف.',
      'استهلكه إن تجاوز ذلك، أو انتخب المادة 179.',
    ],
  ),
  'software': FamilySteps(
    [
      'Export the year of charges from the vendor.',
      'Mark anything paid for a client and rebilled.',
      'Deduct monthly plans as used.',
      'Spread a multi-year prepayment over its term.',
    ],
    [
      'صدّر رسوم السنة من المزود.',
      'حدد ما دفعته لعميل وأعدت فوترته.',
      'اخصم الخطط الشهرية مع استخدامها.',
      'وزع الدفعة المسبقة لعدة سنوات على مدتها.',
    ],
  ),
  'marketing': FamilySteps(
    [
      'Keep every ad invoice, including the ones that failed.',
      'Note which campaign each one belongs to.',
      'Deduct the spend in the year it ran.',
      'Spread a website rebuild over three years.',
    ],
    [
      'احفظ كل فاتورة إعلان، بما فيها التي لم تنجح.',
      'دوّن الحملة التي تخص كل فاتورة.',
      'اخصم الإنفاق في سنة تشغيله.',
      'وزع إعادة بناء الموقع على ثلاث سنوات.',
    ],
  ),
  'professional': FamilySteps(
    [
      'Collect the invoices from your accountant and lawyer.',
      'Separate personal advice from business advice.',
      'Keep the engagement letter that says what it was for.',
      'Deduct the business part in the year you paid.',
    ],
    [
      'اجمع فواتير المحاسب والمحامي.',
      'افصل الاستشارة الشخصية عن التجارية.',
      'احفظ خطاب التكليف الذي يوضح الغرض.',
      'اخصم الجزء التجاري في سنة الدفع.',
    ],
  ),
  'travel': FamilySteps(
    [
      'Keep the booking confirmation and the boarding pass.',
      'Note who you met and why on each day away.',
      'Take the personal days out before you add it up.',
      'Claim meals on the trip at 50%.',
    ],
    [
      'احفظ تأكيد الحجز وبطاقة الصعود.',
      'دوّن من قابلت ولماذا في كل يوم.',
      'استبعد الأيام الشخصية قبل الجمع.',
      'طالب بوجبات الرحلة بنسبة 50%.',
    ],
  ),
  'meals': FamilySteps(
    [
      'Write on the receipt who was at the table.',
      'Write the business reason in five words.',
      'Keep the itemized bill, not only the card slip.',
      'Claim 50% of the total including tax and tip.',
    ],
    [
      'اكتب على الإيصال من كان على الطاولة.',
      'اكتب سبب العمل في خمس كلمات.',
      'احفظ الفاتورة المفصلة لا شريحة البطاقة فقط.',
      'طالب بـ50% من الإجمالي مع الضريبة والبخشيش.',
    ],
  ),
  'education': FamilySteps(
    [
      'Check the course keeps you in your current trade.',
      'Keep the enrolment receipt and the syllabus.',
      'Deduct the fee, the books and the exam.',
      'Do not claim a qualification for a new trade.',
    ],
    [
      'تأكد أن الدورة تُبقيك في مهنتك الحالية.',
      'احفظ إيصال التسجيل والمنهج.',
      'اخصم الرسم والكتب والامتحان.',
      'لا تطالب بمؤهل لمهنة جديدة.',
    ],
  ),
  'insurance': FamilySteps(
    [
      'List every policy with the business name on it.',
      'Split any policy that covers home as well.',
      'Keep the declarations page, not only the receipt.',
      'Deduct premiums as they are paid.',
    ],
    [
      'اكتب كل وثيقة يظهر عليها اسم النشاط.',
      'قسّم أي وثيقة تغطي المنزل أيضاً.',
      'احفظ صفحة الإقرارات لا الإيصال فقط.',
      'اخصم الأقساط عند دفعها.',
    ],
  ),
  'retirement': FamilySteps(
    [
      'Decide the plan by the end of the year.',
      'Work out net profit before you choose a percentage.',
      'Open the account and fund it by the filing deadline.',
      'Keep the statement that shows the contribution.',
    ],
    [
      'حدد الخطة قبل نهاية السنة.',
      'احسب صافي الربح قبل اختيار النسبة.',
      'افتح الحساب وموله قبل موعد التقديم.',
      'احفظ الكشف الذي يظهر المساهمة.',
    ],
  ),
  'financial': FamilySteps(
    [
      'Print the year of bank statements.',
      'List each fee and each interest charge.',
      'Mark any loan that was partly personal.',
      'Keep the loan agreement with the rate on it.',
    ],
    [
      'اطبع كشوف السنة البنكية.',
      'اكتب كل رسم وكل فائدة.',
      'حدد أي قرض كان جزء منه شخصياً.',
      'احفظ عقد القرض بالسعر المذكور.',
    ],
  ),
  'startup': FamilySteps(
    [
      'Collect the bills from before you opened.',
      'Separate them from the ones after trading began.',
      'Claim up to 5,000 in the first year.',
      'Spread the rest over 180 months.',
    ],
    [
      'اجمع فواتير ما قبل الافتتاح.',
      'افصلها عن فواتير ما بعد بدء العمل.',
      'طالب بما يصل إلى 5000 في السنة الأولى.',
      'وزّع الباقي على 180 شهراً.',
    ],
  ),
  'contractors': FamilySteps(
    [
      'Get a W-9 before the first payment.',
      'Keep the invoice and the proof of payment.',
      'Add up what each person was paid in the year.',
      'File a 1099-NEC for anyone over 600.',
    ],
    [
      'احصل على W-9 قبل أول دفعة.',
      'احفظ الفاتورة وإثبات الدفع.',
      'اجمع ما دُفع لكل شخص في السنة.',
      'قدّم 1099-NEC لكل من تجاوز 600.',
    ],
  ),
  'premises': FamilySteps(
    [
      'Keep the lease and the monthly rent receipts.',
      'Photograph the space at the start of the year.',
      'Log repairs separately from improvements.',
      'Deduct utilities in the business name.',
    ],
    [
      'احفظ عقد الإيجار وإيصالات الدفعات الشهرية.',
      'صوّر المكان في بداية السنة.',
      'سجل الإصلاحات منفصلة عن التحسينات.',
      'اخصم المرافق المسجلة باسم النشاط.',
    ],
  ),
  'payroll': FamilySteps(
    [
      'Register as an employer before the first payday.',
      'Run payroll and pay the employer taxes each period.',
      'Keep the filings and the pay stubs.',
      'Add the employer share to your costs.',
    ],
    [
      'سجّل كصاحب عمل قبل أول يوم دفع.',
      'أدر الرواتب وادفع ضرائب صاحب العمل كل فترة.',
      'احفظ الإقرارات وقسائم الرواتب.',
      'أضف حصة صاحب العمل إلى تكاليفك.',
    ],
  ),
  'gifts': FamilySteps(
    [
      'List who received a gift and the date.',
      'Keep it at 25 dollars a person a year.',
      'Put your name on anything under 4 dollars.',
      'Treat a bigger gift as advertising or drop it.',
    ],
    [
      'اكتب من استلم هدية والتاريخ.',
      'التزم بـ25 دولاراً للشخص في السنة.',
      'ضع اسمك على كل ما هو أقل من 4 دولارات.',
      'عامل الهدية الأكبر كإعلان أو استبعدها.',
    ],
  ),
  'depreciation': FamilySteps(
    [
      'List every asset bought this year: what it is, the date, and what it cost. A camera, a van and a laptop belong on one sheet.',
      'Decide each one: expensed now, or spread over years. Small items under your own de minimis limit can go in full this year.',
      'In a big year, Section 179 stops at the profit the business made; bonus depreciation does not need profit. Check the purchase date, because the 100 percent rule covers property acquired after 19 January 2025.',
      'Keep the schedule showing cost, what you claimed each year, and what is left. When you sell or scrap the asset, that schedule is the only proof of the remaining value.',
    ],
    [
      'اكتب كل أصل اشتريته هذه السنة: ما هو، وتاريخه، وتكلفته. الكاميرا والشاحنة والحاسوب في ورقة واحدة.',
      'قرر لكل أصل: تحميله الآن أو توزيعه على سنوات. والبنود الصغيرة تحت حدك البسيط تُحمّل كاملة هذه السنة.',
      'في سنة كبيرة تتوقف المادة 179 عند ربح النشاط، أما الاستهلاك الإضافي فلا يحتاج ربحاً. وتحقق من تاريخ الشراء، فقاعدة 100 بالمئة تغطي ما اشتُري بعد 19 يناير 2025.',
      'احفظ الجدول الذي يبيّن التكلفة وما طالبت به كل سنة والمتبقي. وعند بيع الأصل أو إتلافه يكون هذا الجدول الدليل الوحيد على القيمة المتبقية.',
    ],
  ),
  'inventory': FamilySteps(
    [
      'Count the shelf on the last day of the year, after the last shipment leaves. Write the real quantity, not what the system says.',
      'Add up every purchase of stock and materials for the year, from the supplier invoices rather than the bank statement.',
      'Opening stock plus purchases minus closing stock is the cost of what sold. The stock still on the shelf waits for next year.',
      'Keep the count sheet, signed and dated, with the supplier invoices behind it. A count with no date is a guess with a number on it.',
    ],
    [
      'اجرد الرف في آخر يوم من السنة، بعد خروج آخر شحنة. واكتب الكمية الحقيقية لا ما يقوله النظام.',
      'اجمع كل مشتريات المخزون والمواد في السنة من فواتير الموردين لا من كشف البنك.',
      'مخزون البداية زائد المشتريات ناقص مخزون النهاية هو تكلفة ما بيع. والباقي على الرف ينتظر السنة التالية.',
      'احفظ ورقة الجرد موقعة ومؤرخة، وفواتير الموردين خلفها. وجرد بلا تاريخ تخمين كُتب عليه رقم.',
    ],
  ),
  'taxes': FamilySteps(
    [
      'List every business tax you pay, and the day each one is due. State income, property, sales and payroll are separate lines.',
      'Keep the notice and the payment confirmation together. The notice says what the charge is; the confirmation says you paid it.',
      'Deduct the business ones on the business return, in the year they relate to. A state tax paid in January can belong to December.',
      'Never deduct federal income tax, or a penalty from your own return. A penalty on a business tax is deductible; the same charge on a personal one is not.',
    ],
    [
      'اكتب كل ضريبة نشاط تدفعها واليوم الذي تُستحق فيه. فضريبة الولاية والعقار والمبيعات والرواتب بنود منفصلة.',
      'احفظ الإشعار وتأكيد الدفع معاً. الإشعار يقول ما هي التكلفة، والتأكيد يقول إنك دفعت.',
      'اخصم الضرائب التجارية في إقرار النشاط في السنة التي تخصها. فضريبة ولاية تُدفع في يناير قد تخص ديسمبر.',
      'لا تخصم ضريبة الدخل الفيدرالية ولا غرامة من إقرارك الشخصي. غرامة ضريبة النشاط تُخصم، ومثلها على الضريبة الشخصية لا يُخصم.',
    ],
  ),
  'records': FamilySteps(
    [
      'Pick one place for every receipt, paper or digital, and use only that place. A shoebox and a folder is two places.',
      'Scan or photograph it the same week you spend it. A receipt photographed in April for a January purchase is a memory.',
      'Name the file with the date, the vendor and the amount, so a search finds it later. The name is what makes the folder usable next year.',
      'Keep everything at least three years after you file, and longer for some claims: four years for employment tax records, six if income was understated by a quarter or more.',
    ],
    [
      'اختر مكاناً واحداً لكل إيصال، ورقي أو رقمي، ولا تستخدم سواه. الصندوق والمجلد مكانان لا مكان.',
      'امسحه أو صوّره في الأسبوع الذي تنفق فيه. وإيصال يُصوَّر في أبريل عن شراء يناير ذكرى لا مستند.',
      'سمّ الملف بالتاريخ والمورد والمبلغ ليجده البحث لاحقاً. والاسم هو ما يجعل المجلد صالحاً السنة القادمة.',
      'احفظ كل شيء ثلاث سنوات على الأقل بعد التقديم، وأطول في بعض الحالات: أربع سنوات لسجلات ضرائب التوظيف، وست إذا نقص الدخل المعلن بمقدار الربع أو أكثر.',
    ],
  ),
  'shipping': FamilySteps(
    [
      'Keep the carrier statement for each month, with the tracking numbers on it. The statement is the proof; the box in the hall is not.',
      'Match each shipment to its order, so every charge can be tied to a sale. The unmatched charges are the ones a reviewer asks about.',
      'Add the packaging you actually used this year, not the stock still in the cupboard. Boxes bought in December for January orders wait.',
      'Take a refunded label out of the month it was charged, not the month of the return. Freight in belongs to the goods; freight out is a cost of selling.',
    ],
    [
      'احفظ كشف الناقل لكل شهر، وأرقام التتبع عليه. الكشف هو الدليل، لا الصندوق في الممر.',
      'طابق كل شحنة مع طلبها ليرتبط كل رسم ببيع. والرسوم غير المطابقة هي التي يسأل عنها المدقق.',
      'أضف التغليف المستخدم فعلاً هذه السنة، لا المخزون الباقي في الخزانة. والصناديق المشتراة في ديسمبر لطلبات يناير تنتظر.',
      'احسب ملصقاً مرتجعاً في الشهر الذي دُفع فيه لا في شهر الإرجاع. فالشحن الوارد يخص البضاعة، والشحن الصادر تكلفة بيع.',
    ],
  ),
  'digital': FamilySteps(
    [
      'Export the payout statement from each platform at the end of the year. The statement separates gross sales from the fees taken.',
      'Keep gross sales as income and the fees as one cost line. Reporting the net and then deducting the fee again counts the same money twice.',
      'Deduct the platform cut, the payment fees and the ad spend on separate lines. One line for all three hides which one is growing.',
      'Keep the license receipt for every font, photo, track and template you reuse. A license that covers only personal use is not a business cost.',
    ],
    [
      'صدّر كشف الدفعات من كل منصة في نهاية السنة. الكشف يفصل إجمالي المبيعات عن الرسوم المخصومة.',
      'اجعل إجمالي المبيعات دخلاً والرسوم بند تكلفة واحداً. وإثبات الصافي ثم خصم الرسم مرة أخرى يحسب المال نفسه مرتين.',
      'اخصم حصة المنصة ورسوم الدفع ومصاريف الإعلان في بنود منفصلة. وبند واحد للثلاثة يخفي أيها يتضخم.',
      'احفظ إيصال الترخيص لكل خط وصورة ومقطع وقالب تعيد استخدامه. وترخيص يغطي الاستخدام الشخصي وحده ليس تكلفة نشاط.',
    ],
  ),
};

List<String> familyStepsOf(String groupId) {
  final steps = familySteps[groupId];
  if (steps == null) return const [];
  return steps.steps(s.isAr);
}
