/// The mistake people make on each of the most-used deductions, and the fix.
/// Keyed by deduction id; every line is authored, not generated.
const Map<String, List<String>> deductionMistakes = {
  'd-live-interpreter': [
    'The mistake: counting the entire language-services bill. The fix: separate business sessions from personal sessions.',
    'الخطأ: احتساب فاتورة خدمات اللغة كلها. الصواب: افصل جلسات العمل عن الجلسات الشخصية.',
  ],
  'd-market-booth-rent': [
    'The mistake: recording the total payment as rent. The fix: leave the refundable deposit separate and keep the event invoice.',
    'الخطأ: تسجيل المبلغ المدفوع كله كإيجار. الصواب: افصل التأمين القابل للرد واحفظ فاتورة المعرض.',
  ],
  'd-demo-captioning': [
    'The mistake: treating a whole creative bundle as captioning. The fix: keep separate prices and verify which amounts are current expenses.',
    'الخطأ: اعتبار حزمة إنتاج كاملة رسوم ترجمة نصية. الصواب: افصل الأسعار وتحقّق مما يُعدّ مصروفًا للسنة الحالية.',
  ],
  'd-test-equipment-rental': [
    'The mistake: treating purchase installments as rent. The fix: read the ownership terms before classifying the payments.',
    'الخطأ: تسجيل أقساط الشراء كأجرة. الصواب: راجع بنود الملكية قبل تصنيف المدفوعات.',
  ],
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
  'd-permits': [
    'The mistake: claiming a drivers license or a personal license fee. The fix: the permit has to be required for the work you do, and renewed for that work.',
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
    'الخطأ: خصم محاسب استُؤجر لتصحيح سنوات شخصية قديمة. الصواب: دفاتر النشاط الحالية، وحصة النشاط التي تخص النشاط.',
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
  'd-licenses-digital': [
    'The mistake: claiming a font or photo license that only covers personal use. The fix: a license that names business use, with the invoice showing which license.',
    'الخطأ: خصم ترخيص خط أو صورة يغطي الاستخدام الشخصي وحده. الصواب: ترخيص يذكر الاستخدام التجاري، وفاتورة تبيّن أي ترخيص.',
  ],
  'd-course-platform': [
    'The mistake: treating the platform fee as a loss on the course revenue it carries. The fix: the fee is a cost in the month it is charged, the course income stays income.',
    'الخطأ: معاملة رسم المنصة كخسارة على إيراد الدورة. الصواب: الرسم تكلفة في الشهر الذي يُحصّل فيه، وإيراد الدورة يبقى إيراداً.',
  ],
  'd-stock-assets': [
    'The mistake: claiming assets first used in a personal project. The fix: business use from the start, or the business share of the license.',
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
    'The mistake: paying affiliates without tracking how they were paid. The fix: keep payee and payment records and check the correct-year IRS 1099-NEC instructions.',
    'الخطأ: دفع عمولات من دون تسجيل المستفيدين وطريقة الدفع. الصواب: احتفظ بسجل المستفيدين وراجع تعليمات مصلحة الضرائب لنموذج 1099 للسنة الصحيحة.',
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
  'd-parking': [
    'The mistake: claiming a parking ticket. The fix: parking at a client and tolls on a business trip are deductible; a fine is not, in any country.',
    'الخطأ: خصم مخالفة وقوف. الصواب: مواقف العميل والرسوم في رحلة عمل تُخصم، أما الغرامة فلا، في أي بلد.',
  ],
  'd-vehicle-interest': [
    'The mistake: claiming interest on a car loan while using the standard rate. The fix: the rate already covers financing; interest is only for actual costs.',
    'الخطأ: خصم فوائد قرض السيارة مع استخدام السعر المعتمد. الصواب: السعر يغطي التمويل، والفائدة للطريقة الفعلية وحدها.',
  ],
  'd-vehicle-repairs': [
    'The mistake: claiming every repair on a car that is half personal. The fix: the business percentage, and no repair receipt if you use the standard rate.',
    'الخطأ: خصم كل إصلاح لسيارة نصف استخدامها شخصي. الصواب: نسبة النشاط، ولا إيصال إصلاح إذا استخدمت السعر المعتمد.',
  ],
  'd-vehicle-insurance': [
    'The mistake: claiming the full policy on a car the family drives. The fix: split by miles driven for work, and keep the mileage log that proves the split.',
    'الخطأ: خصم الوثيقة كاملة لسيارة تقودها الأسرة. الصواب: التقسيم بأميال العمل، مع سجل يثبت التقسيم.',
  ],
  'd-internet': [
    'The mistake: claiming the whole home connection. The fix: the business share, estimated from the hours and the devices, written down once.',
    'الخطأ: خصم اتصال المنزل كاملاً. الصواب: حصة النشاط مقدّرة بالساعات والأجهزة، ومكتوبة مرة واحدة.',
  ],
  'd-utilities': [
    'The mistake: claiming power and water with no home office. The fix: a share needs a room used regularly and only for work, or the simplified method instead.',
    'الخطأ: خصم الكهرباء والماء بلا مكتب منزلي. الصواب: الحصة تحتاج غرفة تُستخدم بانتظام وللعمل وحده، أو الطريقة المبسطة بدلاً منها.',
  ],
  'd-home-repairs': [
    'The mistake: claiming a new roof as a home office repair. The fix: only the work room share of repairs to the home; the roof is part of the building.',
    'الخطأ: خصم سقف جديد كإصلاح مكتب منزلي. الصواب: حصة غرفة العمل من إصلاحات المنزل فقط، والسقف جزء من المبنى.',
  ],
  'd-furniture': [
    'The mistake: expensing a desk and chair used by the household. The fix: the business share, and items over your de minimis limit are depreciated instead.',
    'الخطأ: خصم مكتب وكرسي يستخدمه البيت. الصواب: حصة النشاط، والبنود فوق حدك البسيط تُستهلك بدل ذلك.',
  ],
  'd-tools': [
    'The mistake: claiming a tool bought for a hobby you sometimes bill. The fix: a tool used in the work, with the job it was bought for noted on the receipt.',
    'الخطأ: خصم أداة اشتُريت لهواية تُفوتر أحياناً. الصواب: أداة تُستخدم في العمل، مع ذكر المشروع على الإيصال.',
  ],
  'd-supplies': [
    'The mistake: claiming a household shop as office supplies. The fix: a list of what was bought for the work, and the business share of anything mixed.',
    'الخطأ: خصم مشتريات البيت كلوازم مكتب. الصواب: قائمة بما اشتُري للعمل، وحصة النشاط من أي شيء مختلط.',
  ],
  'd-equipment-repairs': [
    'The mistake: claiming a repair that also upgrades the machine. The fix: a repair restores it, an upgrade adds value and is depreciated.',
    'الخطأ: خصم إصلاح يطوّر الآلة أيضاً. الصواب: الإصلاح يعيدها كما كانت، والتطوير يضيف قيمة ويُستهلك.',
  ],
  'd-cloud': [
    'The mistake: claiming a personal photo plan as business storage. The fix: the plan that holds client files, or the business share of a mixed one.',
    'الخطأ: خصم خطة صور شخصية كتخزين للنشاط. الصواب: الخطة التي تحفظ ملفات العملاء، أو حصة النشاط من خطة مختلطة.',
  ],
  'd-accounting-software': [
    'The mistake: claiming the software in the year you paid for three years up front. The fix: spread the prepayment over the years it covers.',
    'الخطأ: خصم البرنامج كاملاً في سنة دفع ثلاث سنوات مقدماً. الصواب: توزيع الدفعة على السنوات التي تغطيها.',
  ],
  'd-hosting': [
    'The mistake: claiming hosting for a site that earns nothing and sells nothing. The fix: a site with a business purpose, or the share that does the selling.',
    'الخطأ: خصم استضافة موقع لا يبيع ولا يدرّ شيئاً. الصواب: موقع له غرض تجاري، أو الحصة التي تبيع فعلاً.',
  ],
  'd-security': [
    'The mistake: claiming a password manager used for the whole family. The fix: the business seats only, and the invoice that shows how many.',
    'الخطأ: خصم مدير كلمات مرور تستخدمه الأسرة. الصواب: مقاعد النشاط فقط، وفاتورة تبيّن عددها.',
  ],
  'd-ads': [
    'The mistake: claiming an ad you ran for a side project that is not the business. The fix: the campaign has to promote what the business sells, and the invoice should say which.',
    'الخطأ: خصم إعلان لمشروع جانبي ليس النشاط. الصواب: الحملة تروج لما يبيعه النشاط، والفاتورة تذكر أي حملة.',
  ],
  'd-website': [
    'The mistake: expensing a rebuild that will last three years. The fix: a rebuild with lasting value is spread; a text change is this year.',
    'الخطأ: خصم إعادة بناء ستبقى ثلاث سنوات كاملة. الصواب: إعادة البناء ذات القيمة الممتدة تُوزع، وتعديل النص لهذه السنة.',
  ],
  'd-print': [
    'The mistake: claiming signage for a car you also drive personally. The fix: the business share of the wrap, and the proof that it carries the business name.',
    'الخطأ: خصم تغليف سيارة تقودها شخصياً أيضاً. الصواب: حصة النشاط من التغليف، وإثبات أنه يحمل اسم النشاط.',
  ],
  'd-promo': [
    'The mistake: claiming pens and shirts you kept. The fix: items given to customers, with the quantity and the event noted.',
    'الخطأ: خصم أقلام وقمصان احتفظت بها. الصواب: بنود أُعطيت للعملاء، مع الكمية والمناسبة.',
  ],
  'd-content': [
    'The mistake: claiming a photoshoot of the family. The fix: images used to sell the business, and the brief that says what they were for.',
    'الخطأ: خصم جلسة تصوير للأسرة. الصواب: صور تُستخدم لبيع النشاط، وموجز يذكر الغرض منها.',
  ],
  'd-accountant': [
    'The mistake: claiming the whole bill for a return that mixes personal and business. The fix: the business share of the preparation.',
    'الخطأ: خصم الفاتورة كاملة عن إقرار يخلط الشخصي والنشاط. الصواب: حصة النشاط من تكلفة الإعداد.',
  ],
  'd-lawyer': [
    'The mistake: claiming a personal matter that mentions the business. The fix: the work has to be about the business, and the invoice has to describe it.',
    'الخطأ: خصم مسألة شخصية تُذكر فيها الشركة. الصواب: العمل يجب أن يكون عن النشاط، والفاتورة تصفه.',
  ],
  'd-consultant': [
    'The mistake: claiming coaching with no record of what was delivered. The fix: the scope and the dates, so the fee is tied to the work.',
    'الخطأ: خصم تدريب بلا سجل لما قُدّم. الصواب: النطاق والتواريخ، ليرتبط الأجر بالعمل.',
  ],
  'd-memberships': [
    'The mistake: claiming a club membership for the gym and the lunches. The fix: a professional body tied to the trade; social clubs are not a business cost.',
    'الخطأ: خصم عضوية نادٍ للرياضة والغداء. الصواب: هيئة مهنية مرتبطة بالمهنة، أما النوادي الاجتماعية فليست تكلفة نشاط.',
  ],
  'd-licenses': [
    'The mistake: claiming every license the household holds. The fix: the permits required for the work, renewed for the work.',
    'الخطأ: خصم كل رخصة في البيت. الصواب: التصاريح المطلوبة للعمل، والمجددة من أجله.',
  ],
  'd-flights': [
    'The mistake: claiming a flight for a trip that was mostly holiday. The fix: the business days of the trip, and the personal part taken out before you add.',
    'الخطأ: خصم رحلة كان معظمها عطلة. الصواب: أيام العمل من الرحلة، واستبعاد الجزء الشخصي قبل الجمع.',
  ],
  'd-local-transport': [
    'The mistake: claiming taxis with no destination on the receipt. The fix: the trip and the client on each one, or the app record that shows both.',
    'الخطأ: خصم رحلات بلا وجهة على الإيصال. الصواب: الرحلة والعميل على كل إيصال، أو سجل التطبيق الذي يبيّن الاثنين.',
  ],
  'd-conference': [
    'The mistake: claiming the ticket and not the days. The fix: the ticket, the travel and the nights, with the sessions you attended noted.',
    'الخطأ: خصم التذكرة وحدها دون الأيام. الصواب: التذكرة والسفر والليالي، مع ذكر الجلسات التي حضرتها.',
  ],
  'd-travel-meals': [
    'The mistake: claiming three restaurant meals a day at home. The fix: meals while away overnight for work, at 50 percent, with the trip behind them.',
    'الخطأ: خصم ثلاث وجبات مطعم يومياً في بلدك. الصواب: وجبات السفر بمناسبة عمل مع مبيت، بنسبة 50 بالمئة، ورحلة وراءها.',
  ],
  'd-team-meals': [
    'The mistake: claiming the weekly team lunch as a meeting. The fix: a meal with a business purpose and the people named; routine lunches are a benefit.',
    'الخطأ: خصم غداء الفريق الأسبوعي كاجتماع. الصواب: وجبة بغرض تجاري وأسماء مذكورة، أما الغداء المعتاد فميزة عمالية.',
  ],
  'd-office-refreshments': [
    'The mistake: claiming coffee and snacks as a client cost. The fix: office refreshments are for staff and visitors, at 50 percent, and not entertainment.',
    'الخطأ: خصم القهوة والوجبات الخفيفة كتكلفة عملاء. الصواب: ضيافة المكتب للموظفين والزوار بنسبة 50 بالمئة، وليست ترفيهاً.',
  ],
  'd-event-catering': [
    'The mistake: claiming a party with no business reason. The fix: the event, the guests and the purpose, kept with the invoice.',
    'الخطأ: خصم حفلة بلا سبب تجاري. الصواب: المناسبة والمدعوون والغرض، محفوظة مع الفاتورة.',
  ],
  'd-course': [
    'The mistake: claiming a course that qualifies you for a new trade. The fix: education that keeps or improves the trade you already work in.',
    'الخطأ: خصم دورة تؤهلك لمهنة جديدة. الصواب: تعليم يحفظ مهنتك الحالية أو يحسّنها.',
  ],
  'd-books': [
    'The mistake: claiming novels and general news. The fix: books and subscriptions tied to the trade, with the subject noted.',
    'الخطأ: خصم روايات وأخبار عامة. الصواب: كتب واشتراكات مرتبطة بالمهنة، مع ذكر الموضوع.',
  ],
  'd-certification': [
    'The mistake: claiming a certificate you did not finish. The fix: the exam and the renewal you paid for, in the year you paid.',
    'الخطأ: خصم شهادة لم تُكملها. الصواب: الاختبار والتجديد الذي دفعته، في سنة الدفع.',
  ],
  'd-coaching': [
    'The mistake: claiming coaching for a business that never traded. The fix: coaching for the business you run, and the start-up rules apply before you open.',
    'الخطأ: خصم تدريب لنشاط لم يبدأ. الصواب: تدريب لنشاط قائم، وقواعد التأسيس تُطبق قبل الافتتاح.',
  ],
  'd-indemnity': [
    'The mistake: claiming cover for a trade you no longer practice. The fix: the policy that covers the work you do this year, with the certificate.',
    'الخطأ: خصم وثيقة لمهنة لم تعد تعمل فيها. الصواب: الوثيقة التي تغطي عمل هذه السنة، مع الشهادة.',
  ],
  'd-property-insurance': [
    'The mistake: claiming home contents as business property. The fix: the business share, and the equipment list behind the figure.',
    'الخطأ: خصم محتويات المنزل كأصول للنشاط. الصواب: حصة النشاط، وقائمة المعدات وراء الرقم.',
  ],
  'd-cyber': [
    'The mistake: claiming cover you were told you needed but never read. The fix: the policy that names the business and the risks it actually covers.',
    'الخطأ: خصم وثيقة قيل إنك تحتاجها ولم تقرأها. الصواب: وثيقة تذكر النشاط والأخطار التي تغطيها فعلاً.',
  ],
  'd-solo401k': [
    'The mistake: opening the plan in January for the year before. The fix: the plan must exist by 31 December; the money can go in later.',
    'الخطأ: فتح الخطة في يناير عن السنة الماضية. الصواب: الخطة يجب أن تُنشأ قبل 31 ديسمبر، والمال يمكن إيداعه لاحقاً.',
  ],
  'd-health-premiums': [
    'The mistake: claiming premiums for months the business made no profit. The fix: the self-employed health deduction stops at the profit the business earned.',
    'الخطأ: خصم أقساط أشهر لم يربح فيها النشاط. الصواب: خصم التأمين الصحي لصاحب النشاط يقف عند ربح النشاط.',
  ],
  'd-hsa': [
    'The mistake: claiming a contribution above the year limit. The fix: the published limit for the year and the type of cover, with the excess taken out.',
    'الخطأ: خصم مساهمة فوق حد السنة. الصواب: الحد المنشور للسنة ونوع التغطية، مع سحب الزائد.',
  ],
  'd-bank-fees': [
    'The mistake: claiming fees on a personal account used for the business. The fix: a business account, and its own fee statement.',
    'الخطأ: خصم رسوم حساب شخصي يُستخدم للنشاط. الصواب: حساب للنشاط، وكشف رسومه.',
  ],
  'd-processing': [
    'The mistake: claiming the processor fee and the bank charge for the same payment. The fix: each fee once, matched to the statement.',
    'الخطأ: خصم رسم المعالج ورسم البنك عن الدفعة نفسها. الصواب: كل رسم مرة واحدة مطابقاً للكشف.',
  ],
  'd-loan-interest': [
    'The mistake: claiming interest on money borrowed for a personal purchase. The fix: only the business share of the interest, and the loan agreement that shows it.',
    'الخطأ: خصم فائدة قرض لشراء شخصي. الصواب: حصة النشاط من الفائدة فقط، واتفاقية القرض تبيّنها.',
  ],
  'd-startup-costs': [
    'The mistake: claiming everything spent before opening as one deduction. The fix: up to 5,000 in year one, the rest over 180 months.',
    'الخطأ: خصم كل ما أُنفق قبل الافتتاح في بند واحد. الصواب: حتى 5,000 في السنة الأولى، والباقي على 180 شهراً.',
  ],
  'd-registration': [
    'The mistake: claiming the registration fee twice, as a start-up cost and as a license. The fix: one line, in the year it was paid.',
    'الخطأ: خصم رسم التسجيل مرتين، كتكلفة تأسيس وكترخيص. الصواب: بند واحد في سنة دفعه.',
  ],
  'd-branding': [
    'The mistake: claiming a logo you never used. The fix: the brand work that went into the business, and the invoice for it.',
    'الخطأ: خصم شعار لم تستخدمه. الصواب: عمل العلامة الذي دخل النشاط، وفاتورته.',
  ],
  'd-legal-setup': [
    'The mistake: claiming the legal cost of a company that never traded. The fix: the set-up of the entity you actually run.',
    'الخطأ: خصم تكلفة تأسيس شركة لم تعمل. الصواب: تأسيس الكيان الذي تديره فعلاً.',
  ],
  'd-agency': [
    'The mistake: claiming a retainer for months with no work delivered. The fix: the retainer and what it bought, with the dates.',
    'الخطأ: خصم اشتراك أشهر بلا عمل مُنجز. الصواب: الاشتراك وما اشتراه، مع التواريخ.',
  ],
  'd-assistant': [
    'The mistake: claiming an assistant who worked on your personal life. The fix: the hours and tasks that were for the business.',
    'الخطأ: خصم مساعد عمل في حياتك الشخصية. الصواب: الساعات والمهام التي كانت للنشاط.',
  ],
  'd-commissions': [
    'The mistake: paying a referral fee with no record of the deal. The fix: who referred whom, and the invoice that ties the fee to the sale.',
    'الخطأ: دفع عمولة إحالة بلا سجل للصفقة. الصواب: من أحال من، وفاتورة تربط العمولة بالبيع.',
  ],
  'd-premises-rent': [
    'The mistake: claiming rent for a space you also live in. The fix: the business share of the rent, and the same percentage as the work space.',
    'الخطأ: خصم إيجار مكان تسكن فيه أيضاً. الصواب: حصة النشاط من الإيجار، بالنسبة نفسها المستخدمة لمساحة العمل.',
  ],
  'd-premises-utilities': [
    'The mistake: claiming the utilities of the whole building. The fix: the metered business share, or a written split if the meter is shared.',
    'الخطأ: خصم مرافق المبنى كله. الصواب: حصة النشاط المقاسة، أو تقسيم مكتوب إن كان العداد مشتركاً.',
  ],
  'd-premises-cleaning': [
    'The mistake: claiming cleaning for a space that is closed. The fix: cleaning of the space you use, in the months you use it.',
    'الخطأ: خصم تنظيف مساحة مغلقة. الصواب: تنظيف المساحة التي تستخدمها، في الأشهر التي تستخدمها فيها.',
  ],
  'd-premises-repairs': [
    'The mistake: claiming a fit-out as a repair. The fix: repairs keep the space as it was; improvements add value and are spread.',
    'الخطأ: خصم تجهيز كإصلاح. الصواب: الإصلاح يحفظ المساحة كما كانت، والتحسين يضيف قيمة ويُوزع.',
  ],
  'd-payroll-wages': [
    'The mistake: claiming wages paid in cash with no record. The fix: a payroll record for every payment, whatever the method.',
    'الخطأ: خصم أجور دفعت نقداً بلا سجل. الصواب: سجل رواتب لكل دفعة، أياً كانت الطريقة.',
  ],
  'd-payroll-taxes': [
    'The mistake: claiming only the employee share. The fix: the employer share is a separate cost, and it goes on its own line.',
    'الخطأ: خصم حصة الموظف وحدها. الصواب: حصة صاحب العمل تكلفة منفصلة، وتُسجل في بندها.',
  ],
  'd-payroll-pension': [
    'The mistake: claiming a contribution paid after the deadline. The fix: the contribution has to be paid by the deadline for the year it belongs to.',
    'الخطأ: خصم مساهمة دُفعت بعد الموعد. الصواب: المساهمة تُدفع قبل الموعد النهائي للسنة التي تخصها.',
  ],
  'd-payroll-recruitment': [
    'The mistake: claiming a recruitment fee for a role you never filled. The fix: the hire that happened, with the invoice and the start date.',
    'الخطأ: خصم رسم توظيف لوظيفة لم تُشغل. الصواب: التعيين الذي حدث، مع الفاتورة وتاريخ البدء.',
  ],
  'd-merchant-fees': [
    'The mistake: claiming card fees on personal sales. The fix: the fees on business takings, matched to the merchant statement.',
    'الخطأ: خصم رسوم بطاقات على مبيعات شخصية. الصواب: الرسوم على إيرادات النشاط، مطابقة لكشف المزود.',
  ],
  'd-domain-hosting': [
    'The mistake: claiming ten domains you parked and never used. The fix: the domains that point at the business, and the ones that do not are not a cost.',
    'الخطأ: خصم عشرة نطاقات محفوظة لم تُستخدم. الصواب: النطاقات التي تشير إلى النشاط، وما لا يشير إليه ليس تكلفة.',
  ],
  'd-small-tools': [
    'The mistake: claiming every small purchase without a list. The fix: a monthly list of consumables used on the work, and the business share of any mixed buy.',
    'الخطأ: خصم كل مشترى صغير بلا قائمة. الصواب: قائمة شهرية بالمستهلكات المستخدمة في العمل، وحصة النشاط من أي شراء مختلط.',
  ],
  'd-home-utilities': [
    'The mistake: claiming the home share twice, here and under the home office. The fix: one line for the room share, and the same percentage everywhere.',
    'الخطأ: خصم حصة المنزل مرتين، هنا وتحت المكتب المنزلي. الصواب: بند واحد لحصة الغرفة، والنسبة نفسها في كل مكان.',
  ],
  'd-travel-lodging': [
    'The mistake: claiming a suite for a two-day trip. The fix: a room that is ordinary and necessary, and the personal nights taken out.',
    'الخطأ: خصم جناح لرحلة يومين. الصواب: غرفة عادية وضرورية، واستبعاد الليالي الشخصية.',
  ],
  'd-payment-fees': [
    'The mistake: claiming the fee twice, once here and once as a bank charge. The fix: one line, matched to the statement that charged it.',
    'الخطأ: خصم الرسم مرتين، هنا ومرة كرسم بنكي. الصواب: بند واحد مطابق للكشف الذي حصّله.',
  ],
  'd-liability': [
    'The mistake: claiming cover for work you did not do. The fix: the policy that matches the work of this year, with the certificate in the folder.',
    'الخطأ: خصم تغطية لعمل لم تؤده. الصواب: وثيقة تطابق عمل هذه السنة، وشهادتها في الملف.',
  ],
  'd-startup-legal': [
    'The mistake: claiming filing fees for a company that never traded. The fix: the filing of the entity that is running, in the year it was paid.',
    'الخطأ: خصم رسوم تسجيل شركة لم تعمل. الصواب: تسجيل الكيان القائم، في سنة دفع الرسوم.',
  ],
  'd-gift-client': [
    'The mistake: claiming a gift above the limit. The fix: 25 dollars per person per year, counted across every gift to that person.',
    'الخطأ: خصم هدية فوق الحد. الصواب: 25 دولاراً للشخص في السنة، محسوبة على كل هدية له.',
  ],
  'd-gift-promo': [
    'The mistake: claiming branded items kept by the team. The fix: items given to customers, and the business name printed on them.',
    'الخطأ: خصم بنود تحمل علامتك احتفظ بها الفريق. الصواب: بنود أُعطيت للعملاء، واسم النشاط مطبوع عليها.',
  ],
  'd-vehicle-lease': [
    'The mistake: claiming lease payments and the standard rate together. The fix: actual costs for a leased car, or the rate for the whole lease, never both.',
    'الخطأ: خصم أقساط الإيجار والسعر المعتمد معاً. الصواب: التكاليف الفعلية للسيارة المستأجرة أو السعر طوال الإيجار، لا الاثنان.',
  ],
  'd-vehicle-registration': [
    'The mistake: claiming the registration of a car used mostly personally. The fix: use the business share of eligible registration fees and keep fines and late penalties out.',
    'الخطأ: خصم تسجيل سيارة معظم استخدامها شخصي. الصواب: حصة النشاط من رسوم التسجيل المؤهلة فقط، دون الغرامات.',
  ],
  'd-equipment-rental': [
    'The mistake: claiming a long rental that ends in ownership as a rent. The fix: that is a purchase and is depreciated, not expensed.',
    'الخطأ: خصم إيجار طويل ينتهي بالتملك كإيجار. الصواب: ذلك شراء يُستهلك ولا يُحمّل كمصروف.',
  ],
  'd-trade-show': [
    'The mistake: claiming the booth and the family trip around it. The fix: the booth, the travel days that were business, and the personal days taken out.',
    'الخطأ: خصم الجناح ورحلة الأسرة حوله. الصواب: الجناح وأيام السفر التجارية، واستبعاد الأيام الشخصية.',
  ],
  'd-influencer': [
    'The mistake: claiming a post with no evidence it ran. The fix: the post, the date, the reach, and the invoice from the creator.',
    'الخطأ: خصم منشور بلا دليل على نشره. الصواب: المنشور وتاريخه ووصوله وفاتورة صانع المحتوى.',
  ],
  'd-per-diem': [
    'The mistake: claiming the per diem and the receipts for the same meals. The fix: one method for the trip, not both.',
    'الخطأ: خصم البدل اليومي وإيصالات الوجبات نفسها. الصواب: طريقة واحدة للرحلة، لا الاثنتان.',
  ],
  'd-business-visa': [
    'The mistake: claiming a visa for a holiday. The fix: the visa and documents needed for business travel, with the trip behind them.',
    'الخطأ: خصم تأشيرة لعطلة. الصواب: التأشيرة والوثائق اللازمة لسفر العمل، ورحلة وراءها.',
  ],
  'd-staff-training': [
    'The mistake: claiming training that is really a perk. The fix: training the job needs, with the course outline in the folder.',
    'الخطأ: خصم تدريب هو في الحقيقة ميزة. الصواب: تدريب يحتاجه العمل، ومنهج الدورة في الملف.',
  ],
  'd-staff-bonus': [
    'The mistake: claiming a bonus paid in cash with no payroll record. The fix: the bonus goes through payroll like the wage.',
    'الخطأ: خصم مكافأة دفعت نقداً بلا سجل رواتب. الصواب: المكافأة تمر بالرواتب مثل الأجر.',
  ],
  'd-line-of-credit': [
    'The mistake: claiming interest on a credit line used for personal spending. The fix: the business share of the interest, and the statements that show it.',
    'الخطأ: خصم فائدة خط ائتمان استُخدم لإنفاق شخصي. الصواب: حصة النشاط من الفائدة، والكشوف التي تبيّنها.',
  ],
  'd-overhead-insurance': [
    'The mistake: claiming cover for fixed costs you no longer carry. The fix: the policy that matches this year costs, and the certificate.',
    'الخطأ: خصم تغطية لتكاليف ثابتة لم تعد قائمة. الصواب: وثيقة تطابق تكاليف هذه السنة، وشهادتها.',
  ],
  'd-security-systems': [
    'The mistake: claiming cameras for a home that is not the premises. The fix: cameras and locks at the business address, or the business share of a mixed system.',
    'الخطأ: خصم كاميرات لمنزل ليس مقر العمل. الصواب: كاميرات وأقفال في عنوان النشاط، أو حصة النشاط من نظام مختلط.',
  ],
  'd-signage': [
    'The mistake: claiming a sign for a shop that closed. The fix: signage at the premises you trade from this year.',
    'الخطأ: خصم لافتة لمتجر أُغلق. الصواب: لافتات في المقر الذي تعمل فيه هذه السنة.',
  ],
  'd-appraisal': [
    'The mistake: claiming a valuation for a sale that never happened. The fix: the appraisal that was needed for the business decision, and the report it produced.',
    'الخطأ: خصم تقييم لبيع لم يحدث. الصواب: التقييم الذي احتاجه قرار العمل، والتقرير الذي أنتجه.',
  ],
  'd-home-insurance': [
    'The mistake: claiming the whole home policy. The fix: the business percentage of the premium, the same share as the work room.',
    'الخطأ: خصم وثيقة المنزل كاملة. الصواب: نسبة النشاط من القسط، وهي النسبة نفسها لغرفة العمل.',
  ],
  'd-temp-staff': [
    'The mistake: claiming temp staff with no timesheet. The fix: the agency invoice and the hours worked, so the cost is traceable.',
    'الخطأ: خصم عمالة مؤقتة بلا كشف ساعات. الصواب: فاتورة الوكالة والساعات العاملة، لتكون التكلفة قابلة للتتبع.',
  ],
  'd-tool-subscription': [
    'The mistake: claiming a weekly tool you stopped using in March. The fix: the months you used it, and the cancellation date.',
    'الخطأ: خصم أداة أسبوعية توقفت عنها في مارس. الصواب: الأشهر التي استخدمتها فيها، وتاريخ الإلغاء.',
  ],
  'd-merchant-chargeback': [
    'The mistake: claiming a chargeback as a cost while the sale still stands. The fix: reverse the sale or claim the loss, not both.',
    'الخطأ: خصم ردّ مبلغ كتكلفة والبيع ما زال قائماً. الصواب: عكس البيع أو خصم الخسارة، لا الاثنان.',
  ],
};
