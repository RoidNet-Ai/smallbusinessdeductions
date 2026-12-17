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
      'Write down the odometer on 1 January, and photograph it. The photo settles any later question about the starting miles.',
      'Log each business trip the day you drive: date, place, reason, miles. A log rebuilt in April is worth less than a note written that evening.',
      'Add up the business miles at the end of the year, split by half. 2026 carries two rates: 72.5 cents to 30 June and 76 cents after.',
      'Multiply each half by its own rate, then add parking and tolls on top. They sit outside the rate and are claimed separately.',
    ],
    [
      'اكتب قراءة العداد في 1 يناير وصوّرها. الصورة تحسم أي سؤال لاحق عن أميال البداية.',
      'سجل كل رحلة عمل يوم تقودها: التاريخ والمكان والسبب والأميال. وسجل يُعاد بناؤه في أبريل أقل قيمة من ملاحظة كُتبت تلك الليلة.',
      'اجمع أميال العمل آخر السنة مقسمة على نصفين. فسنة 2026 تحمل سعرين: 72.5 سنتاً حتى 30 يونيو و76 سنتاً بعدها.',
      'اضرب كل نصف بسعره، ثم أضف المواقف والرسوم فوق ذلك. فهي خارج السعر وتُطالب منفصلة.',
    ],
  ),
  'home': FamilySteps(
    [
      'Measure the room you use only for work, in square feet, and write the figure down. A room used for anything else is not a home office.',
      'Measure the whole home the same way, with the same tape measure, so the two numbers can be divided.',
      'Divide the small number by the big one and keep the percentage to two decimals. That one figure is used for every shared cost.',
      'Apply that share to rent, power, insurance and repairs, or take the simplified 5 dollars a square foot up to 300 square feet. One method for the year, never both.',
    ],
    [
      'قِس الغرفة المخصصة للعمل وحدها بالقدم المربع واكتب الرقم. فالغرفة المستخدمة لغيره ليست مكتباً منزلياً.',
      'قِس المنزل كله بالطريقة نفسها وبالشريط نفسه، ليصح قسمة الرقمين.',
      'اقسم الصغير على الكبير واحفظ النسبة بمنزلتين عشريتين. وهذه النسبة وحدها تُستخدم لكل تكلفة مشتركة.',
      'طبّق النسبة على الإيجار والكهرباء والتأمين والإصلاحات، أو خذ الطريقة المبسطة بخمسة دولارات للقدم المربع حتى 300 قدم. طريقة واحدة للسنة، لا الاثنتان.',
    ],
  ),
  'equipment': FamilySteps(
    [
      'Keep the invoice, and note the day the item went into service. That date decides the year, not the day you paid.',
      'If the item is shared with the household, fix the business percentage now and write it on the invoice. A percentage chosen at filing time looks invented.',
      'Under 2,500 an item, expense it this year under your de minimis policy, and keep that policy in writing.',
      'Above that, depreciate it or elect Section 179 if the business made a profit. Section 179 stops at the profit; bonus depreciation does not.',
    ],
    [
      'احفظ الفاتورة، واكتب يوم بدء الاستخدام. فذلك التاريخ يحدد السنة لا يوم الدفع.',
      'وإن كان الأصل مشتركاً مع البيت، حدد نسبة النشاط الآن واكتبها على الفاتورة. ونسبة تُختار وقت التقديم تبدو مختلقة.',
      'تحت 2,500 للبند، حمّله هذه السنة وفق سياستك البسيطة، واحفظ تلك السياسة مكتوبة.',
      'وفوق ذلك استهلكه، أو اختر المادة 179 إن كان للنشاط ربح. فالمادة 179 تتوقف عند الربح، والاستهلاك الإضافي لا يحتاج ربحاً.',
    ],
  ),
  'software': FamilySteps(
    [
      'Export the year of charges from each vendor, not from the bank statement. The statement mixes tools with everything else you bought.',
      'Mark anything a client paid for and you rebilled. That cost belongs to their job, and claiming it twice is the easy error.',
      'Deduct monthly and annual plans in the year they are used, month by month.',
      'A prepayment covering several years is spread over the term it covers, not taken in the year you paid it.',
    ],
    [
      'صدّر رسوم السنة من كل مورد، لا من كشف البنك. فالكشف يخلط الأدوات بكل ما اشتريته.',
      'علّم كل ما دفعه عميل وأعدت تحميله عليه. فتلك التكلفة تخص مشروعه، وخصمها مرتين هو الخطأ السهل.',
      'اخصم الخطط الشهرية والسنوية في سنة استخدامها، شهراً بشهر.',
      'والدفعة المقدمة التي تغطي سنوات تُوزع على المدة التي تغطيها، لا تُحمّل في سنة دفعها.',
    ],
  ),
  'marketing': FamilySteps(
    [
      'Keep every ad invoice, including the campaigns that brought nobody. The failures are deductible in the same way.',
      'Note which campaign each invoice belongs to, so a total can be explained line by line.',
      'Deduct the spend in the year the ads ran, not the year the card was charged, when the two differ.',
      'A website rebuild with lasting value is spread over three years; a small change is a cost of this year.',
    ],
    [
      'احفظ كل فاتورة إعلان، بما فيها الحملات التي لم تجلب أحداً. فالفاشلة تُخصم بالطريقة نفسها.',
      'اكتب لأي حملة تخص كل فاتورة، ليمكن تفسير الإجمالي بنداً بنداً.',
      'اخصم الإنفاق في سنة ظهور الإعلانات لا في سنة خصم البطاقة، إن اختلفتا.',
      'وإعادة بناء موقع ذات قيمة ممتدة تُوزع على ثلاث سنوات، أما التعديل الصغير فتكلفة هذه السنة.',
    ],
  ),
  'professional': FamilySteps(
    [
      'Collect the invoices from your accountant, your lawyer and any consultant you paid. A verbal fee with no invoice is the one a reviewer refuses.',
      'Separate personal advice from business advice on the same invoice, and deduct the business share only.',
      'Keep the engagement letter that says what the work was for. It answers the question of what you got for the money without an argument.',
      'Deduct the business part in the year you paid it, and write that year on the invoice.',
    ],
    [
      'اجمع فواتير محاسبك ومحاميك وكل مستشار دفعت له. أما أجر شفهي بلا فاتورة فهو ما يرفضه المدقق.',
      'افصل الاستشارة الشخصية عن استشارة النشاط في الفاتورة نفسها، واخصم حصة النشاط وحدها.',
      'احفظ خطاب التكليف الذي يبين الغرض من العمل. فهو يجيب عن سؤال ما الذي دفعته مقابله بلا جدال.',
      'اخصم حصة النشاط في سنة دفعها، واكتب تلك السنة على الفاتورة.',
    ],
  ),
  'travel': FamilySteps(
    [
      'Keep the booking confirmation and the boarding pass, not only the card slip. The pass proves you went; the slip proves you paid.',
      'Note who you met and why, for each day you were away. A trip with no names on it is a holiday with receipts.',
      'Take the personal days out before you add anything up: their hotel, their meals, their car.',
      'Claim meals on the trip at 50 percent, and keep the itemized bill for each one.',
    ],
    [
      'احفظ تأكيد الحجز وبطاقة الصعود، لا إيصال البطاقة وحده. فالبطاقة تثبت أنك سافرت، والإيصال يثبت أنك دفعت.',
      'اكتب من قابلت ولماذا في كل يوم بعيد. فرحلة بلا أسماء عطلة بإيصالات.',
      'استبعد الأيام الشخصية قبل أن تجمع شيئاً: فندقها ووجباتها وسيارتها.',
      'واخصم وجبات الرحلة بنسبة 50 بالمئة، واحفظ الفاتورة المفصلة لكل واحدة.',
    ],
  ),
  'meals': FamilySteps(
    [
      'Write on the receipt who was at the table, by name and business. A receipt with no names is your own lunch.',
      'Write the business reason in five words on the same receipt. What was discussed, not just the word meeting.',
      'Keep the itemized bill, not only the card slip. The slip shows a total with no way to check what was in it.',
      'Claim 50 percent of the total including tax and tip, and never the part a client paid for.',
    ],
    [
      'اكتب على الإيصال من كان على الطاولة بالاسم وجهة العمل. فإيصال بلا أسماء هو غداؤك أنت.',
      'واكتب سبب العمل في خمس كلمات على الإيصال نفسه. ما دار الحديث عنه، لا كلمة اجتماع.',
      'احفظ الفاتورة المفصلة لا إيصال البطاقة وحده. فالإيصال يعرض إجمالياً بلا طريقة لفحص ما فيه.',
      'واخصم 50 بالمئة من الإجمالي شاملاً الضريبة والبقشيش، ولا تخصم أبداً الجزء الذي دفعه العميل.',
    ],
  ),
  'education': FamilySteps(
    [
      'Check that the course keeps you in the trade you already work in. A course that qualifies you for a new trade is not deductible.',
      'Keep the enrollment receipt and the syllabus, because the syllabus is what shows the subject.',
      'Deduct the fee, the books and the exam in the year you pay them.',
      'Write one line on why the course was needed for the work you do. That line is the whole defense.',
    ],
    [
      'تأكد أن الدورة تُبقيك في المهنة التي تعمل فيها. فدورة تؤهلك لمهنة جديدة لا تُخصم.',
      'احفظ إيصال التسجيل والمنهج الدراسي، فالمنهج هو ما يبيّن الموضوع.',
      'اخصم الرسم والكتب والاختبار في سنة دفعها.',
      'واكتب سطراً واحداً عن سبب الحاجة إلى الدورة في عملك. فذلك السطر هو الدفاع كله.',
    ],
  ),
  'insurance': FamilySteps(
    [
      'List every policy with the business name on it, and the premium for each. Personal policies stay out.',
      'Where one policy covers the home as well, split it by the same percentage used for the work room.',
      'Keep the declarations page, not only the payment receipt. The page says what was covered and for how long.',
      'Deduct the premium in the year it is paid, and spread any premium that covers more than a year over the term.',
    ],
    [
      'اكتب كل وثيقة تحمل اسم النشاط وقسطها. والوثائق الشخصية تبقى خارج الحساب.',
      'وإن كانت وثيقة واحدة تغطي المنزل أيضاً، فقسّمها بالنسبة نفسها المستخدمة لغرفة العمل.',
      'احفظ صفحة الإقرارات لا إيصال الدفع وحده. فالصفحة تبيّن ما غُطي ولمدة كم.',
      'واخصم القسط في سنة دفعه، ووزّع أي قسط يغطي أكثر من سنة على مدته.',
    ],
  ),
  'retirement': FamilySteps(
    [
      'Decide the plan before 31 December, because the plan has to exist in the year you claim it.',
      'Work out the net profit first, since the percentage is a share of profit, not of revenue.',
      'Fund the account by the deadline for the return, and note the date you paid in.',
      'Keep the statement that shows the contribution, and the plan document with it.',
    ],
    [
      'قرر الخطة قبل 31 ديسمبر، لأن الخطة يجب أن تكون قائمة في السنة التي تطالب بها.',
      'احسب صافي الربح أولاً، فالنسبة حصة من الربح لا من الإيراد.',
      'موّل الحساب قبل الموعد النهائي للإقرار، واكتب تاريخ الإيداع.',
      'احفظ الكشف الذي يبيّن المساهمة، ومعه وثيقة الخطة.',
    ],
  ),
  'financial': FamilySteps(
    [
      'Print the year of business bank and card statements, and read the fee lines rather than the totals.',
      'List each fee and each interest charge with its date, so a total can be traced to a page.',
      'Mark any loan that was partly personal, and deduct only the business share of its interest.',
      'Keep the loan agreement with the rate on it; the rate is what makes the interest checkable.',
    ],
    [
      'اطبع كشوف حساب النشاط وبطاقته للسنة، واقرأ بنود الرسوم لا الإجماليات.',
      'اكتب كل رسم وكل فائدة بتاريخها، ليمكن تتبع الإجمالي إلى صفحة.',
      'علّم أي قرض كان جزء منه شخصياً، واخصم حصة النشاط من فائدته فقط.',
      'احفظ اتفاقية القرض وفيها السعر، فالسعر هو ما يجعل الفائدة قابلة للفحص.',
    ],
  ),
  'startup': FamilySteps(
    [
      'Collect the bills from before you opened: registration, surveys, ads, training, travel to look at a site.',
      'Separate them from the bills of the first day of trading onward, which are ordinary costs of the year.',
      'Up to 5,000 of start-up costs is deducted in the first year, and the allowance shrinks once the total passes 50,000.',
      'Whatever is left over is spread over 180 months, starting with the month the business opened.',
    ],
    [
      'اجمع فواتير ما قبل الافتتاح: التسجيل والدراسات والإعلان والتدريب والسفر لمعاينة موقع.',
      'افصلها عن فواتير أول يوم عمل وما بعده، فهي تكاليف عادية للسنة.',
      'يُخصم حتى 5,000 من تكاليف التأسيس في السنة الأولى، ويقل هذا المبلغ إذا تجاوز الإجمالي 50,000.',
      'وما بقي يُوزع على 180 شهراً بدءاً من شهر افتتاح النشاط.',
    ],
  ),
  'contractors': FamilySteps(
    [
      'Get a W-9 from each contractor before the first payment, not after the year ends.',
      'Keep the invoice and the proof of payment together, so each payment has two documents behind it.',
      'Add up what each person was paid in the year, once, in one place.',
      'Check Form 1099-NEC separately. For 2026 the general threshold for qualifying nonemployee payments is 2,000, subject to the IRS rules on payees and payment methods.',
    ],
    [
      'احصل على W-9 من كل متعاقد قبل أول دفعة، لا بعد نهاية السنة.',
      'احفظ الفاتورة وإثبات الدفع معاً، فلكل دفعة مستندان وراءها.',
      'اجمع ما دُفع لكل شخص في السنة، مرة واحدة وفي مكان واحد.',
      'راجع Form 1099-NEC منفصلًا. الحد العام للدفعات المؤهلة لغير الموظفين في 2026 هو 2,000، وفق قواعد IRS المتعلقة بالمستفيدين وطريقة الدفع.',
    ],
  ),
  'premises': FamilySteps(
    [
      'Keep the lease and every rent receipt, with the payment date on each.',
      'Photograph the space at the start of the year, so a later change can be shown rather than described.',
      'Log repairs separately from improvements: a repair is this year, an improvement is spread.',
      'Deduct utilities that are in the business name, and split any that are shared.',
    ],
    [
      'احفظ عقد الإيجار وكل إيصال إيجار، وعليه تاريخ الدفع.',
      'وصوّر المكان في بداية السنة، ليُبيّن التغيير اللاحق بالصورة لا بالوصف.',
      'سجّل الإصلاحات منفصلة عن التحسينات: فالإصلاح لهذه السنة، والتحسين يُوزع.',
      'واخصم المرافق المسجلة باسم النشاط، وقسّم المشترك منها.',
    ],
  ),
  'payroll': FamilySteps(
    [
      'Register as an employer before the first payday: a tax number, state withholding and unemployment cover.',
      'Run payroll each period and pay the employer share with it, not at the end of the year.',
      'Keep every filing and every pay stub, because the wage has to match the form that reports it.',
      'Add the employer share to the cost of the employee, so the true cost is on one line.',
    ],
    [
      'سجّل كصاحب عمل قبل أول راتب: رقم ضريبي وحجز ولاية وتأمين بطالة.',
      'أدر الرواتب كل فترة وادفع حصة صاحب العمل معها، لا آخر السنة.',
      'احفظ كل إقرار وكل قسيمة راتب، فالأجر يجب أن يطابق النموذج الذي يبلّغ عنه.',
      'وأضف حصة صاحب العمل إلى تكلفة الموظف، لتظهر التكلفة الحقيقية في بند واحد.',
    ],
  ),
  'gifts': FamilySteps(
    [
      'List who received a gift, the date and what it was. A gift with no name is a personal expense.',
      'Keep it to 25 dollars per person for the year, and count every gift to the same person toward that.',
      'An item costing 4 dollars or less with your business name on it is treated as advertising, not as a gift.',
      'A bigger gift is either advertising with a clear business purpose, or it is not deductible at all.',
    ],
    [
      'اكتب من أخذ الهدية وتاريخها وما هي. فهدية بلا اسم مصروف شخصي.',
      'التزم بـ25 دولاراً للشخص في السنة، واحسب كل هدية للشخص نفسه ضمنها.',
      'والبند الذي تكلفته 4 دولارات أو أقل وعليه اسم نشاطك يُعامل إعلاناً لا هدية.',
      'والهدية الأكبر إما إعلان بغرض تجاري واضح، وإما لا تُخصم إطلاقاً.',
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
      'قرر لكل أصل: خصمه كاملاً الآن أو وزّعه على سنوات. والبنود الصغيرة تحت حدك البسيط تُحمّل كاملة هذه السنة.',
      'في سنة تشتري فيها كثيراً تتوقف المادة 179 عند ربح النشاط، أما الاستهلاك الإضافي فلا يحتاج ربحاً. وتحقق من تاريخ الشراء، فقاعدة 100 بالمئة تغطي ما اشتُري بعد 19 يناير 2025.',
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
      'Keep federal income tax and underpayment penalties out of Schedule C. Separate eligible business taxes from government fines and penalties.',
    ],
    [
      'اكتب كل ضريبة نشاط تدفعها واليوم الذي تُستحق فيه. فضريبة الولاية والعقار والمبيعات والرواتب بنود منفصلة.',
      'احفظ الإشعار وتأكيد الدفع معاً. الإشعار يقول ما هي التكلفة، والتأكيد يقول إنك دفعت.',
      'اخصم الضرائب التجارية في إقرار النشاط في السنة التي تخصها. فضريبة ولاية تُدفع في يناير قد تخص ديسمبر.',
      'لا تدخل ضريبة الدخل الفيدرالية أو غرامة نقص السداد في Schedule C. افصل ضرائب النشاط المؤهلة للخصم عن الغرامات الحكومية.',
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
