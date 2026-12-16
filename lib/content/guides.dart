import '../models.dart';

/// Five short reads. Each one is the answer to a question the deduction list
/// raises the moment someone reads it.
const List<Guide> guides = [
  Guide(
    'g-how-it-works',
    'How a deduction actually works',
    'كيف يعمل الخصم فعلاً',
    'A deduction lowers the profit you are taxed on, not the tax itself.',
    'الخصم يخفض الربح الذي تُفرض عليه الضريبة، لا الضريبة نفسها.',
    '''A deduction is a business cost you subtract from income before tax is worked out. If you earn 40,000 and deduct 10,000 of real business costs, you are taxed on 30,000. At a 25% rate that saves 2,500, not 10,000: the saving is the tax on the money, not the money.

Two tests decide almost everything. The cost must be ordinary and necessary for your business, and it must be a business cost rather than a personal one. A laptop used only for work passes both. A laptop used half for gaming passes only half.

The third test is proof. A deduction with no record is a claim you cannot defend, and the burden sits with you, not with the tax office. Keep the receipt, note what it was for, and keep it for the period your country requires, usually between four and seven years.

If you are unsure about a large item, the cheap move is to ask an accountant before you claim it. The expensive move is to find out during an audit.''',
    '''الخصم تكلفة تشغيل تطرحها من الإيراد قبل حساب الضريبة. إذا ربحت 40,000 وخصمت 10,000 تكاليف حقيقية، تُفرض الضريبة على 30,000. وبنسبة 25% توفر 2500 لا 10,000: التوفير هو الضريبة على المبلغ لا المبلغ نفسه.

هناك اختباران يحسمان معظم الحالات: أن تكون التكلفة عادية وضرورية لنشاطك، وأن تكون تكلفة نشاط لا تكلفة شخصية. حاسوب للعمل فقط يجتاز الاختبارين، وحاسوب نصفه للترفيه يُخصم نصفه فقط.

والاختبار الثالث هو الإثبات. الخصم بلا سجل مطالبة لا تستطيع الدفاع عنها، والعبء عليك لا على مصلحة الضرائب. احفظ الإيصال، واكتب الغرض منه، واحفظه للمدة التي يطلبها بلدك، وعادة بين أربع وسبع سنوات.

وإذا شككت في بند كبير، فالخطوة الرخيصة أن تسأل محاسباً قبل المطالبة، والخطوة المكلفة أن تعرف الجواب في التدقيق.''',
  ),
  Guide(
    'g-mileage',
    'Mileage: what the rate covers, and what it does not',
    'المسافات: ما يغطيه السعر وما لا يغطيه',
    'Two methods, and you cannot use both for the same mile.',
    'طريقتان، ولا يمكنك استخدامهما معاً لنفس الميل.',
    '''The standard rate is the simple path: multiply business miles by the published figure for the year and claim that. It covers fuel, wear, insurance and repairs in one number, so you do not need every receipt. Parking and tolls are claimed on top.

Actual costs are the other path: add up fuel, insurance, repairs, tires and the business share of the loan interest, then claim the business percentage. This usually wins when the car is expensive to run or mostly used for work.

The rate changes. In the United States the business rate was 65.5 cents a mile in 2023, 67 in 2024, 70 in 2025, 72.5 for the first half of 2026 and 76 from July 2026. The mid-year rise is the IRS's own decision, not a choice you make: the business rate went up on 1 July 2026, so a single year carries two rates and you use the one in force for the month you drove. Other countries publish their own figure, and some use a per-kilometre rate instead.

Whichever you use, the log is what makes it real: date, destination, purpose, distance. Written when you drive, not reconstructed at the end of the year. An app on the phone is enough, as long as it records the purpose and not only the route.''',
    '''السعر المعتمد هو الطريق الأسهل: اضرب الأميال التجارية في الرقم المنشور لتلك السنة وطالب به. ويغطي الوقود والتآكل والتأمين والإصلاحات في رقم واحد، فلا تحتاج كل إيصال. أما المواقف والرسوم فتُطالب بها إضافة.

التكاليف الفعلية هي الطريق الآخر: اجمع الوقود والتأمين والإصلاحات والإطارات وحصة النشاط من فوائد القرض، ثم طالب بنسبة الاستخدام التجاري. وهذا يفوز عادةً حين تكون السيارة مكلفة التشغيل أو معظم استخدامها للعمل.

والسعر يتغير. في الولايات المتحدة كان 65.5 سنتاً للميل في 2023، و67 في 2024، و70 في 2025، و72.5 للنصف الأول من 2026، و76 من يوليو 2026. والرفع في منتصف السنة قرار مصلحة الضرائب لا خيار لك: ارتفع السعر في 1 يوليو 2026، فتحمل السنة الواحدة سعرين، وتستخدم السعر الساري في الشهر الذي قدت فيه. ولكل بلد رقمه، وبعضها يستخدم سعراً للكيلومتر.

وأياً كانت الطريقة، السجل هو ما يجعلها حقيقية: التاريخ والجهة والغرض والمسافة، يُكتب وقت القيادة لا في نهاية السنة. وتطبيق على الهاتف يكفي، بشرط أن يسجل الغرض لا المسار فقط.''',
  ),
  Guide(
    'g-home-office',
    'Home office: simplified or actual',
    'المكتب المنزلي: المبسط أم الفعلي',
    'The room has to be used regularly and only for work.',
    'يجب أن تُستخدم الغرفة بانتظام وللعمل فقط.',
    '''Both methods require the same thing first: a space used regularly and exclusively for business. A desk in the corner of the bedroom usually fails the exclusive test. A converted spare room passes it.

The simplified method is a flat rate. In the United States it is 5 dollars per square foot, capped at 300 square feet, so the most you can claim is 1,500 a year. It needs almost no recordkeeping beyond the area and the exclusivity.

The actual method adds up the business share of rent or mortgage interest, utilities, insurance and repairs, using the office area divided by the home area. It can be worth much more in an expensive city, and it comes with more paperwork and, in some countries, a clawback when you sell the home.

Pick one method and stay with it for the year. Switching back and forth to get the best of both is the kind of thing that turns a small deduction into a long conversation.''',
    '''كلتا الطريقتين تشترطان الشيء نفسه أولاً: مساحة تُستخدم بانتظام وحصرياً للعمل. مكتب في زاوية غرفة النوم يفشل في اختبار الحصرية عادة، وغرفة ضيوف محوّلة تنجح.

الطريقة المبسطة مبلغ ثابت: في الولايات المتحدة 5 دولارات للقدم المربع بحد أقصى 300 قدم، أي 1500 دولار سنوياً في أقصى حال. ولا تحتاج سجلات تُذكر سوى المساحة والحصرية.

أما الطريقة الفعلية فتجمع حصة النشاط من الإيجار أو فوائد الرهن والمرافق والتأمين والإصلاحات، بنسبة مساحة المكتب إلى مساحة المنزل. وقد تساوي أكثر بكثير في مدينة غالية، لكنها تحتاج أوراقاً أكثر، وفي بعض الدول تُسترد عند بيع المنزل.

اختر طريقة واحدة والتزم بها للسنة كلها. والتنقل بينهما لتحصيل الأفضل من كل واحدة هو ما يحوّل خصماً صغيراً إلى نقاش طويل.''',
  ),
  Guide(
    'g-quarterly',
    'Quarterly taxes without the panic',
    'الضرائب الربع سنوية بلا ذعر',
    'Work out the share of each payment that was never yours.',
    'احسب حصة كل دفعة لم تكن لك أصلاً.',
    '''When you are self-employed nobody withholds tax for you, so you pay it in installments during the year. The figure is an estimate: profit so far, annualised, with tax on top.

Start with net profit for the quarter, meaning what came in minus real business costs. Self-employment tax comes first in most systems: in the United States it is 15.3% on 92.35% of net profit, which is Social Security at 12.4% and Medicare at 2.9%. Then income tax applies at your own marginal rate on the same profit.

A practical habit: every time a client pays, move a fixed share, often 25% to 30%, into a separate account. When the installment is due the money is already there, and the calculation only tells you whether the share was right.

Keep the estimate honest. Underpaying by a lot can bring a penalty; overpaying just means a refund. If profit swings hard, recalculate each quarter rather than holding to a January guess.''',
    '''حين تعمل مستقلاً لا أحد يحجز الضريبة لك، فتدفعها أقساطاً خلال السنة. والرقم تقديري: الربح حتى الآن، مُسنَّماً على السنة، مع الضريبة فوقه.

ابدأ بصافي ربح الربع، أي ما دخل ناقص تكاليف التشغيل الحقيقية. وتأتي ضريبة العمل الحر أولاً في معظم الأنظمة: في الولايات المتحدة 15.3% على 92.35% من صافي الربح، وهي الضمان الاجتماعي 12.4% والرعاية الصحية 2.9%. ثم تُطبق ضريبة الدخل بنسبتك الحدية على الربح نفسه.

وعادة عملية: كلما دفع عميل، انقل حصة ثابتة، غالباً 25% إلى 30%، إلى حساب منفصل. وعند موعد القسط يكون المال موجوداً، والحساب يخبرك فقط إن كانت الحصة صحيحة.

وأبقِ التقدير صادقاً. النقص الكبير قد يجلب غرامة، والزيادة تعني استرداداً. وإذا تقلب الربح بشدة، أعد الحساب كل ربع بدل التمسك بتقدير كانون الثاني.''',
  ),
  Guide(
    'g-records',
    'What to keep, and for how long',
    'ماذا تحفظ، ولكم مدة',
    'The receipt is the deduction. Without it you have a story.',
    'الإيصال هو الخصم. وبدونه لديك حكاية فقط.',
    '''Keep four things for every expense: the receipt, the date, the amount and the business reason. The reason is the part people skip, and it is the part a reviewer asks about first.

Digital is fine. A photo of a paper receipt, a forwarded email invoice and a card statement all count, as long as they show what was bought and when. Photograph paper receipts the same day: thermal paper fades to nothing in a year.

Keep records for the period your country sets, usually four to seven years from the filing date. Keep payroll, asset purchases and anything involving property longer.

Separate the accounts. A dedicated business account and card make the year-end work minutes instead of days, and they make the business share of a mixed cost obvious.

The log in this app is deliberately simple: date, family, amount, note. Export it as CSV at the end of the year and send it to whoever files for you.''',
    '''احفظ أربعة أشياء لكل مصروف: الإيصال والتاريخ والمبلغ وسبب العمل. والسبب هو ما يتخطاه الناس، وهو أول ما يسأل عنه المراجع.

الرقمي مقبول. صورة لإيصال ورقي أو فاتورة بريد محوّلة أو كشف بطاقة كلها تُحتسب، بشرط أن تُظهر ما اشتُري ومتى. وصوّر الإيصالات الورقية في اليوم نفسه: الورق الحراري يتلاشى خلال سنة.

احفظ السجلات للمدة التي يحددها بلدك، وعادة من أربع إلى سبع سنوات من تاريخ التقديم. واحفظ كشوف الرواتب وشراء الأصول وكل ما يتعلق بالعقار لمدة أطول.

وافصل الحسابات. حساب وبطاقة مخصصان للنشاط يجعلان عمل نهاية السنة دقائق لا أيام، ويجعلان حصة النشاط من تكلفة مختلطة واضحة.

والسجل في هذا التطبيق بسيط عن قصد: التاريخ والفئة والمبلغ والملاحظة. صدّره CSV نهاية السنة وأرسله لمن يقدّم إقرارك.''',
  ),
  Guide(
    'g-audit-folder',
    'The folder that answers a letter',
    'الملف الذي يجيب عن أي خطاب',
    'If the tax office asks about a year, the answer is a folder, not a memory.',
    'إذا سألت مصلحة الضرائب عن سنة، فالجواب ملف لا ذاكرة.',
    '''Build it as you go, not after the letter arrives. One folder per tax year, and inside it five things: the filed return, the income records (invoices, platform statements, bank deposits), the expense receipts sorted by family, the mileage or vehicle log, and the contracts with anyone you paid.

Keep each item for as long as your country requires. In the United States that is generally three years after the return is filed, six if income was understated by more than 25 percent, seven for a bad debt or worthless security claim, and at least four years for employment tax records. Records for property run until the period expires for the year you dispose of it, because you need them to work out the gain.

Two habits make the folder cheap. Photograph every receipt the day you get it, into a folder named by year, and reconcile the year once: every expense in the app should match a line on a statement. A file that matches its bank statements is the whole defense.

If a letter does arrive, answer it in writing, on time, and only about what it asks. Do not send the whole folder because you are nervous; send what was requested and keep a copy of what you sent.''',
    '''ابنِه أثناء العمل لا بعد وصول الخطاب. ملف لكل سنة ضريبية، وفيه خمسة أشياء: الإقرار المقدَّم، وسجلات الإيراد (الفواتير وكشوف المنصات والإيداعات البنكية)، وإيصالات المصروفات مرتبة بالعائلات، وسجل المسافات أو السيارة، والعقود مع كل من دفعت له.

احفظ كل بند للمدة التي يطلبها بلدك. في الولايات المتحدة هي عادةً ثلاث سنوات بعد تقديم الإقرار، وست إذا قلّ الإيراد المعلن بأكثر من 25 بالمئة، وسبع لمطالبة دين معدوم أو ورقة مالية بلا قيمة، وأربع على الأقل لسجلات ضريبة التوظيف. أما سجلات الممتلكات فتبقى حتى تنتهي المدة الخاصة بسنة التصرف، لأنك تحتاجها لحساب الربح.

وعادتان تجعلان الملف رخيصاً: صوّر كل إيصال يوم تحصل عليه في مجلد باسم السنة، وطابق السنة مرة واحدة: كل مصروف في التطبيق يجب أن يقابله بند في كشف. والملف الذي يطابق كشوفه البنكية هو الدفاع كله.

وإن وصل خطاب فعلاً، أجب عنه كتابةً وفي الموعد، وعن المسؤول عنه فقط. لا ترسل الملف كله خوفاً؛ أرسل المطلوب واحفظ نسخة مما أرسلت.''',
  ),
  Guide(
    'g-first-year',
    'The first year, month by month',
    'السنة الأولى شهراً بشهر',
    'The order to do things in, so the first year does not end in a shoebox.',
    'الترتيب الذي تفعل به الأشياء، حتى لا تنتهي سنتك الأولى بصندوق إيصالات.',
    '''Month one: open a separate account for the business, and pay every business cost from it. Buy nothing for the business on a personal card after this point.

Month two: choose how you will record expenses, and start the day you start. A spreadsheet with date, vendor, amount, family and what it was for is enough; the app you are holding is the same thing.

Every month: file the receipts, match the statement, and set aside the tax you will owe. If you are in the United States and expect to owe 1,000 dollars or more for the year, the year is paid in four estimated payments rather than one, and being late on them carries a penalty even if you are due a refund. Check the current Form 1040-ES for this year's dates.

Every quarter: read the totals, not the individual lines. If one family is far bigger than you expected, that is either a deduction you have forgotten to claim or a cost you should stop paying.

Month twelve: before you file, do three things. Check that every deduction over the country's threshold has its receipt, check that the mileage log matches the trips you actually made, and check the total against the money that moved in the bank account. Then file, and start next year's folder the same day.''',
    '''الشهر الأول: افتح حساباً منفصلاً للنشاط، وادفع منه كل تكلفة عمل. ولا تشترِ شيئاً للنشاط ببطاقة شخصية بعد هذه النقطة.

الشهر الثاني: اختر طريقة تسجيل المصروفات وابدأ من يوم البدء. جدول فيه التاريخ والمورّد والمبلغ والفئة والغرض يكفي، والتطبيق الذي بيدك هو الشيء نفسه.

كل شهر: رتّب الإيصالات، وطابق الكشف، واعزل الضريبة التي ستُستحق. وإن كنت في الولايات المتحدة وتتوقع استحقاق 1000 دولار أو أكثر للسنة، فالسنة تُدفع بأربع دفعات مقدّرة لا دفعة واحدة، والتأخر فيها يوجب غرامة ولو كان لك استرداد. راجع نموذج 1040-ES الحالي لمواعيد هذه السنة.

كل ربع: اقرأ الإجماليات لا البنود. وإن كانت فئة أكبر بكثير مما توقعت، فهذا إما خصم نسيت المطالبة به أو تكلفة يجب أن تتوقف عن دفعها.

الشهر الثاني عشر: قبل التقديم افعل ثلاثة أشياء. تحقق أن كل خصم يتجاوز حد بلدك له إيصال، وتأكد أن سجل المسافات يطابق الرحلات التي قمت بها فعلاً، وقارن الإجمالي بالمال الذي تحرك في الحساب. ثم قدّم، وابدأ ملف السنة الجديدة في اليوم نفسه.''',
  ),
];
