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
      'Keep the itemised bill, not only the card slip.',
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
      'List every asset bought this year with its cost.',
      'Decide: expense it, or spread it.',
      'Use 179 or bonus depreciation for a big year.',
      'Keep the schedule that shows what is left.',
    ],
    [
      'اكتب كل أصل اشتريته هذه السنة وتكلفته.',
      'قرر: تحميله أو توزيعه.',
      'استخدم 179 أو الاستهلاك الإضافي في سنة كبيرة.',
      'احفظ الجدول الذي يظهر المتبقي.',
    ],
  ),
  'inventory': FamilySteps(
    [
      'Count stock on the last day of the year.',
      'Add up purchases for the year.',
      'Opening plus purchases minus closing is the cost.',
      'Keep the count sheet and the supplier invoices.',
    ],
    [
      'اجرد المخزون في آخر يوم من السنة.',
      'اجمع مشتريات السنة.',
      'الأول زائد المشتريات ناقص الآخر هو التكلفة.',
      'احفظ ورقة الجرد وفواتير الموردين.',
    ],
  ),
  'taxes': FamilySteps(
    [
      'List each business tax you pay and when it is due.',
      'Keep the notice and the payment confirmation.',
      'Deduct the business ones on the business return.',
      'Never deduct a personal income tax as a business cost.',
    ],
    [
      'اكتب كل ضريبة نشاط تدفعها وموعدها.',
      'احفظ الإشعار وتأكيد الدفع.',
      'اخصم الضرائب التجارية في إقرار النشاط.',
      'لا تخصم ضريبة دخل شخصية كتكلفة تجارية.',
    ],
  ),
  'records': FamilySteps(
    [
      'Pick one place for every receipt.',
      'Scan it the same week you spend it.',
      'Name the file with the date and the vendor.',
      'Keep the lot for at least four years.',
    ],
    [
      'اختر مكاناً واحداً لكل إيصال.',
      'امسحه ضوئياً في الأسبوع نفسه.',
      'سمّ الملف بالتاريخ والمورد.',
      'احفظ الكل أربع سنوات على الأقل.',
    ],
  ),
  'shipping': FamilySteps(
    [
      'Keep the carrier statement for each month.',
      'Match each shipment to its order.',
      'Add the packaging you used, not the stock you hold.',
      'Take returned postage out of the year it was spent.',
    ],
    [
      'احفظ كشف الناقل لكل شهر.',
      'طابق كل شحنة مع طلبها.',
      'أضف التغليف المستخدم لا المخزون المحفوظ.',
      'احسب بريد المرتجعات في سنة إنفاقه.',
    ],
  ),
  'digital': FamilySteps(
    [
      'Export the payout statement from each platform.',
      'Separate gross sales from the fees taken.',
      'Deduct the fees, not the gross.',
      'Keep the licence receipts for anything you reuse.',
    ],
    [
      'صدّر كشف الدفعات من كل منصة.',
      'افصل إجمالي المبيعات عن الرسوم المخصومة.',
      'اخصم الرسوم لا الإجمالي.',
      'احفظ إيصالات التراخيص لكل ما تعيد استخدامه.',
    ],
  ),
};

List<String> familyStepsOf(String groupId) {
  final steps = familySteps[groupId];
  if (steps == null) return const [];
  return steps.steps(s.isAr);
}
