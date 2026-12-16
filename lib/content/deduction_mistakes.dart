/// The mistake people make on each of the most-used deductions, and the fix.
/// Keyed by deduction id; every line is authored, not generated.
const Map<String, List<String>> deductionMistakes = {
  'd-mileage': [
    'The mistake: writing the log at year end from memory. The fix: one line per trip, written the day you drive.',
    'الخطأ: كتابة السجل آخر السنة من الذاكرة. الصواب: سطر لكل رحلة يُكتب يوم القيادة.',
  ],
  'd-home-simplified': [
    'The mistake: measuring the whole flat. The fix: measure the room used only for work, and say so in one line.',
    'الخطأ: قياس الشقة كاملة. الصواب: قياس الغرفة المخصصة للعمل فقط، وذكر ذلك في سطر.',
  ],
  'd-home-actual': [
    'The mistake: claiming the room and the rent twice. The fix: one method per year, and the same percentage everywhere.',
    'الخطأ: خصم الغرفة والإيجار مرتين. الصواب: طريقة واحدة لكل سنة والنسبة نفسها في كل بند.',
  ],
  'd-computer': [
    'The mistake: expensing a laptop used half for gaming. The fix: split it by use, or keep a work-only machine.',
    'الخطأ: خصم حاسوب نصف استخدامه للترفيه. الصواب: تقسيمه بالاستخدام أو جهاز للعمل فقط.',
  ],
  'd-saas': [
    'The mistake: claiming a personal streaming subscription. The fix: only tools used to do the work, named as such.',
    'الخطأ: خصم اشتراك ترفيهي شخصي. الصواب: الأدوات المستخدمة في العمل فقط، مذكورة بذلك.',
  ],
  'd-client-meals': [
    'The mistake: claiming your own lunch. The fix: the meal needs a client at the table and the business reason noted.',
    'الخطأ: خصم غدائك أنت. الصواب: الوجبة تحتاج عميلاً على الطاولة وسبب العمل مذكوراً.',
  ],
  'd-hotel': [
    'The mistake: adding a personal day to a business trip. The fix: remove that day\'s hotel and meals, keep the transport.',
    'الخطأ: إضافة يوم شخصي إلى رحلة عمل. الصواب: استبعاد فندق ذلك اليوم ووجباته مع الإبقاء على النقل.',
  ],
  'd-freelancers': [
    'The mistake: paying a subcontractor with no invoice. The fix: their invoice and tax details before the transfer.',
    'الخطأ: دفع لمتعاقد بلا فاتورة. الصواب: فاتورته وبياناته الضريبية قبل التحويل.',
  ],
  'd-phone': [
    'The mistake: claiming the whole phone bill. The fix: the business percentage, applied to every month the same way.',
    'الخطأ: خصم فاتورة الهاتف كاملة. الصواب: النسبة التجارية مطبقة على كل شهر بالطريقة نفسها.',
  ],
  'd-liability-insurance': [
    'The mistake: claiming a policy that pays you personally. The fix: only cover for the business and its risks.',
    'الخطأ: خصم وثيقة تدفع لك شخصياً. الصواب: التغطية الخاصة بالنشاط ومخاطره فقط.',
  ],
  'd-sep': [
    'The mistake: contributing after the tax year closes. The fix: contribute before the year ends, inside the cap.',
    'الخطأ: المساهمة بعد إغلاق السنة الضريبية. الصواب: المساهمة قبل نهاية السنة وضمن السقف.',
  ],
  'd-bad-debt': [
    'The mistake: writing off an invoice you never issued. The fix: only a debt already counted as income can be written off.',
    'الخطأ: شطب فاتورة لم تصدرها. الصواب: لا يُشطب إلا دين حُسب إيراداً سابقاً.',
  ],
  'd-section-179': [
    'The mistake: expensing more than the business made. The fix: the election stops at your taxable income from the business, and the rest carries forward.',
    'الخطأ: خصم أكثر مما ربح النشاط. الصواب: الاختيار يقف عند الدخل الخاضع للضريبة من النشاط، والباقي يُنقل للسنة التالية.',
  ],
  'd-bonus-depreciation': [
    'The mistake: claiming bonus on a building or on property bought before 20 January 2025. The fix: check the purchase date and the property type first; a roof or a furnace is part of the building.',
    'الخطأ: خصم الاستهلاك الإضافي على مبنى أو على أصل اشتُري قبل 20 يناير 2025. الصواب: التحقق من تاريخ الشراء ونوع الأصل أولاً؛ فالسقف أو السخان جزء من المبنى.',
  ],
  'd-macrs': [
    'The mistake: using the half-year convention when most of the years purchases landed in the last quarter. The fix: past 40 percent in the final quarter, the mid-quarter convention applies to every asset bought that year.',
    'الخطأ: استخدام نصف السنة بينما معظم مشتريات السنة وقعت في الربع الأخير. الصواب: إذا تجاوزت المشتريات 40 بالمئة في الربع الأخير فقاعدة منتصف الربع تُطبق على كل أصول تلك السنة.',
  ],
  'd-vehicle-depreciation': [
    'The mistake: writing off the price of a car in year one. The fix: a passenger car is capped each year, and the cap is scaled by the business-use percentage.',
    'الخطأ: خصم سعر السيارة كاملاً في السنة الأولى. الصواب: سيارة الركوب لها سقف سنوي، والسقف يُضرب في نسبة الاستخدام التجاري.',
  ],
  'd-listed-property': [
    'The mistake: claiming a car, phone or camera with no written record of use. The fix: listed property needs a log kept as you go; without it the deduction can be refused and past years reversed.',
    'الخطأ: خصم سيارة أو هاتف أو كاميرا بلا سجل مكتوب للاستخدام. الصواب: الممتلكات المدرجة تحتاج سجلاً يُكتب أولاً بأول، وبدونه قد يُرفض الخصم وتُعاد سنوات سابقة.',
  ],
  'd-leasehold': [
    'The mistake: treating a new roof, wiring or heating system as a fit-out. The fix: split the work into improvements to your space and parts of the building itself, which recover far more slowly.',
    'الخطأ: معاملة سقف جديد أو تمديدات كهرباء أو نظام تدفئة كتجهيز للمقر. الصواب: تقسيم العمل بين تحسينات لمساحتك وأجزاء من المبنى نفسه تُسترد ببطء أكبر بكثير.',
  ],
  'd-software-capital': [
    'The mistake: counting your own unpaid hours as a software cost. The fix: only money actually spent is deductible; your time is not a cost you can claim.',
    'الخطأ: احتساب ساعاتك غير المدفوعة كتكلفة برنامج. الصواب: يُخصم المال المصروف فعلاً فقط، ووقتك ليس تكلفة تُطالب بها.',
  ],
  'd-disposal': [
    'The mistake: scrapping a machine and letting its remaining value vanish. The fix: record the date, stop the depreciation and claim what is left as a loss.',
    'الخطأ: إتلاف آلة وترك قيمتها المتبقية تضيع. الصواب: تسجيل التاريخ وإيقاف الاستهلاك وخصم المتبقي كخسارة.',
  ],
  'd-cogs': [
    'The mistake: deducting every purchase as it is bought. The fix: count what is still on the shelf at year end and deduct only the goods that sold.',
    'الخطأ: خصم كل عملية شراء عند الشراء. الصواب: جرد ما بقي على الرف آخر السنة وخصم البضاعة التي بيعت فقط.',
  ],
  'd-materials': [
    'The mistake: expensing a bulk order of materials still sitting in the workshop. The fix: a year-end count of what is unused, and that part waits for next year.',
    'الخطأ: خصم طلبية مواد ما زالت في الورشة. الصواب: جرد ما لم يُستخدم آخر السنة، وهذا الجزء ينتظر السنة التالية.',
  ],
  'd-packaging': [
    'The mistake: claiming boxes and tape bought for stock that has not shipped. The fix: packaging follows the goods; it is deducted in the year the order goes out.',
    'الخطأ: خصم صناديق وأشرطة اشتُريت لبضاعة لم تُشحن. الصواب: التغليف يتبع البضاعة ويُخصم في سنة خروج الطلب.',
  ],
  'd-storage': [
    'The mistake: claiming the garage or a storage unit holding your own things. The fix: the space has to hold business stock or equipment, and the invoice has to say so.',
    'الخطأ: خصم المرآب أو وحدة تخزين تحفظ أغراضك الشخصية. الصواب: المكان يجب أن يحفظ بضاعة أو معدات النشاط، والفاتورة تذكر ذلك.',
  ],
  'd-shrinkage': [
    'The mistake: writing off a large loss with no count behind it. The fix: a dated count, the cause and the value, kept with the stock records.',
    'الخطأ: شطب خسارة كبيرة بلا جرد وراءها. الصواب: جرد بتاريخ وسبب وقيمة، محفوظة مع سجلات المخزون.',
  ],
  'd-freight-in': [
    'The mistake: taking the inbound freight as a running cost while the goods are still in stock. The fix: freight in is part of what the goods cost, and it waits with them.',
    'الخطأ: خصم الشحن الوارد كتكلفة تشغيل والبضاعة ما زالت في المخزون. الصواب: الشحن الوارد جزء من تكلفة البضاعة وينتظر معها.',
  ],
  'd-samples': [
    'The mistake: claiming samples handed to friends or returns that can be sold again. The fix: a business reason and a note of who received what, or it is not a sample.',
    'الخطأ: خصم عينات أُعطيت لأصدقاء أو مرتجعات يمكن بيعها مرة أخرى. الصواب: سبب تجاري وملاحظة لمن أُعطي ماذا، وإلا فليست عينة.',
  ],
  'd-inventory-software': [
    'The mistake: claiming the same system twice, once as stock software and once as admin software. The fix: one line, in one place, all year.',
    'الخطأ: خصم النظام نفسه مرتين، مرة كبرنامج مخزون ومرة كبرنامج إدارة. الصواب: بند واحد في مكان واحد طوال السنة.',
  ],
  'd-state-tax': [
    'The mistake: claiming the federal income tax you owe. The fix: federal income tax is never a business deduction; state and local business taxes are.',
    'الخطأ: خصم ضريبة الدخل الفيدرالية المستحقة عليك. الصواب: ضريبة الدخل الفيدرالية لا تُخصم أبداً، أما ضرائب الولاية والمحلية على النشاط فتُخصم.',
  ],
  'd-property-tax': [
    'The mistake: claiming the whole property tax bill on a home with one work room. The fix: the business percentage of the tax, the same percentage used for the room.',
    'الخطأ: خصم فاتورة ضريبة العقار كاملة عن منزل فيه غرفة عمل. الصواب: نسبة النشاط من الضريبة، وهي النسبة نفسها المستخدمة للغرفة.',
  ],
  'd-sales-tax-paid': [
    'The mistake: deducting the sales tax you collected from customers and sent on. The fix: only tax you paid on your own business purchases counts.',
    'الخطأ: خصم ضريبة المبيعات التي جمعتها من العملاء وأرسلتها. الصواب: تُخصم الضريبة التي دفعتها أنت على مشتريات نشاطك فقط.',
  ],
  'd-tax-penalties': [
    'The mistake: claiming a penalty that came from a personal return. The fix: penalties and interest on business taxes are deductible; the same charges on your own return are not.',
    'الخطأ: خصم غرامة نشأت من إقرارك الشخصي. الصواب: الغرامات والفوائد على ضرائب النشاط تُخصم، أما مثلها على إقرارك الشخصي فلا.',
  ],
  'd-estimate-penalty': [
    'The mistake: claiming the underpayment penalty on your personal estimates as a business cost. The fix: only the business share of what you paid late, and only the business part of the penalty.',
    'الخطأ: خصم غرامة نقص الدفعات المقدرة الشخصية كتكلفة نشاط. الصواب: حصة النشاط فقط مما دفعته متأخراً، وحصة النشاط من الغرامة.',
  ],
  'd-permits': [
    'The mistake: claiming a drivers licence or a personal licence fee. The fix: the permit has to be required for the work you do, and renewed for that work.',
    'الخطأ: خصم رخصة قيادة أو رسم رخصة شخصية. الصواب: التصريح يجب أن يكون مطلوباً للعمل الذي تؤديه ومجدّداً من أجله.',
  ],
  'd-inspection': [
    'The mistake: claiming the inspection of your own car or your flat. The fix: the inspection has to be of a business asset or required for the business to operate.',
    'الخطأ: خصم فحص سيارتك الخاصة أو شقتك. الصواب: الفحص يجب أن يكون لأصل من أصول النشاط أو مطلوباً لمزاولته.',
  ],
  'd-tax-prep': [
    'The mistake: claiming the whole bill for a return that mixes your own and business income. The fix: the business share of the preparation cost, worked out the same way every year.',
    'الخطأ: خصم الفاتورة كاملة عن إقرار يخلط دخلك الشخصي ودخل النشاط. الصواب: حصة النشاط من تكلفة الإعداد، محسوبة بالطريقة نفسها كل سنة.',
  ],
  'd-postage': [
    'The mistake: claiming stamps and mail with no way to tell business from personal. The fix: business mail only, and the tracked receipts kept.',
    'الخطأ: خصم طوابع وبريد بلا تمييز بين العمل والشخصي. الصواب: بريد النشاط وحده، مع حفظ إيصالات الإرسال المتتبع.',
  ],
  'd-scanner': [
    'The mistake: claiming a family printer and scanner as office equipment. The fix: the business share, or a machine bought for the work alone.',
    'الخطأ: خصم طابعة وماسح الأسرة كمعدات مكتب. الصواب: حصة النشاط، أو جهاز اشتُري للعمل وحده.',
  ],
  'd-notary': [
    'The mistake: claiming a passport, a personal deed or a family document. The fix: the document has to be part of running or defending the business.',
    'الخطأ: خصم جواز سفر أو عقد شخصي أو وثيقة عائلية. الصواب: الوثيقة يجب أن تكون جزءاً من إدارة النشاط أو الدفاع عنه.',
  ],
  'd-bank-box': [
    'The mistake: claiming a box that holds personal papers, then claiming the same documents again as records storage. The fix: business papers in one place, claimed once.',
    'الخطأ: خصم صندوق يحفظ أوراقاً شخصية ثم خصم الوثائق نفسها كحفظ سجلات. الصواب: أوراق النشاط في مكان واحد وتُخصم مرة واحدة.',
  ],
  'd-subscriptions-press': [
    'The mistake: claiming general news, sport and entertainment subscriptions. The fix: the publication or reference has to be tied to the trade you are in.',
    'الخطأ: خصم اشتراكات أخبار ورياضة وترفيه عامة. الصواب: المطبوع أو المرجع يجب أن يتصل بالمهنة التي تعمل فيها.',
  ],
  'd-bookkeeping': [
    'The mistake: claiming a bookkeeper hired to repair old personal years. The fix: the current business books, and the share of the work that is business.',
    'الخطأ: خصم محاسب استُؤجر لتصحيح سنوات شخصية قديمة. الصواب: دفاتر النشاط الحالية، وحصة العمل التي تخص النشاط.',
  ],
  'd-archive': [
    'The mistake: claiming storage for records kept in a room you already claim as a home office. The fix: only money actually paid out, and not the same space twice.',
    'الخطأ: خصم تخزين سجلات في غرفة تُخصم أصلاً كمكتب منزلي. الصواب: المال المدفوع فعلاً فقط، وليس المساحة نفسها مرتين.',
  ],
  'd-admin-software': [
    'The mistake: claiming the same tool twice, here and under software and tools. The fix: one line for each tool, and keep it there all year.',
    'الخطأ: خصم الأداة نفسها مرتين، هنا وتحت البرامج والأدوات. الصواب: بند واحد لكل أداة يبقى فيه طوال السنة.',
  ],
  'd-platform-fee': [
    'The mistake: reporting net revenue and then deducting the cut again. The fix: gross sales as income, the platform cut once as a cost.',
    'الخطأ: إثبات صافي الإيراد ثم خصم حصة المنصة مرة أخرى. الصواب: إجمالي المبيعات كدخل، وحصة المنصة مرة واحدة كتكلفة.',
  ],
  'd-licences-digital': [
    'The mistake: claiming a font or photo licence that only covers personal use. The fix: a licence that names business use, with the invoice showing which licence.',
    'الخطأ: خصم ترخيص خط أو صورة يغطي الاستخدام الشخصي وحده. الصواب: ترخيص يذكر الاستخدام التجاري، وفاتورة تبيّن أي ترخيص.',
  ],
  'd-course-platform': [
    'The mistake: treating the platform fee as a loss on the course revenue it carries. The fix: the fee is a cost in the month it is charged, the course income stays income.',
    'الخطأ: معاملة رسم المنصة كخسارة على إيراد الدورة. الصواب: الرسم تكلفة في الشهر الذي يُحصّل فيه، وإيراد الدورة يبقى إيراداً.',
  ],
  'd-stock-assets': [
    'The mistake: claiming assets first used in a personal project. The fix: business use from the start, or the business share of the licence.',
    'الخطأ: خصم أصول استُخدمت أول مرة في مشروع شخصي. الصواب: استخدام تجاري من البداية، أو حصة النشاط من الترخيص.',
  ],
  'd-website-commerce': [
    'The mistake: claiming the payment processor fee twice, once here and once as a bank charge. The fix: each fee on one line, matched to the statement.',
    'الخطأ: خصم رسوم معالج الدفع مرتين، هنا ومرة كرسم بنكي. الصواب: كل رسم في بند واحد مطابقاً للكشف.',
  ],
  'd-email-marketing': [
    'The mistake: claiming a newsletter tool that mails your personal list. The fix: the list has to be customers or prospects of the business.',
    'الخطأ: خصم أداة بريد ترسل إلى قائمتك الشخصية. الصواب: القائمة يجب أن تكون عملاء النشاط أو مهتمين به.',
  ],
  'd-digital-delivery': [
    'The mistake: claiming hosting for personal photos and files. The fix: the space holding files you deliver to customers, and the share you actually use for that.',
    'الخطأ: خصم استضافة لصور وملفات شخصية. الصواب: المساحة التي تحفظ ملفات تسلّمها للعملاء، وحصتها المستخدمة فعلاً لذلك.',
  ],
  'd-affiliate': [
    'The mistake: paying affiliates with no record of who was paid and for what. The fix: a form from each payee before the first payment, and a 1099-NEC once they pass 600 in a year.',
    'الخطأ: دفع عمولات بلا سجل لمن دُفع وبأي مقابل. الصواب: نموذج من كل مستفيد قبل أول دفعة، ونموذج 1099 إذا تجاوز 600 في السنة.',
  ],
  'd-app-development': [
    'The mistake: expensing a whole build that will earn for years, or claiming hours you never paid. The fix: money spent only, and a build with lasting value spread over its life.',
    'الخطأ: خصم بناء كامل سيعمل لسنوات، أو احتساب ساعات لم تدفع عنها. الصواب: المال المصروف فقط، والبناء ذو القيمة الممتدة يُوزع على عمره.',
  ],
  'd-marketplace-ads': [
    'The mistake: counting the same sale twice, once through the ads and once through the marketplace cut. The fix: ads on one line, the cut on another, each once.',
    'الخطأ: احتساب البيع نفسه مرتين، مرة عبر الإعلان ومرة عبر حصة المنصة. الصواب: الإعلان في بند والحصة في بند آخر، كل منهما مرة.',
  ],
  'd-postage-out': [
    'The mistake: claiming every stamp and label bought, personal mail included. The fix: labels and postage for orders that went out, with the shipping log behind them.',
    'الخطأ: خصم كل طابع وملصق اشتُري، ومنه البريد الشخصي. الصواب: ملصقات وبريد الطلبات التي خرجت، وسجل الشحن وراءها.',
  ],
  'd-courier': [
    'The mistake: putting inbound freight on the same line as deliveries to customers. The fix: freight in belongs to the goods; freight out is a cost of selling.',
    'الخطأ: وضع الشحن الوارد في بند التوصيل للعملاء. الصواب: الشحن الوارد يخص البضاعة، والشحن الصادر تكلفة بيع.',
  ],
  'd-shipping-supplies': [
    'The mistake: claiming boxes and tape bought for a house move. The fix: stock bought for orders, counted as it is used.',
    'الخطأ: خصم صناديق وأشرطة اشتُريت لنقل منزل. الصواب: مخزون اشتُري للطلبات ويُحتسب عند استخدامه.',
  ],
  'd-returns': [
    'The mistake: reducing the sale and also claiming the refund as an expense. The fix: one treatment all year, and the refund note kept with the order.',
    'الخطأ: تخفيض البيع وخصم المبلغ المرتجع كمصروف في الوقت نفسه. الصواب: معالجة واحدة طوال السنة، وإشعار الإرجاع محفوظ مع الطلب.',
  ],
  'd-shipping-insurance': [
    'The mistake: claiming the premium and the payout for the same lost parcel. The fix: the payout reduces the loss; the premium stays a cost.',
    'الخطأ: خصم القسط والتعويض عن الشحنة المفقودة نفسها. الصواب: التعويض يخفض الخسارة، والقسط يبقى تكلفة.',
  ],
  'd-fulfilment': [
    'The mistake: claiming the fulfilment fee and the labels for the same parcel. The fix: one line per parcel, whichever way it was packed.',
    'الخطأ: خصم رسم التنفيذ والملصقات للشحنة نفسها. الصواب: بند واحد لكل شحنة، أياً كانت طريقة تغليفها.',
  ],
  'd-local-delivery': [
    'The mistake: claiming mileage for the same delivery trip twice, or mileage plus a courier fee for one run. The fix: one method per trip, recorded the day it happens.',
    'الخطأ: خصم مسافة الرحلة نفسها مرتين، أو المسافة مع رسم مندوب لرحلة واحدة. الصواب: طريقة واحدة لكل رحلة تُسجل يوم حدوثها.',
  ],
  'd-pallet': [
    'The mistake: claiming pallets you billed to the customer as your own cost. The fix: if the customer paid for it, it is not your expense.',
    'الخطأ: خصم طبليات حمّلتها على العميل كتكلفة عليك. الصواب: ما دفعه العميل ليس مصروفاً عليك.',
  ],
};
