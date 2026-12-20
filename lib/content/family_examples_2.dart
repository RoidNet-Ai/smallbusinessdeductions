/// A second worked example for every family: a different shape of the same
/// arithmetic, so the reader sees the rule bend before they use it.
const Map<String, List<String>> familyExample2 = {
  'vehicle': [
    'A designer drives 300 business miles in 2026 and 2,000 personal miles. Only the 300 count: at 76 cents that is 228. Insurance, servicing and fuel are already inside that figure, so none of them is claimed again. If instead the car costs 9,600 a year to run and 13 percent of the miles are business, the actual method gives 1,248, and that is the one to use.',
    'مصممة تقطع 300 ميل تجاري في 2026 و2000 ميل شخصي. تُحسب الـ300 فقط: بسعر 76 سنتاً تساوي 228. والتأمين والصيانة والوقود داخلة في هذا الرقم فلا تُطالب مرة أخرى. ولو كانت تكلفة السيارة 9600 سنوياً و13 بالمئة من الأميال تجارية، فطريقة التكاليف الفعلية تعطي 1248، وهي الأفضل هنا.',
  ],
  'home': [
    'A flat of 900 square feet with one room of 90 square feet used only for work is 10 percent. Rent of 1,200 a month means 120 a month, or 1,440 a year, under actual costs. The simplified method on the same room is 90 square feet at 5 dollars, 450 a year, so actual costs win here by 990.',
    'شقة 900 قدم مربع وغرفة واحدة 90 قدماً مربعاً للعمل فقط تعني 10 بالمئة. وإيجار 1200 شهرياً يعني 120 شهرياً أو 1440 سنوياً بالتكاليف الفعلية. والطريقة المبسطة للغرفة نفسها 90 قدماً × 5 دولارات = 450 سنوياً، فتفوز التكاليف الفعلية بفرق 990.',
  ],
  'equipment': [
    'Two monitors at 260 each and a desk at 180 come to 700, all expensed this year under a 2,500 policy. A 3,200 plotter is above it, so it is depreciated: at 20 percent a year that is 640 in year one and the rest spread forward.',
    'شاشتان بـ260 لكل واحدة ومكتب بـ180 تساوي 700، تُحمّل كلها هذه السنة ضمن سياسة 2500. أما طابعة بـ3200 فتتجاوزها، فتُستهلك: بنسبة 20 بالمئة سنوياً يعني 640 في السنة الأولى والباقي موزع.',
  ],
  'software': [
    'An annual design suite at 600 is one cost in the year you pay it. A monthly plan at 55 for twelve months is 660 across the year. Both are deductible; only the timing differs, and the annual plan is usually the cheaper of the two.',
    'حزمة تصميم سنوية بـ600 تكلفة واحدة في سنة الدفع. وخطة شهرية بـ55 لمدة اثني عشر شهراً تساوي 660 على السنة. كلتاهما تُخصم، والفرق في التوقيت فقط، والخطة السنوية عادةً أرخص.',
  ],
  'marketing': [
    'A 400 ad campaign that brings 3,000 of work is deductible in full. So is the 60 dollars of printed flyers that bring nothing. Advertising is judged by whether it was spent to get business, not by whether it worked.',
    'حملة إعلانية بـ400 تجلب 3000 من العمل تُخصم كاملة. وكذلك 60 دولاراً من المنشورات التي لم تجلب شيئاً. الإعلان يُقاس بأنه أُنفق لجلب العمل لا بأنه نجح.',
  ],
  'professional': [
    'An accountant charges 900 to prepare the year and 250 for a mid-year question. Both are professional fees and both are deductible; the 250 is the one people forget, because it was a phone call rather than a document.',
    'محاسب يتقاضى 900 لإعداد السنة و250 لسؤال في منتصف العام. كلاهما أتعاب مهنية وتُخصم، والـ250 هي التي ينساها الناس لأنها كانت مكالمة لا مستنداً.',
  ],
  'travel': [
    'A two-day trip: train 120, hotel 180, meals 60, taxi 30. All four are business costs if the trip was for a client. If a third day was spent visiting family, that day of hotel and meals comes out of the claim, and the train stays in because it was needed either way.',
    'رحلة يومين: قطار 120 وفندق 180 ووجبات 60 وسيارة أجرة 30. الأربعة تكاليف عمل إن كانت الرحلة لعميل. ولو أُضيف يوم ثالث لزيارة الأهل، خرج فندق ذلك اليوم ووجباته من المطالبة، ويبقى القطار لأنه لزم في الحالتين.',
  ],
  'meals': [
    'A 90 dollar lunch with a client is 50 percent deductible in the United States, so 45. Your own 12 dollar lunch on the same day is nothing. The difference is not the food, it is who was at the table and why.',
    'غداء بـ90 دولاراً مع عميل يُخصم بنسبة 50 بالمئة في الولايات المتحدة، أي 45. وغداؤك بـ12 دولاراً في اليوم نفسه لا شيء. والفرق ليس الطعام بل من كان على الطاولة ولماذا.',
  ],
  'education': [
    'A 500 course that keeps you current in your trade is deductible. A 4,000 qualification that opens a new trade usually is not, because it qualifies you for work you are not yet doing. The test is the trade you already have, not the one you want.',
    'دورة بـ500 تُبقيك محدثاً في مهنتك تُخصم. أما مؤهل بـ4000 يفتح مهنة جديدة فعادةً لا يُخصم، لأنه يؤهلك لعمل لا تمارسه بعد. والمعيار هو مهنتك الحالية لا التي تريدها.',
  ],
  'insurance': [
    'Professional indemnity at 700 a year and business contents at 240 are both costs of trading. A life policy that pays your family is not, even when the business pays the premium, and that is the one that causes the argument.',
    'تأمين المسؤولية المهنية بـ700 سنوياً وتأمين محتويات النشاط بـ240 كلاهما تكلفة عمل. أما وثيقة الحياة التي تدفع لأسرتك فليست كذلك، ولو دفع النشاط قسطها، وهي التي تثير الجدل.',
  ],
  'retirement': [
    'Profit of 60,000 with a SEP contribution at 20 percent is 12,000 avoided and deducted, inside the annual cap. The same 12,000 in a personal account would be paid from taxed income, so the order matters: contribute before the tax is worked out.',
    'ربح 60,000 بمساهمة SEP نسبتها 20 بالمئة يعني 12,000 تُعزل جانباً وتُخصم، ضمن السقف السنوي. والمبلغ نفسه في حساب شخصي يُدفع من دخل بعد الضريبة، فالترتيب مهم: ساهم قبل حساب الضريبة.',
  ],
  'financial': [
    'A 3,000 equipment loan at 9 percent costs about 270 in interest in the first year, and that 270 is the deductible part; the 3,000 itself is the asset. Merchant fees of 2.9 percent on 20,000 of card sales are 580, also deductible, and they are the fee most often left out of the books.',
    'قرض معدات بـ3000 بفائدة 9 بالمئة يكلف نحو 270 فائدة في السنة الأولى، وهي الجزء القابل للخصم؛ أما الـ3000 فهي الأصل. ورسوم معالجة 2.9 بالمئة على 20,000 مبيعات بطاقة تساوي 580 وتُخصم أيضاً، وهي الرسم الأكثر إغفالاً في الدفاتر.',
  ],
  'startup': [
    'Registering the company at 300, a lawyer at 1,200 for the standard contract, and 400 to the accountant who set up the books come to 1,900 before the first invoice. In many countries those costs are either deducted now or spread over the first years; the amount does not change, the year does.',
    'تسجيل الشركة بـ300 ومحامٍ بـ1200 للعقد النموذجي و400 لمحاسب رتّب الدفاتر تساوي 1900 قبل أول فاتورة. وفي بلدان كثيرة تُخصم هذه التكاليف الآن أو تُوزع على السنوات الأولى؛ المبلغ لا يتغير والسنة تتغير.',
  ],
  'contractors': [
    'A subcontractor invoices 2,000 and you pay a 40 dollar transfer fee. The 2,000 is deductible against your invoice to the client, and the 40 is a separate cost of yours. Keep both documents: their invoice and the transfer receipt.',
    'متعاقد من الباطن يصدر فاتورة بـ2000 وتدفع 40 دولاراً رسم تحويل. الـ2000 تُخصم مقابل فاتورتك للعميل، والـ40 تكلفة منفصلة لك. احفظ المستندين: فاتورتهم وإيصال التحويل.',
  ],
  'premises': [
    'A small studio at 900 a month plus 150 of utilities is 12,600 a year, all of it a business cost because the space is used only for work. A second room used as storage half the time is claimed at 50 percent, and the electricity that serves both is split on the same basis.',
    'استوديو صغير بـ900 شهرياً و150 مرافق يساوي 12,600 سنوياً، وكلها تكلفة عمل لأن المساحة للعمل فقط. والغرفة الثانية المستخدمة للتخزين نصف الوقت تُطالب بـ50 بالمئة، والكهرباء التي تخدم الاثنتين تُقسم بالأساس نفسه.',
  ],
  'payroll': [
    'An employee on 3,000 a month costs the salary plus the employer contributions, say 18 percent, so 540 a month on top. Both are deductible; the employee\'s own tax is not your cost and does not appear in your books as an expense.',
    'موظف بـ3000 شهرياً يكلف الراتب إضافة إلى مساهمات صاحب العمل، ولنقل 18 بالمئة، أي 540 شهرياً فوقه. الاثنان يُخصمان؛ أما ضريبة الموظف نفسه فليست تكلفتك ولا تظهر مصروفاً في دفاترك.',
  ],
  'gifts': [
    'Ten clients each get a 30 dollar gift: 25 is deductible per recipient, so 250 of the 300, and the 50 above the limit is not. Printing your logo on a 3 dollar item instead leaves it outside the limit entirely, which is why promotional items exist.',
    'عشرة عملاء تحصل كل واحدة على هدية بـ30 دولاراً: يُخصم 25 لكل مستلم، أي 250 من 300، والـ50 الزائدة لا تُخصم. ولو طبعت شعارك على بند بـ3 دولارات لخرج من الحد كلياً، ولهذا توجد المواد الدعائية.',
  ],
  'depreciation': [
    'A bakery buys an oven for 18,000 in 2026 and uses section 179, so 18,000 comes off this year. The same oven bought in 2023 would have been 18,000 over seven years, about 2,570 a year with the half-year rule, and the first year would have carried 1,285.',
    'مخبز يشتري فرناً بـ18000 في 2026 ويستخدم المادة 179، فيُخصم 18000 هذه السنة. والفرن نفسه لو اشتُري في 2023 لكان 18000 على سبع سنوات، نحو 2570 سنوياً بقاعدة نصف السنة، والسنة الأولى تحمل 1285.',
  ],
  'inventory': [
    'A printer sells 900 posters in a year, buys paper and ink for 4,100, and ends with 600 of stock. Cost of sales is 3,500, so profit is measured on 3,500, not on 4,100: the 600 still on the shelf belongs to next year.',
    'مطبعة تبيع 900 ملصق في السنة، وتشتري ورقاً وحبراً بـ4100، وتنتهي بـ600 مخزوناً. تكلفة المبيعات 3500، فيُقاس الربح على 3500 لا على 4100: والـ600 الباقية على الرف تخص السنة القادمة.',
  ],
  'taxes': [
    'A contractor pays 300 of city license, 640 of county property tax on tools, and 45 of interest on a late sales-tax filing. The three come to 985, and the 45 is deductible even though it exists because of a mistake.',
    'مقاول يدفع 300 رخصة بلدية و640 ضريبة ممتلكات على الأدوات و45 فوائد على تأخير إقرار ضريبة مبيعات. الثلاثة 985، والـ45 قابلة للخصم وإن وُجدت بسبب خطأ.',
  ],
  'records': [
    'A consultant spends 55 a month on postage, 240 on a scanner, 90 on a shredding service and 120 on certified translations. The four come to 1,110, and every one of them would be missing from a claim built in April from memory.',
    'مستشار يصرف 55 شهرياً على البريد و240 على ماسح و90 على خدمة تقطيع و120 على ترجمات معتمدة. الأربعة 1110، وكل واحد منها كان سيغيب عن مطالبة تُبنى في أبريل من الذاكرة.',
  ],
  'shipping': [
    'A soap maker ships 700 orders: 6.20 of postage each is 4,340, packaging at 0.95 is 665, and 25 returns at 7.50 of return postage is 187.50. Shipping costs 5,192.50 in total, and it is all deductible.',
    'صانعة صابون تشحن 700 طلب: 6.20 بريداً لكل طلب = 4340، وتغليف بـ0.95 = 665، و25 مرتجعاً بـ7.50 بريد إرجاع = 187.50. إجمالي الشحن 5192.50، وكله قابل للخصم.',
  ],
  'digital': [
    'An app earns 12,000 through a store that keeps 30%, so 3,600 of fees, and the developer also pays 240 for fonts and 99 a month for a course platform. The fees and the tools are 4,428 of cost against 12,000 of sales.',
    'تطبيق يكسب 12000 عبر متجر يحتفظ بـ30%، أي 3600 رسوماً، ويدفع المطور 240 للخطوط و99 شهرياً لمنصة دورات. الرسوم والأدوات 4428 تكلفة مقابل 12000 مبيعات.',
  ],
};
