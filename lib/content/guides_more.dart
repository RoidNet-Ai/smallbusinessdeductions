import '../models.dart';
import 'return_examples.dart';

/// The longer reads that turn a list of write-offs into a year of work: a full
/// return worked line by line, the two taxes nobody explains, the records that
/// answer a letter, and the order to do things between January and April.
final List<Guide> moreGuides = [
  photographyReturn.guide,
  Guide(
    'g-se-qbi',
    'Self-employment tax and the QBI deduction',
    'ضريبة العمل الحر وخصم QBI',
    'Schedule SE is separate from income tax. A possible QBI deduction is not a rebate.',
    'ضريبة Schedule SE منفصلة عن ضريبة الدخل. وخصم QBI المحتمل ليس استردادًا.',
    """1. Work out net business profit on Schedule C. It is income for the return, not the amount of tax to pay. Other work or businesses can affect the personal return.

2. Check Schedule SE. The ordinary 15.3% rate combines Social Security and Medicare. Social Security has a wage base shared with any covered wages, so 15.3% is not correct in every case. Additional Medicare tax may apply in some cases. In the photographer example, 58,303 × 92.35% × 15.3% gives about 8,238 under the example assumptions.

3. Keep separate adjustments separate. Part of the self-employment tax may be deductible on Schedule 1. An eligible self-employed retirement deduction or health insurance deduction is a separate calculation; it is not another entry on Schedule C.

4. If eligible, calculate QBI using Form 8995 or 8995-A for the correct year. The deduction can be limited by taxable income and other rules. Do not apply 20% directly to receipts or assume that the result is owed to you. Report any resulting deduction on the personal return, not Schedule C. Get help if you have more than one business or are unsure which form applies.""",
    """1. احسب صافي ربح النشاط في Schedule C. يُنقل الربح إلى الإقرار ولا يمثّل الضريبة المستحقة. الأعمال الأخرى والأجور قد تؤثر في الإقرار الشخصي.

2. راجع Schedule SE. النسبة العادية 15.3% تجمع الضمان الاجتماعي وMedicare. لسقف الضمان الاجتماعي علاقة بالأجور المشمولة أيضًا، لذا لا تنطبق 15.3% في كل حالة. وقد تسري ضريبة Medicare الإضافية في بعض الحالات. في مثال المصوّرة، ‏58,303 × 92.35% × 15.3% يعطي نحو 8,238 وفق افتراضات المثال.

3. افصل تعديلات الدخل عن مصروفات النشاط. قد يُخصم جزء من ضريبة العمل الحر في Schedule 1. وخصم مساهمة التقاعد المؤهلة أو التأمين الصحي للعامل لحسابه الخاص حساب منفصل، وليس مصروفًا آخر في Schedule C.

4. إذا تأهّلت، احسب QBI على Form 8995 أو 8995-A للسنة الصحيحة. قد يحدّ الدخل الخاضع للضريبة وقواعد أخرى من الخصم. لا تضرب الإيراد في 20%، ولا تفترض أن الناتج سيُردّ إليك. يظهر الخصم الناتج في الإقرار الشخصي لا Schedule C. اطلب المساعدة إذا كان لديك أكثر من نشاط أو لم تعرف أي نموذج ينطبق.""",
  ),
  Guide(
    'g-records-letter',
    'Records that answer a letter',
    'سجلات تجيب عن خطاب',
    'A receipt proves you spent it; a note proves why.',
    'الإيصال يثبت أنك دفعت، والملاحظة تثبت لماذا.',
    '''The tax office does not ask whether you had a receipt. It asks what the spending was for, and the receipt alone rarely answers that.

Four things make a record usable. The date, so it lands in the right year. The amount, so the arithmetic holds. The vendor, so the payment can be traced. And the business reason, in your own words, written when you still remember it.

A receipt for 84 at a restaurant with no name on it is a personal meal until you write who was there and what you discussed. A fuel receipt is nothing at all if you are claiming the standard mileage rate, because the rate already covers fuel. The record and the method have to agree.

Keep the original of anything that is not obvious: invoices over a few hundred dollars, contracts, loan agreements, the depreciation schedule, the mileage log. Photograph the rest the week you spend it and keep the photographs in one place, named by date and vendor, so April is a search rather than an excavation.

How long: the United States generally asks for three years after filing, six if income is understated by more than 25%, and indefinitely for a fraudulent return. Four years is a safe habit, seven is safer, and digital storage makes the difference between the two almost nothing.

The test of a good record is simple. Hand the folder to a stranger and ask them to defend the claim. If they can, you are done.''',
    '''مصلحة الضرائب لا تسأل هل لديك إيصال، بل تسأل فيم صُرف المال، والإيصال وحده نادراً ما يجيب.

أربعة أشياء تجعل السجل قابلاً للاستخدام: التاريخ ليقع في السنة الصحيحة، والمبلغ لتصح الحسابات، والمورد ليُتتبع الدفع، وسبب العمل بكلماتك، مكتوباً وأنت تذكر.

إيصال بـ84 في مطعم بلا اسم عليه يبقى وجبة شخصية حتى تكتب من كان حاضراً وماذا نوقش. وإيصال وقود لا قيمة له إن كنت تطالب بسعر المسافة المعتمد، لأن السعر يغطي الوقود أصلاً. السجل والطريقة يجب أن يتفقا.

احفظ الأصل لكل ما ليس بديهياً: الفواتير التي تزيد على بضع مئات من الدولارات، والعقود، وعقود القروض، وجدول الاستهلاك، وسجل المسافات. وصوّر الباقي في أسبوع إنفاقه، واحفظ الصور في مكان واحد مسمّاة بالتاريخ والمورد، ليكون أبريل بحثاً لا تنقيباً.

والمدة: الولايات المتحدة تطلب عادة ثلاث سنوات بعد التقديم، وستاً إن نقص الدخل بأكثر من 25%، وبلا حد في حالة التقديم الاحتيالي. وأربع سنوات عادة آمنة، وسبع أأمن، والتخزين الرقمي يجعل الفرق بينهما لا شيء.

واختبار السجل الجيد بسيط: أعط الملف لشخص غريب واطلب منه الدفاع عن المطالبة. إن استطاع، فقد انتهيت.''',
  ),
  Guide(
    'g-season',
    'January to April: the order to do things',
    'من يناير إلى أبريل: ترتيب العمل',
    'Four months, four jobs, and none of them is "find every receipt".',
    'أربعة أشهر وأربع مهام، ولا واحدة منها «ابحث عن كل إيصال».',
    '''Most small-business tax work fails in April for one reason: it was all left to April. The window runs four months and the work divides cleanly.

January. Close the year. Download the bank and card statements for the twelve months, export the platform payouts, and put the year in one folder. Note the odometer reading, and the stock count if you hold stock. Nothing is calculated yet; this is only gathering, and it takes an evening.

February. Photograph and log. Every receipt gets a date, an amount, a vendor and a reason, filed under its family. If a family has no entries at all, that is information too: either you did not spend there, or you spent there and lost the paper.

March. Work the families you have never claimed. Read the cap on each one before you claim it, because a claim above the cap is the one that gets adjusted and invites a second look at everything else. Check the two or three big decisions: how you claim the car, whether the room qualifies, and how much goes into a retirement plan before the deadline.

April. Add it up and set aside. Net profit, then self-employment tax, then the income tax, then the payment. If the number is a surprise, the fix belongs in next year's January, not in this year's April.

One habit makes the whole sequence cheap: the log on the day you spend. Everything above then becomes checking rather than remembering.''',
    '''معظم أعمال الضرائب للنشاط الصغير تفشل في أبريل لسبب واحد: تُركت كلها لأبريل. والنافذة أربعة أشهر، والعمل ينقسم بوضوح.

يناير: أغلق السنة. نزّل كشوف المصرف والبطاقات للاثني عشر شهراً، وصدّر دفعات المنصات، وضع السنة في ملف واحد. سجّل قراءة العداد، وجرد المخزون إن كان لديك مخزون. لا يُحسب شيء بعد؛ هذا جمع فقط، ويكفي له مساء.

فبراير: صوّر وسجّل. كل إيصال يأخذ تاريخاً ومبلغاً ومورداً وسبباً، ويُحفظ تحت فئته. وإن كانت فئة بلا قيود إطلاقاً فهذه معلومة أيضاً: إما أنك لم تصرف فيها، أو صرفت وضاع المستند.

مارس: اعمل على العائلات التي لم تطالب بها من قبل. اقرأ الحد لكل واحدة قبل المطالبة، لأن المطالبة فوق الحد هي التي تُعدّل وتستدعي نظرة ثانية إلى كل شيء آخر. وافحص القرارات الكبيرة الثلاثة: كيف تطالب بالسيارة، وهل الغرفة تستحق، وكم تضع في خطة التقاعد قبل الموعد.

أبريل: اجمع وجنّب. صافي الربح، ثم ضريبة العمل الحر، ثم ضريبة الدخل، ثم الدفع. وإن كان الرقم مفاجئاً، فالإصلاح مكانه يناير القادم لا أبريل الحالي.

وعادة واحدة تجعل السلسلة كلها رخيصة: السجل يوم الإنفاق. وكل ما فوق يصبح مراجعة لا تذكراً.''',
  ),
  productReturn.guide,
];
