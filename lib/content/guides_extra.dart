import '../models.dart';

/// The three reads that answer a decision rather than a definition: which
/// mileage method to choose and when the choice locks, the stock count, and
/// the first employee. Each figure here is one already in the app or on an IRS
/// page named in the text.
const List<Guide> extraGuides = [
  Guide(
    'g-mileage-lock',
    'The mileage rate locks you in: choose it once and mean it',
    'سعر المسافة يقيّدك: اختره مرة واحدة بوعي',
    'The first year you claim a car decides the next five, and the rule is not reversible.',
    'أول سنة تطالب فيها بسيارة تحدد السنوات الخمس التالية، والقاعدة لا رجعة فيها.',
    '''Two methods exist for a car used in the business, and they are not a preference you can change each spring. One pays a fixed rate per business mile. The other adds up what the car actually cost you: fuel, insurance, repairs, registration, and depreciation on the price.

The rate for 2026 is 72.5 cents a mile for January through June, and 76 cents from July through December, on the IRS standard mileage page. Parking and tolls are claimed on top of that, because they are not part of the rate. Fuel, oil, insurance, repairs, tyres and registration are inside it, so a receipt for any of them cannot be claimed again.

The trap is the year you start. If you use the standard rate in the first year you use the car for business, you may switch to actual costs in a later year, and then back again. If you start with actual costs, you can never use the standard rate for that car. Not next year, not ever.

The same lock closes from the other side. Claim depreciation on the car, including a Section 179 election or bonus depreciation, and the standard rate is gone for good. The rate already carries depreciation inside it, so the tax office will not pay for the same car twice.

A leased car has its own version of the rule. If you use the standard rate in the first year of the lease, you must use it for the whole lease, every year until the lease ends. If you use actual costs in the first year, you stay on actual costs for the lease. There is no switching mid-lease.

Five or more cars used at the same time takes the standard rate off the table for all of them. That rule is aimed at fleets, and it catches a small operator with a fleet of vans sooner than people expect.

So the decision is arithmetic, done once, before the first return. Count the business miles for the year. Multiply by the rate, month by month, since 2026 has two rates. That number is what the standard rate pays. Then add up what the car really cost to run and take the business share.

Take the larger number, and understand what you are giving up. The standard rate is simple and needs one log. Actual costs need every receipt, and they pay more in a year when the car is expensive and the miles are few: a heavy van, a year of repairs, insurance on a new vehicle.

One more thing that decides it for many people. The standard rate is capped by nothing you can control, so a car that is driven hard for the business pays well. Actual costs pay well when the car is costly to own. If the business is new and the car is old and cheap, the rate usually wins.

Keep the log from the first day either way. Date, destination, business reason, miles. Without it neither method survives a question, and the log is the only part of this that cannot be rebuilt later.''',
    '''طريقتان لسيارة تُستخدم في النشاط، وليستا تفضيلاً يتغير كل ربيع. الأولى تدفع سعراً ثابتاً لكل ميل تجاري. والثانية تجمع ما كلفتك السيارة فعلاً: الوقود والتأمين والإصلاحات والتسجيل والاستهلاك على السعر.

سعر 2026 هو 72.5 سنتاً للميل من يناير إلى يونيو، و76 سنتاً من يوليو إلى ديسمبر، حسب صفحة المسافات المعتمدة عند مصلحة الضرائب. وتُضاف المواقف والرسوم فوق ذلك لأنها ليست داخل السعر. أما الوقود والزيت والتأمين والإصلاحات والإطارات والتسجيل فداخل السعر، فلا تُخصم فاتورة أي منها مرة أخرى.

الفخ في سنة البداية. إذا استخدمت السعر المعتمد في أول سنة تستخدم فيها السيارة للنشاط، جاز لك الانتقال إلى التكاليف الفعلية في سنة لاحقة ثم العودة. وإذا بدأت بالتكاليف الفعلية، فلا يمكنك استخدام السعر المعتمد لتلك السيارة أبداً، لا السنة التالية ولا بعدها.

والقفل نفسه يُغلق من الجهة الأخرى. خصم استهلاك على السيارة، بما فيه اختيار المادة 179 أو الاستهلاك الإضافي، يُلغي السعر المعتمد نهائياً. فالسعر يحمل الاستهلاك داخله، ولا تدفع المصلحة مرتين عن سيارة واحدة.

السيارة المستأجرة لها نسختها من القاعدة. إذا استخدمت السعر المعتمد في أول سنة من الإيجار، لزمك استخدامه طوال الإيجار، كل سنة حتى نهايته. وإذا بدأت بالتكاليف الفعلية بقيت عليها حتى نهاية الإيجار. لا تبديل في المنتصف.

وخمس سيارات أو أكثر تُستخدم في الوقت نفسه تُخرج السعر المعتمد من الحساب لكلها. القاعدة موجهة إلى الأساطيل، لكنها تصيب مشغلاً صغيراً عنده خمس شاحنات أسرع مما يتوقع.

إذن القرار حساب، يُعمل مرة واحدة قبل أول إقرار. عُدّ أميال العمل في السنة. اضربها في السعر، شهراً بشهر، لأن 2026 فيه سعران. هذا ما يدفعه السعر المعتمد. ثم اجمع ما كلفتك السيارة فعلاً وخُذ حصة النشاط.

خُذ الرقم الأكبر، واعرف ما الذي تتنازل عنه. السعر المعتمد بسيط ويحتاج سجلاً واحداً. والتكاليف الفعلية تحتاج كل إيصال، وتدفع أكثر في سنة تكون فيها السيارة مكلفة والأميال قليلة: شاحنة ثقيلة، أو سنة إصلاحات، أو تأمين على سيارة جديدة.

وثمة ما يحسم الأمر لكثيرين. السعر المعتمد لا يقابله سقف تتحكم فيه، فالسيارة التي تُدار بكثافة للنشاط تدفع جيداً. والتكاليف الفعلية تدفع جيداً عندما تكون ملكية السيارة مكلفة. فإن كان النشاط جديداً والسيارة قديمة رخيصة، فالسعر غالباً يفوز.

احفظ السجل من اليوم الأول في الحالتين. التاريخ والوجهة وسبب العمل والأميال. بدونه لا تصمد أي طريقة أمام سؤال، وهو الجزء الوحيد هنا الذي لا يمكن إعادة بنائه لاحقاً.''',
  ),
];
