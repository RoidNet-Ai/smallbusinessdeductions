import '../models.dart';

/// The longer reads that turn a list of write-offs into a year of work: a full
/// return worked line by line, the two taxes nobody explains, the records that
/// answer a letter, and the order to do things between January and April.
const List<Guide> moreGuides = [
  Guide(
    'g-full-return',
    'One year, line by line: a whole Schedule C',
    'سنة كاملة، بنداً ببند: إقرار نشاط فردي',
    'A freelance photographer, 94,800 of receipts, and every line it lands on.',
    'مصورة مستقلة، إيراد 94,800، وكل بند يقف عليه.',
    '''This is the shape of a real small-business return in the United States. The business is a sole proprietor, a photographer working alone with a second shooter on weddings. The year is 2026, and every figure below is one you can trace to a page in a folder.

Start with gross receipts. Invoices for the year came to 96,000. One client was refunded 1,200 for a cancelled shoot, so the line reads 94,800. That is the number the tax office starts from, and it is the number your own bank account should agree with by the end of the year.

Advertising, 2,400: the listing fees on two wedding directories and 900 of search ads in the quiet months.

Car and truck, 6,237: 8,400 business miles, split at the two 2026 rates. The 4,200 miles driven from January to June are counted at 0.725, which is 3,045, and the 4,200 from July to December at 0.76, which is 3,192. No fuel receipts, no insurance, no repairs: the rate already covers them.

Commissions and fees, 2,880: a booking platform that takes 3% of everything it brings in.

Contract labor, 6,500: the second shooter, paid per wedding. She was paid over 600, so she gets a 1099-NEC in January and her W-9 is already in the folder.

Depreciation, 4,800: a new camera body and two lenses bought in March for 12,000, expensed in full under the 100% bonus depreciation that applies to property acquired after 19 January 2025. Nothing left to spread.

Insurance, 1,450: gear cover and professional indemnity.

Legal and professional, 1,100: the contract template reviewed by a lawyer, and the accountant's fee for last year's return.

Office expense, 780: cards, printing, and the small things that never get their own line.

Rent, 1,800: studio days hired by the hour for the shoots that need a backdrop.

Repairs, 320: a lens serviced and a light stand replaced.

Supplies, 2,100: memory cards, batteries, backdrop paper, and the props that go home with clients.

Taxes and licenses, 460: the city business licence and the state filing fee.

Travel, 1,900: two out-of-town weddings, flights and two nights each.

Meals, 620: half of the 1,240 spent on client meetings and crew meals during shoots. Half is the rule, so the line carries 620 and the folder holds the bills with the names on them.

Home office, 750: 150 square feet used only for editing, at the simplified 5 dollars a square foot.

Other expenses, 2,400: the editing suite at 1,260 for the year, the phone at 70% business use for 540, and a 600 lighting course.

Add the expense lines and they come to 36,497. Subtract from 94,800 and net profit is 58,303. That is the figure that carries the rest of the return.

Self-employment tax comes next. Take 92.35% of 58,303, which is 53,843, and multiply by 15.3%: 8,238. Half of that, 4,119, is deducted above the line, which is the tax code's way of not taxing the employer half of your own tax.

The qualified business income deduction is 20% of net profit after that half, so 20% of 54,184, which is 10,837. It does not reduce self-employment tax; it reduces income tax.

A SEP contribution of 10,837, which is 20% of the same 54,184, fits inside the 72,000 cap for 2026 and comes off before income tax. It also lowers the QBI figure a little, so the exact number moves by a few hundred dollars either way.

What is left, 43,347, is the adjusted gross income the personal return starts from, before the standard deduction and any other income.

The practical lesson is the order: receipts, then lines, then net profit, then the two taxes, then the set-aside. A photographer who keeps the folder in that order spends an afternoon on the return. One who starts in April with a shoebox spends a fortnight.''',
    '''هذا شكل إقرار حقيقي لنشاط صغير في الولايات المتحدة. النشاط مالك فردي، مصورة تعمل وحدها مع مصور ثانٍ في الأعراس. السنة 2026، وكل رقم أدناه يمكن تتبعه إلى ورقة في ملف.

نبدأ بالإيراد الإجمالي. فواتير السنة 96,000. وأُعيد 1,200 لعميل أُلغي تصويره، فيصبح البند 94,800. هذا هو الرقم الذي تبدأ منه مصلحة الضرائب، وهو الرقم الذي يجب أن يطابق حسابك البنكي نهاية السنة.

الإعلان 2,400: رسوم الإدراج في دليلَي أعراس و900 إعلانات بحث في الأشهر الهادئة.

السيارة 6,237: 8400 ميل تجاري بسعرَي 2026. الـ4200 ميل من يناير إلى يونيو بسعر 0.725 أي 3045، والـ4200 من يوليو إلى ديسمبر بسعر 0.76 أي 3192. بلا إيصالات وقود ولا تأمين ولا إصلاحات: السعر يغطيها.

العمولات والرسوم 2,880: منصة حجوزات تأخذ 3% من كل ما تجلبه.

العمل المتعاقد 6,500: المصور الثاني، يُدفع له لكل عرس. تجاوز 600 فيُعطى 1099-NEC في يناير، ونموذج W-9 في الملف أصلاً.

الاستهلاك 4,800: جسم كاميرا جديد وعدستان اشتُريت في مارس بـ12,000، حُمّلت كاملة بالاستهلاك الإضافي 100% للممتلكات المشتراة بعد 19 يناير 2025. لا شيء يوزع.

التأمين 1,450: تغطية المعدات والمسؤولية المهنية.

الأتعاب القانونية والمهنية 1,100: مراجعة نموذج عقد لدى محامٍ، وأتعاب المحاسب عن إقرار السنة الماضية.

مصروف المكتب 780: بطاقات وطباعة وأشياء صغيرة لا تُفرد ببند.

الإيجار 1,800: أيام استوديو بالساعة للتصوير الذي يحتاج خلفية.

الإصلاحات 320: صيانة عدسة وتبديل حامل إضاءة.

المستلزمات 2,100: بطاقات ذاكرة وبطاريات وورق خلفيات وإكسسوارات تذهب مع العملاء.

الضرائب والتراخيص 460: رخصة البلدية ورسم الإقرار الولائي.

السفر 1,900: عرسان خارج المدينة، طيران وليلتان لكل رحلة.

الوجبات 620: نصف الـ1240 المصروفة على اجتماعات العملاء ووجبات الفريق في التصوير. النصف هو القاعدة، فالبند 620 والملف يحفظ الفواتير بأسماء الحاضرين.

المكتب المنزلي 750: 150 قدماً مربعة للمونتاج فقط، بالطريقة المبسطة 5 دولارات للقدم.

مصروفات أخرى 2,400: برنامج المونتاج 1,260 للسنة، والهاتف بنسبة 70% أي 540، ودورة إضاءة 600.

بجمع بنود المصروف تصل 36,497. ونطرحها من 94,800 فيكون صافي الربح 58,303. وهو الرقم الذي يحمل بقية الإقرار.

ثم ضريبة العمل الحر. خذ 92.35% من 58,303 أي 53,843 واضربها في 15.3%: 8,238. ونصفها 4,119 يُخصم فوق الخط، وهي طريقة القانون في ألا يفرض ضريبة على حصة صاحب العمل من ضريبتك.

خصم الدخل المؤهل 20% من صافي الربح بعد ذلك النصف، أي 20% من 54,184 = 10,837. لا يخفض ضريبة العمل الحر، بل يخفض ضريبة الدخل.

مساهمة SEP بـ10,837، وهي 20% من الـ54,184 نفسها، تدخل ضمن سقف 72,000 لعام 2026 وتُخصم قبل ضريبة الدخل. وتخفض رقم QBI قليلاً، فيتحرك الرقم الدقيق بمئات الدولارات.

والباقي 43,347 هو الدخل الإجمالي المعدل الذي يبدأ منه الإقرار الشخصي، قبل الخصم النظامي وأي دخل آخر.

والدرس العملي هو الترتيب: إيصالات، فبنود، فصافي ربح، فضريبتان، فمبلغ جنّبه. من يحفظ الملف بهذا الترتيب يقضي بعد الظهر على الإقرار، ومن يبدأ في أبريل بصندوق إيصالات يقضي أسبوعين.''',
  ),
  Guide(
    'g-se-qbi',
    'The two taxes nobody explains',
    'الضريبتان اللتان لا يشرحهما أحد',
    'Self-employment tax is not income tax, and the 20% deduction is not a rebate.',
    'ضريبة العمل الحر ليست ضريبة دخل، وخصم 20% ليس استرداداً.',
    '''A sole proprietor pays two different taxes on the same profit, and confusing them is the most expensive mistake in this app.

Self-employment tax is the Social Security and Medicare that an employer would normally split with you. Nobody splits it, so you pay both halves: 12.4% for Social Security up to the annual wage base, and 2.9% for Medicare with no cap at all, which is 15.3% together. It is charged on 92.35% of net profit rather than the whole thing, a small allowance for the half you would have deducted if you had a boss.

It is not affected by the standard deduction, by a retirement contribution, or by the QBI deduction. Profit of 58,303 carries 8,238 of it before anything else happens.

Income tax is the ordinary one, on profit after the half of self-employment tax, after any retirement contribution, after the standard deduction, at whatever bracket the rest of your income reaches.

The qualified business income deduction, section 199A, is 20% of qualified business income: net profit, less half of self-employment tax, less retirement contributions for the business. For most small businesses it is that simple, because the limits only bite above 403,500 of taxable income for a married couple filing jointly, or 201,750 for everyone else in 2026.

Above that threshold the deduction phases out unless the business pays wages or owns property, and a photographer with no employees loses it entirely by 553,500 of joint income. Below it, the arithmetic is a single multiplication.

Two things follow. First, set aside for self-employment tax from the first invoice, because it is due whether or not you made a profit in a later quarter. Second, the QBI deduction is worth planning around: it is why a retirement contribution costs less than it looks, and why the order of the lines on the return matters.

In 2026 the deduction also has a floor of 400 for a business with at least 1,000 of qualified business income, so a very small side business is not left with nothing.''',
    '''المالك الفردي يدفع ضريبتين مختلفتين على الربح نفسه، والخلط بينهما هو أغلى خطأ في هذا التطبيق.

ضريبة العمل الحر هي التأمينات والرعاية التي يقسمها صاحب العمل عادة معك. لا أحد يقسمها هنا، فتدفع النصفين: 12.4% للتأمينات حتى سقف الأجور السنوي، و2.9% للرعاية بلا سقف، أي 15.3% معاً. وتُفرض على 92.35% من صافي الربح لا على كله، وهو سماح صغير للنصف الذي كنت ستخصمه لو كان لك رئيس.

لا تؤثر فيها الخصومات النظامية ولا مساهمة التقاعد ولا خصم QBI. ربح 58,303 يحمل 8,238 منها قبل أي شيء آخر.

ضريبة الدخل هي العادية، على الربح بعد نصف ضريبة العمل الحر، وبعد أي مساهمة تقاعد، وبعد الخصم النظامي، وبالشريحة التي يصلها بقية دخلك.

خصم الدخل المؤهل، المادة 199A، هو 20% من الدخل المؤهل: صافي الربح ناقص نصف ضريبة العمل الحر ناقص مساهمات التقاعد للنشاط. ولمعظم الأنشطة الصغيرة الأمر بهذه البساطة، لأن الحدود لا تؤثر إلا فوق 403,500 من الدخل الخاضع للزوجين معاً، أو 201,750 لغيرهم في 2026.

وفوق ذلك الحد يتلاشى الخصم ما لم يكن للنشاط أجور أو ممتلكات، ومصورة بلا موظفين تفقده تماماً عند 553,500 للدخل المشترك. أما تحته فالحساب ضربة واحدة.

وينتج عن ذلك أمران. أولاً، جنّب لضريبة العمل الحر من أول فاتورة، لأنها مستحقة سواء ربحت في ربع لاحق أم لا. ثانياً، خصم QBI يستحق التخطيط: هو سبب أن مساهمة التقاعد تكلف أقل مما تبدو، وسبب أن ترتيب بنود الإقرار مهم.

وفي 2026 للخصم حد أدنى 400 لنشاط له 1,000 على الأقل من الدخل المؤهل، فلا يبقى نشاط جانبي صغير بلا شيء.''',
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
  Guide(
    'g-product-return',
    'A product business, line by line',
    'نشاط منتج، بنداً ببند',
    '114,000 of sales, 8,346 of profit, and the two lines people forget.',
    'مبيعات 114,000 وربح 8,346 وبندان ينساهما الناس.',
    '''A second year, a different shape. This one sells a physical product: candles, poured in a rented workshop, sold online and at markets. The point of walking it is that the big numbers at the top are not the ones that decide the tax.

Gross receipts are 118,000. Returns and damaged parcels come to 4,000, so the line reads 114,000. Then the first line most people get wrong.

Cost of goods sold. Stock at the start of the year was 6,200. Purchases of wax, jars, wicks and fragrance were 41,000. Stock at the end, counted on 31 December, was 9,400. Opening plus purchases minus closing is 37,800, and that is what the candles you actually sold cost you. The 9,400 still on the shelf is not an expense this year, and claiming the full 41,000 is the mistake that inflates a deduction and then collapses in an audit.

Advertising, 3,600: market fees, two craft-fair stalls and the ads that ran in November.

Car and truck, 2,304: 1,500 business miles from January to June at 0.725 is 1,087.50, and 1,600 from July to December at 0.76 is 1,216.

Commissions and fees, 6,840: the marketplace takes 6% of sales before it pays out.

Contract labor, 8,400: two people paid per market day, both over 600 for the year, so both get a 1099-NEC.

Depreciation, 3,200: a wax melter and a pouring table, expensed this year under the de minimis rule because each item is under 2,500.

Insurance, 2,100: product liability cover and workshop contents.

Office expense, 900. Rent, 14,400 for the workshop. Repairs, 1,150 for a leaking sink and a new thermostat.

Supplies, 3,300: moulds, gloves, cleaning, and the small things that never get their own line.

Taxes and licences, 780: the city licence and the county property tax on the equipment.

Meals, 800: half of 1,600 spent on market days and a wholesale meeting.

Utilities, 2,900: power for the melter and water for the workshop.

Other expenses, 17,180: the shop subscription and email tool at 1,080, packaging at 5,600, shipping and labels at 9,800, and 700 of samples sent to shops.

Add the lines and they come to 105,654. Against 114,000 of sales that leaves 8,346 of profit. The two families that did most of that work are the ones a list of deductions usually leaves out: cost of goods sold at 37,800 and shipping at 9,800. Together they are 45% of the total cost, and neither appears in a typical "top 50 write-offs" article.

Self-employment tax on 8,346 is 1,179: 92.35% of the profit, times 15.3%. Half of it, 590, is deducted above the line, which leaves 7,756 of qualified business income and a 20% deduction of 1,551. Income tax is then small, and this is the year a retirement contribution is worth almost nothing, because there is almost nothing to shelter.

The lesson is not the tax. It is that 114,000 of sales and 8,346 of profit are two different businesses to a lender, and the only way to see the second one is to count the stock.''',
    '''سنة ثانية وشكل مختلف. هذا النشاط يبيع منتجاً مادياً: شموع تُصب في ورشة مستأجرة وتُباع عبر الإنترنت وفي الأسواق. والفائدة من المرور عليها أن الأرقام الكبيرة في الأعلى ليست التي تحدد الضريبة.

الإيراد الإجمالي 118,000. والمرتجعات والطرود التالفة 4,000، فيصبح البند 114,000. ثم أول بند يخطئ فيه معظم الناس.

تكلفة البضاعة المباعة. مخزون أول السنة 6,200. ومشتريات الشمع والبرطمانات والفتائل والعطور 41,000. ومخزون آخر السنة، مجروداً في 31 ديسمبر، 9,400. الأول زائد المشتريات ناقص الآخر = 37,800، وهذه تكلفة الشموع التي بعتها فعلاً. أما الـ9,400 الباقية على الرف فليست مصروفاً هذه السنة، والمطالبة بالـ41,000 كاملة هي الخطأ الذي يضخم الخصم ثم يسقط في التدقيق.

الإعلان 3,600: رسوم أسواق ومنصتين وحملات نوفمبر.

السيارة 2,304: 1500 ميل تجاري من يناير إلى يونيو بسعر 0.725 = 1087.50، و1600 من يوليو إلى ديسمبر بسعر 0.76 = 1216.

العمولات والرسوم 6,840: السوق يأخذ 6% من المبيعات قبل أن يدفع.

العمل المتعاقد 8,400: شخصان يُدفع لهما لكل يوم سوق، وكلاهما تجاوز 600 في السنة، فكلاهما يأخذ 1099-NEC.

الاستهلاك 3,200: قدر صهر وطاولة صب، حُمّلا هذه السنة بقاعدة المشتريات الصغيرة لأن كل صنف أقل من 2500.

التأمين 2,100: مسؤولية المنتج ومحتويات الورشة.

مصروف المكتب 900. الإيجار 14,400 للورشة. الإصلاحات 1,150 لمغسلة تالفة ومنظم حرارة جديد.

المستلزمات 3,300: قوالب وقفازات وتنظيف وأشياء صغيرة لا تُفرد ببند.

الضرائب والتراخيص 780: رخصة المدينة وضريبة المقاطعة على المعدات.

الوجبات 800: نصف الـ1600 المصروفة على أيام السوق واجتماع بيع بالجملة.

المرافق 2,900: كهرباء الصهر وماء الورشة.

مصروفات أخرى 17,180: اشتراك المتجر وأداة البريد 1,080، والتغليف 5,600، والشحن والملصقات 9,800، و700 عينات أُرسلت للمحلات.

بجمع البنود تصل 105,654. ومقابل مبيعات 114,000 يبقى ربح 8,346. والعائلتان التي أنجزتا معظم هذا العمل هما ما تُغفله قائمة الخصومات عادة: تكلفة البضاعة المباعة 37,800 والشحن 9,800. معاً 45% من إجمالي التكلفة، ولا تظهر أي منهما في مقال «أفضل 50 خصماً».

ضريبة العمل الحر على 8,346 تساوي 1,179: 92.35% من الربح × 15.3%. ونصفها 590 يُخصم فوق الخط، فيبقى دخل مؤهل 7,756 وخصم 20% قدره 1,551. ثم تكون ضريبة الدخل صغيرة، وهذه هي السنة التي لا تساوي فيها مساهمة التقاعد شيئاً تقريباً، لأنه لا شيء تقريباً تحتمي به.

والدرس ليس الضريبة، بل أن 114,000 مبيعات و8,346 ربحاً هما نشاطان مختلفان في عين المُقرض، والطريقة الوحيدة لرؤية الثاني هي جرد المخزون.''',
  ),
];
