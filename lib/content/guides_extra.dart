import '../models.dart';

/// The three reads that answer a decision rather than a definition: which
/// mileage method to choose and when the choice locks, the stock count, and
/// the first employee. Each figure here is one already in the app or on an IRS
/// page named in the text.
const List<Guide> extraGuides = [
  Guide(
    'g-mileage-lock',
    'The mileage rate locks you in: choose it once and mean it',
    'سعر الميل يقيّدك: اختره مرة واحدة بوعي',
    'The first year you claim a car fixes every year you own it, and one of the two choices cannot be undone.',
    'أول سنة تطالب فيها بسيارة تحدد كل سنة تملكها فيها، وأحد الاختيارين لا رجعة فيه.',
    '''Two methods exist for a car used in the business, and they are not a preference you can change each spring. One pays a fixed rate per business mile. The other adds up what the car actually cost you: fuel, insurance, repairs, registration, and depreciation on the car.

The rate for 2026 is 72.5 cents a mile for January through June, and 76 cents from July through December. Notice 2026-10 set the year at 72.5 cents, and Announcement 2026-11 modified that notice and raised the business rate from 1 July, which is why one year carries two figures. Parking and tolls are claimed on top of that, because they are not part of the rate. Fuel, oil, insurance, repairs, tires and registration are inside it, so a receipt for any of them cannot be claimed again.

The decision is all in the first year. The rule in the tax office's own words: to use the standard rate for a car you own, you must choose it in the first year the car is available for use in your business, and then in later years you can choose the standard rate or actual expenses. That is IRS Topic 510, which restates Publication 463.

Use actual costs in that first year instead, and the standard rate is closed for that car: not next year, and not in any year you still own it.

The same lock closes from the other side. Claim depreciation on the car, including a Section 179 election or bonus depreciation, and the standard rate is gone for good. The rate already carries depreciation inside it, so the tax office will not pay for the same car twice.

A leased car has its own version of the rule. If you use the standard rate in the first year of the lease, you must use it for the whole lease, every year until the lease ends. If you use actual costs in the first year, you stay on actual costs for the lease. There is no switching mid-lease.

Five or more cars used at the same time takes the standard rate off the table for all of them. That rule is aimed at fleets, and it catches a small operator with a fleet of vans sooner than people expect.

So the decision is arithmetic, done once, before the first return. Count the business miles for the year. Multiply by the rate, month by month, since 2026 has two rates. That number is what the standard rate pays. Then add up what the car really cost to run and take the business share.

Take the larger number, and understand what you are giving up. The standard rate is simple and needs one log. Actual costs need every receipt, and they pay more in a year when the car is expensive and the miles are few: a heavy van, a year of repairs, insurance on a new vehicle.

One more thing that decides it for many people. The standard rate is capped by nothing you can control, so a car that is driven hard for the business pays well. Actual costs pay well when the car is costly to own. If the business is new and the car is old and cheap, the rate usually wins.

Keep the log from the first day either way. Date, destination, business reason, miles. Without it neither method survives a question, and the log is the only part of this that cannot be rebuilt later.''',
    '''طريقتان لسيارة تُستخدم في النشاط، وليستا تفضيلاً يتغير كل ربيع. الأولى تدفع سعراً ثابتاً لكل ميل تجاري. والثانية تجمع ما كلفتك السيارة فعلاً: الوقود والتأمين والإصلاحات والتسجيل والاستهلاك، ثم تقارن المجموع بما يعطيه سعر الميل.

سعر 2026 هو 72.5 سنتاً للميل من يناير إلى يونيو، و76 سنتاً من يوليو إلى ديسمبر، حدد الإشعار \u20682026-10\u2069 سعر السنة عند 72.5 سنتاً، ثم عدّل الإعلان \u20682026-11\u2069 ذلك الإشعار ورفع سعر النشاط من 1 يوليو، ولهذا تحمل السنة الواحدة رقمين. وتُضاف المواقف والرسوم فوق ذلك لأنها ليست داخل السعر. أما الوقود والزيت والتأمين والإصلاحات والإطارات والتسجيل فداخل السعر، فلا تُخصم فاتورة أي منها مرة أخرى.

القرار كله في سنة البداية. والقاعدة بنص المصلحة: لاستخدام السعر المعتمد لسيارة تملكها يجب أن تختاره في أول سنة تكون فيها السيارة متاحة للاستخدام في نشاطك، ثم تختار في السنوات التالية السعر المعتمد أو التكاليف الفعلية. هذا نص الموضوع 510 لدى المصلحة الذي يعيد صياغة المنشور 463.

وإذا اخترت التكاليف الفعلية في تلك السنة الأولى، أُغلق السعر المعتمد على تلك السيارة: لا السنة التالية، ولا أي سنة تملكها فيها.

والقفل نفسه يُغلق من الجهة الأخرى. خصم استهلاك على السيارة، بما فيه اختيار المادة 179 أو الاستهلاك الإضافي، يُلغي السعر المعتمد نهائياً. فالسعر يحمل الاستهلاك داخله، ولا تدفع المصلحة مرتين عن سيارة واحدة.

السيارة المستأجرة لها نسختها من القاعدة. إذا استخدمت السعر المعتمد في أول سنة من الإيجار، لزمك استخدامه طوال الإيجار، كل سنة حتى نهايته. وإذا بدأت بالتكاليف الفعلية بقيت عليها حتى نهاية الإيجار. لا تبديل في المنتصف.

وخمس سيارات أو أكثر تُستخدم في الوقت نفسه تُخرج السعر المعتمد من الحساب لكلها. القاعدة موجهة إلى الأساطيل، لكنها تصيب مشغلاً صغيراً عنده خمس شاحنات أسرع مما يتوقع.

إذن القرار حساب، يُعمل مرة واحدة قبل أول إقرار. عُدّ أميال العمل في السنة. اضربها في السعر، شهراً بشهر، لأن 2026 فيه سعران. هذا ما يدفعه السعر المعتمد. ثم اجمع ما كلفتك السيارة فعلاً وخُذ حصة النشاط.

خُذ الرقم الأكبر، واعرف ما الذي تتنازل عنه. السعر المعتمد بسيط ويحتاج سجلاً واحداً. والتكاليف الفعلية تحتاج كل إيصال، وتدفع أكثر في سنة تكون فيها السيارة مكلفة والأميال قليلة: شاحنة ثقيلة، أو سنة إصلاحات، أو تأمين على سيارة جديدة.

وثمة ما يحسم الأمر لكثيرين. السعر المعتمد لا يقابله سقف تتحكم فيه، فالسيارة التي تُدار بكثافة للنشاط تدفع جيداً. والتكاليف الفعلية تدفع جيداً عندما تكون ملكية السيارة مكلفة. فإن كان النشاط جديداً والسيارة قديمة رخيصة، فالسعر غالباً يفوز.

احفظ السجل من اليوم الأول في الحالتين. التاريخ والوجهة وسبب العمل والأميال. بدونه لا تصمد أي طريقة أمام سؤال، وهو الجزء الوحيد هنا الذي لا يمكن إعادة بنائه لاحقاً.''',
  ),
  Guide(
    'g-stock-count',
    'The year-end count: one hour, once a year',
    'جرد آخر السنة: ساعة واحدة كل سنة',
    'The shelf is where a small business loses money it already spent.',
    'الرف هو المكان الذي يخسر فيه النشاط الصغير مالاً أنفقه بالفعل.',
    '''Money spent on stock is not a deduction when it is spent. It is a deduction when the goods sell. That single sentence is why the count matters: without it, every purchase looks like a cost, and the year looks worse than it was.

Pick the day. The count is taken at the close of the business year, and the same date every year keeps the numbers comparable. Count after the last shipment leaves and before anything new arrives. A count taken while boxes are moving is a guess with a number written on it.

Count what is on the shelf, not what the system says. The system is a record; the shelf is the fact. Print the list the system holds, walk the shelf, and write the real quantity next to each line. Anything on the list you cannot find is a loss to record, not a line to keep.

Value it at what you paid. Cost per unit times the units on the shelf. Not the price you sell at, and not the price it would cost to replace today. The tax office wants your cost, because that is the money that left your account.

Include everything the business holds and intends to sell: finished goods, part-built goods with their materials, and raw materials with the packaging that goes with them. Leave out anything you would take home.

Then the arithmetic. Purchases for the year, plus what you started the year holding, minus what is on the shelf now, equals the cost of what sold. That is the number that goes on the return. The stock still on the shelf waits for next year.

Sign and date the sheet, and photograph it. A count that survives a question has a date, a person and a photo. If a figure is later challenged, that sheet is the whole answer.

Two short cuts exist and neither removes the count. A very small business may be allowed to treat stock as supplies and deduct it when bought, and a business under the receipts threshold may use a simpler method than full inventory accounting. Both are worth checking with your accountant, and both still need to know what is on the shelf.

Do it in one hour. Print, walk, count, value, sign. Once a year, at the same date, and the year's profit stops being a guess.''',
    '''المال المصروف على المخزون ليس خصماً عند صرفه، بل خصم عند بيع البضاعة. هذه الجملة وحدها هي سبب أهمية الجرد: فبدونه تبدو كل عملية شراء تكلفة، ويبدو العام أسوأ مما هو.

حدد اليوم. يُؤخذ الجرد عند إقفال سنة النشاط، والتاريخ نفسه كل سنة يجعل الأرقام قابلة للمقارنة. اجرد بعد خروج آخر شحنة وقبل وصول أي شيء جديد. جرد يُعمل والصناديق تتحرك تخمين كُتب عليه رقم.

اجرد ما على الرف لا ما يقوله النظام. النظام سجل، والرف هو الواقع. اطبع القائمة التي يحفظها النظام، وامشِ على الرف، واكتب الكمية الحقيقية أمام كل سطر. وكل بند في القائمة لا تجده خسارة تُسجل، لا سطر يُبقى.

قيّمه بما دفعت. تكلفة الوحدة مضروبة في عدد الوحدات على الرف. لا بسعر بيعك، ولا بسعر شرائه اليوم. المصلحة تريد تكلفتك، لأنها المال الذي خرج من حسابك.

أدخل كل ما يحفظه النشاط وينوي بيعه: بضاعة تامة، وبضاعة نصف مصنعة بموادها، ومواد خام مع تغليفها. واستبعد كل ما تأخذه إلى بيتك.

ثم الحساب. مشتريات السنة، زائد ما بدأت السنة به، ناقص ما على الرف الآن، يساوي تكلفة ما بيع. هذا الرقم يدخل الإقرار. والبضاعة الباقية على الرف تنتظر السنة التالية.

وقّع الورقة وأرّخها وصوّرها. الجرد الذي يصمد أمام سؤال فيه تاريخ وشخص وصورة. وإن طُعن في رقم لاحقاً، ف تلك الورقة هي الجواب كله.

وثمة اختصاران ولا أحدهما يُلغي الجرد. قد يُسمح لنشاط صغير جداً بمعاملة المخزون كلوازم وخصمه عند الشراء، وقد يستخدم نشاط تحت حد الإيرادات طريقة أبسط من محاسبة المخزون الكاملة. الاثنان يستحقان سؤال محاسبك، وكلاهما يحتاج معرفة ما على الرف.

اعمله في ساعة. اطبع، وامشِ، واجرد، وقيّم، ووقّع. مرة في السنة، في التاريخ نفسه، فيتوقف ربح السنة عن أن يكون تخميناً.''',
  ),
  Guide(
    'g-first-employee',
    'Your first employee: the forms, the dates, the money',
    'أول موظف عندك: النماذج والمواعيد والمال',
    'Hiring is a set of dates. Miss one and the cost is a penalty, not a correction.',
    'التوظيف مجموعة مواعيد. فوات واحد منها يعني غرامة، لا تصحيحاً.',
    '''The day you hire someone, four things start at once: a tax identity for the business, withholding on the wage, a share of payroll taxes you pay yourself, and insurance. None of them waits for the first payday.

Get the employer identification number first if the business does not have one. It is the Form SS-4, it is free, and every payroll form after this carries it. Then register with the state for income tax withholding and for unemployment insurance, because those are separate registrations from the federal one.

The employee fills in a W-4 on or before the first day, and that form decides how much federal income tax you withhold. The I-9 proves they may work in the United States, and it has to be completed within three business days of the first day of work. Keep both in the file, not in a drawer at home.

On every payday you hold back three things from the wage: federal income tax per the W-4, Social Security at 6.2 percent, and Medicare at 1.45 percent. You then pay the same 6.2 and 1.45 again as the employer's share. That second half is the part new employers forget: the wage is not the cost of the employee.

Every quarter you report what you withheld and what you owe on Form 941, due the last day of the month after the quarter ends. The deposits themselves are due sooner, on a schedule the tax office sets for you, and a late deposit is a penalty calculated on the amount, not a warning.

Once a year, Form 940 covers federal unemployment. The tax is 6.0 percent of the first 7,000 dollars paid to each employee, and a credit of up to 5.4 percent for state unemployment tax you paid brings it to 0.6 percent, which is 42 dollars per employee for the year. Small, and still a form.

By 31 January, or the next business day when that falls on a weekend, each employee gets a W-2, and the same figures go to the Social Security Administration with a W-3. A copy of every W-2 goes in the folder that answers a letter.

Anyone you pay as a contractor rather than an employee is a different track: no withholding, and a 1099-NEC once they pass 600 dollars in the year, with a W-9 collected before the first payment. Getting that wrong, calling an employee a contractor, is the expensive mistake: the employment taxes come back with penalties attached.

Add workers compensation cover before the first day of work. In most states it is required from the first employee, and it is the one item on this list that cannot be fixed after an injury.

Then put the dates on one page and keep it where you will see it: the quarterly 941, the annual 940, the January W-2, and the deposit schedule the tax office gave you. Four dates, and the first employee costs what you planned.''',
    '''يوم توظف شخصاً تبدأ أربعة أشياء معاً: هوية ضريبية للنشاط، وحجز من الأجر، وحصة من ضرائب الرواتب تدفعها أنت، وتأمين. ولا شيء منها ينتظر أول راتب.

احصل على رقم تعريف صاحب العمل أولاً إن لم يكن للنشاط رقم. هو النموذج SS-4، ومجاني، وكل نموذج رواتب بعده يحمله. ثم سجّل لدى الولاية لحجز ضريبة الدخل ولتأمين البطالة، فهذان تسجيلان منفصلان عن التسجيل الفيدرالي.

يملأ الموظف نموذج W-4 في يوم العمل الأول أو قبله، وهو الذي يحدد مقدار ضريبة الدخل الفيدرالية التي تحجزها. ونموذج I-9 يثبت حقه في العمل في الولايات المتحدة، ويجب إتمامه خلال ثلاثة أيام عمل من أول يوم. احفظ الاثنين في الملف، لا في درج في البيت.

في كل راتب تحجز ثلاثة أشياء من الأجر: ضريبة الدخل الفيدرالية حسب W-4، والتأمين الاجتماعي 6.2 بالمئة، والرعاية الطبية 1.45 بالمئة. ثم تدفع النسبتين نفسهما مرة أخرى كحصة صاحب العمل. وهذا النصف الثاني هو ما ينساه الموظف الجديد: الأجر ليس تكلفة الموظف.

كل ربع سنة تبلغ عما حجزته وما عليك في النموذج 941، ويُستحق في آخر يوم من الشهر التالي لانتهاء الربع. أما الإيداعات نفسها فتُستحق أبكر، وفق جدول تحدده لك المصلحة، والإيداع المتأخر غرامة تُحسب على المبلغ لا تنبيه.

ومرة في السنة يغطي النموذج 940 تأمين البطالة الفيدرالي. الضريبة 6.0 بالمئة من أول 7,000 دولار تُدفع لكل موظف، ويخفضها رصيد يصل إلى 5.4 بالمئة عن ضريبة البطالة الولائية التي دفعتها إلى 0.6 بالمئة، أي 42 دولاراً لكل موظف في السنة. مبلغ صغير، ونموذج على كل حال.

وقبل 31 يناير، أو أول يوم عمل بعده إن وقع في عطلة نهاية الأسبوع، يأخذ كل موظف نموذجه W-2، وتذهب الأرقام نفسها إلى إدارة الضمان الاجتماعي مع النموذج W-3. ونسخة من كل W-2 تدخل الملف الذي يجيب عن أي خطاب.

ومن تدفع له كمتعاقد لا كموظف مسار آخر: لا حجز، ونموذج 1099 إذا تجاوز 600 دولار في السنة، مع جمع W-9 قبل أول دفعة. والخطأ هنا، أي أن تسمي الموظف متعاقداً، هو الخطأ المكلف: تعود ضرائب التوظيف ومعها غرامات.

وأضف تأمين إصابات العمل قبل أول يوم عمل. في معظم الولايات هو مطلوب من أول موظف، وهو البند الوحيد في هذه القائمة الذي لا يمكن إصلاحه بعد وقوع الإصابة.

ثم اكتب المواعيد في صفحة واحدة واحفظها حيث تراها: 941 كل ربع، و940 كل سنة، وW-2 في يناير، وجدول الإيداع الذي أعطتك إياه المصلحة. أربعة مواعيد، ويكون أول موظف بتكلفة ما خططت له.''',
  ),
];
