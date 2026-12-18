import 'package:flutter/foundation.dart';

/// Every string the UI draws, in English and Arabic. Arabic is written as
/// Arabic (not a translation of English word order), and numbers stay in
/// Latin digits everywhere, which the tests enforce.
class AppStrings {
  const AppStrings(this.locale);

  final String locale;
  bool get isAr => locale == 'ar';

  static const Map<String, List<String>> table = {
    'appName': ['Small Business Tax Deductions', 'خصومات المشاريع الصغيرة'],
    'appTagline': [
      'Every write-off, the cap that limits it, and the proof to keep.',
      'كل خصم، والحدّ الذي يقيّده، والإثبات الذي تحفظه.',
    ],
    'homeTemplates': ['Deductions', 'الخصومات'],
    'homeClauses': ['Tools', 'الأدوات'],
    'homeLetters': ['Log', 'السجل'],
    'homeTools': ['Rates', 'الأسعار'],
    'homeChecklist': ['Guides', 'الأدلة'],
    'returnWalkthrough': ['Work through Schedule C', 'خطوات Schedule C'],
    'returnLandingTitle': ['From receipts to net profit', 'من الإيصالات إلى صافي الربح'],
    'returnLandingSub': ['Follow a 2026 US example, one step at a time.', 'تابع مثالًا أمريكيًا لعام 2026، خطوة بخطوة.'],
    'returnIrsSource': ['IRS Schedule C instructions', 'تعليمات Schedule C من IRS'],
    'settings': ['Settings', 'الإعدادات'],
    'language': ['Language', 'اللغة'],
    'english': ['English', 'الإنجليزية'],
    'arabic': ['Arabic', 'العربية'],
    'search': ['Search', 'بحث'],
    'searchHint': ['Search {n} write-offs', 'ابحث في {n} خصماً'],
    'noResults': ['Nothing matches that search.', 'لا يوجد ما يطابق هذا البحث.'],
    'copy': ['Copy', 'نسخ'],
    'copied': ['Copied', 'تم النسخ'],
    'share': ['Share', 'مشاركة'],
    'save': ['Save', 'حفظ'],
    'saved': ['Saved', 'تم الحفظ'],
    'delete': ['Delete', 'حذف'],
    'cancel': ['Cancel', 'إلغاء'],
    'done': ['Done', 'تم'],
    'close': ['Close', 'إغلاق'],
    'next': ['Next', 'التالي'],
    'back': ['Back', 'رجوع'],
    'start': ['Start', 'ابدأ'],
    'continue': ['Continue', 'متابعة'],
    'preview': ['Preview', 'معاينة'],
    'edit': ['Edit', 'تعديل'],
    'reset': ['Reset', 'إعادة تعيين'],
    'clear': ['Clear', 'مسح'],
    'all': ['All', 'الكل'],
    'readMore': ['Read more', 'اقرأ المزيد'],
    'calcResult': ['Result', 'النتيجة'],
    'onboardingTitle1': ['Stop leaving money on the table', 'توقف عن ترك أموالك على الطاولة'],
    'onboardingBody1': [
      '152 write-offs in 23 categories: what each one covers, the number that caps it, the arithmetic worked out, and the proof that answers a question.',
      '152 خصماً في 23 فئة: ما يغطيه كل خصم، والرقم الذي يحدّه، والحساب محلولاً، والإثبات الذي يجيب عن السؤال.',
    ],
    'onboardingTitle2': ['The numbers, already worked out', 'الأرقام محسوبة لك'],
    'onboardingBody2': [
      'Mileage at the published rate, the simplified home office at 5 dollars a square foot up to 300, and a quarterly tax estimate that shows what to set aside.',
      'المسافات بالسعر المنشور، والمكتب المنزلي المبسط بخمسة دولارات للقدم حتى 300 قدم، وتقدير ضريبي ربع سنوي يوضح ما تجنبه.',
    ],
    'onboardingTitle3': ['Log it the day you spend it', 'سجّلها يوم تنفقها'],
    'onboardingBody3': [
      'Log an expense with a photo of its receipt, keep a running total, and send a PDF or CSV to your accountant at the end of the year.',
      'سجّل المصروف مع صورة إيصاله، وتابع الإجمالي، وأرسل ملف PDF أو CSV لمحاسبك نهاية العام.',
    ],
    'disclaimer': [
      'General guidance, not tax advice. The write-offs, caps and rates in this app are United States federal rules: state rules and other countries differ, and the figures change every year. The app does not know your entity type, filing status or state, so treat its totals as a starting point rather than a finished return, and check the current figure with your tax office or accountant before you file.',
      'إرشاد عام وليس استشارة ضريبية. الخصومات والحدود والمعدلات في هذا التطبيق قواعد فيدرالية أمريكية؛ وتختلف قواعد الولايات والدول الأخرى، وتتغير الأرقام كل عام. ولا يعرف التطبيق نوع الكيان ولا الحالة الضريبية ولا الولاية، فاعتبر إجمالاته نقطة بداية لا إقرارًا نهائيًا، وتحقق من الرقم الحالي من مصلحة الضرائب أو محاسبك قبل التقديم.',
    ],
    'legalNote': ['Legal', 'قانوني'],
    'settingsGeneral': ['General', 'عام'],
    'settingsAbout': ['About', 'حول التطبيق'],
    'settingsRemoveAds': ['Remove ads', 'إزالة الإعلانات'],
    'settingsRate': ['Rate this app', 'قيّم التطبيق'],
    'settingsShare': ['Tell a business owner', 'أخبر صاحب نشاط'],
    'settingsPrivacy': ['Privacy policy', 'سياسة الخصوصية'],
    'settingsTerms': ['Terms of use', 'شروط الاستخدام'],
    'settingsSupport': ['Contact us', 'اتصل بنا'],
    'settingsVersion': ['Version', 'الإصدار'],
    'paywallTitle': ['Everything unlocked', 'كل شيء مفتوح'],
    'paywallFree': [
      'The first part of every category, all the guides, the calculators and the log are free, forever.',
      'الجزء الأول من كل فئة، وكل الأدلة والحاسبات والسجل، مجانية للأبد.',
    ],
    'paywallPro': [
      'Pro opens all {n} write-offs, with the cap that limits each one, the numbers worked out, and the proof to keep.',
      'يفتح Pro الخصومات كلها، {n} خصماً، مع الحد الذي يقيّد كل واحد منها، والأرقام محلولة، والإثبات الذي تحفظه.',
    ],
    'paywallYearly': ['Yearly', 'سنوي'],
    'paywallLifetime': ['Lifetime', 'مدى الحياة'],
    'paywallBest': ['Best value', 'الأفضل قيمة'],
    'paywallBuy': ['Unlock', 'افتح'],
    'paywallRestore': ['Restore purchase', 'استعادة الشراء'],
    'paywallClose': ['Not now', 'ليس الآن'],
    'paywallUnavailable': [
      'Purchases are not available right now. Try again later.',
      'الشراء غير متاح حالياً. حاول لاحقاً.',
    ],
    'lockedTitle': ['Part of Pro', 'ضمن Pro'],
    'lockedBody': [
      'Unlock the full library to read this one.',
      'افتح المكتبة كاملة لقراءة هذا.',
    ],
    'unlock': ['See Pro', 'شاهد Pro'],
    'free': ['Free', 'مجاني'],
    'pro': ['Pro', 'Pro'],
    'step': ['Step', 'خطوة'],
    'of': ['of', 'من'],
    'groups': ['Groups', 'المجموعات'],
    'viewAll': ['View all', 'عرض الكل'],
    'toolMileage': ['Mileage deduction', 'خصم المسافات'],
    'toolHomeOffice': ['Home office deduction', 'خصم المكتب المنزلي'],
    'toolQuarterly': ['Quarterly tax estimate', 'تقدير الضريبة الربع سنوية'],
    'toolsLead': [
      'Calculators for miles, the room and what to set aside, plus a checklist for your kind of business and the quarterly payment dates.',
      'حاسبات للمسافات والغرفة وما تجنّبه، وقائمة فحص لنوع نشاطك، ومواعيد الدفعات ربع السنوية.',
    ],
    'ratesTitle': ['Mileage rates', 'أسعار المسافات'],
    'ratesNote': [
      'US IRS standard business rates. The IRS raised the business rate from 72.5 to 76 cents on 1 July 2026, so one year carries two rates: use the rate for the month you drove. Other countries publish their own figure; enter yours where the tool allows it.',
      'أسعار مصلحة الضرائب الأمريكية للميل التجاري. رفعت المصلحة السعر من 72.5 إلى 76 سنتاً في 1 يوليو 2026، فتحمل السنة سعرين: استخدم سعر الشهر الذي قدت فيه. ولكل بلد رقمه؛ أدخل رقمك حيث تسمح الأداة.',
    ],
    'calcMiles': ['Business miles', 'الأميال التجارية'],
    'calcDeduction': ['Deduction', 'الخصم'],
    'calcMileRate': ['Rate per mile', 'سعر الميل'],
    'workedExample': ['A worked example', 'مثال محلول'],
    'calcSquareFeet': ['Square feet used for work', 'القدم المربعة المستخدمة للعمل'],
    'calcRatePerFoot': ['Rate per square foot', 'سعر القدم المربعة'],
    'calcCapped': ['Capped at 300 sq ft', 'محدود بـ300 قدم'],
    'calcNetProfit': ['Net profit for the quarter', 'صافي ربح الربع'],
    'calcIncomeRate': ['Your income tax rate (%)', 'نسبة ضريبة دخلك (%)'],
    'calcSeTax': ['Self-employment tax', 'ضريبة العمل الحر'],
    'calcIncomeTax': ['Income tax', 'ضريبة الدخل'],
    'calcSetAside': ['Set aside', 'جنّب'],
    'calcAmount': ['Amount', 'المبلغ'],
    'calcFamily': ['Category', 'الفئة'],
    'calcNote': ['What was it for', 'ما الغرض منه'],
    'addExpense': ['Log an expense', 'سجّل مصروفاً'],
    'loggedTotal': ['Logged this year', 'المسجل هذه السنة'],
    'byFamily': ['By category', 'حسب الفئة'],
    'entries': ['entries', 'قيداً'],
    'logEmpty': [
      'Nothing logged yet. Every expense you log is one less thing to remember in April.',
      'لا قيود بعد. كل مصروف تسجله هو شيء أقل لتتذكره في موسم الضرائب.',
    ],
    'exportCsv': ['Export CSV', 'تصدير CSV'],
    'yes': ['Yes', 'نعم'],
    'no': ['No', 'لا'],
    'proBadge': ['PRO', 'PRO'],
    'adsOff': ['No ads with Pro', 'بلا إعلانات مع Pro'],
    'toolNotDeductible': ['Not deductible', 'غير القابل للخصم'],
    'notDeductibleTitle': ['What you cannot claim', 'ما لا يمكن المطالبة به'],
    'notDeductibleLead': [
      '{n} claims that fail in an audit, why each one fails, and the honest alternative.',
      '{n} مطالبة لا تصمد في التدقيق، ولماذا تفشل كل واحدة، والبديل الصادق.'
    ],
    'insteadLabel': ['Instead', 'البديل'],
    'workedExample2': ['A second case', 'حالة ثانية'],
    'flowCovers': ['What it covers', 'ما يغطيه'],
    'flowLimit': ['The rule that limits it', 'الحد الذي يقيّده'],
    'flowKeep': ['What to keep', 'ما تحتفظ به'],
    'flowMistake': ['The mistake to avoid', 'الخطأ الذي تتجنبه'],
    'flowNoMistake': ['Keep the receipt, the date and the business reason. That is what answers the question.',
      'احفظ الإيصال والتاريخ وسبب العمل. هذا ما يجيب عن السؤال.'],
    'flowStep': ['Step {n} of {total}', 'الخطوة {n} من {total}'],
    'heroKicker': ['US small business · tax year 2026', 'منشأة صغيرة أمريكية · السنة الضريبية 2026'],
    'heroTitle': ['Every write-off, the cap, and the proof', 'كل خصم، وحدّه، وإثباته'],
    'heroSub': [
      'What it covers, the cap where there is one, one worked case, and what to keep.',
      'ما يغطيه، وحدّه إن وُجد، ومثال محلول، وما تحفظه.',
    ],
    'familiesTitle': ['Browse by category', 'تصفح حسب الفئة'],
    'allDeductions': ['All write-offs', 'كل الخصومات'],
    'stepsTitle': ['How to claim it', 'كيف تطالب به'],
    'numbersTitle': ['Worked out in numbers', 'محسوب بالأرقام'],
    'capTitle': ['The cap, where there is one', 'الحدّ، إن وُجد'],
    'guideTitle': ['Longer reads', 'قراءات أطول'],
    'walkthrough': ['A whole return, line by line', 'إقرار كامل، بنداً ببند'],
    'readLabel': ['Read', 'اقرأ'],
    'openFamily': ['Open the category', 'افتح الفئة'],
    'searchHintN': ['Search {n} write-offs', 'ابحث في {n} خصماً'],
    'proGate': ['In Pro', 'ضمن Pro'],
    'onboardingKicker': ['Start here', 'ابدأ من هنا'],
    'toolLeadShort': ['Calculators, your checklist, payment dates, and what fails.', 'حاسبات وقائمة فحص ومواعيد دفعات وقائمة بما يسقط.'],
    'logLeadShort': ['Log it the day you spend it.', 'سجّلها يوم تنفقها.'],
    'discountTitle': ['Wait — a lower price', 'انتظر — سعر أقل'],
    'discountBody': [
      'Before you go: the same Pro, for less. This offer is here now.',
      'قبل أن تذهب: نفس Pro بسعر أقل. هذا العرض متاح الآن.',
    ],
    'discountClose': ['No thanks', 'لا، شكراً'],
    'paywallTerms': [
      'The yearly plan renews automatically until you cancel it in your store account. Lifetime is paid once. Prices are shown by the store in your currency.',
      'الخطة السنوية تتجدد تلقائياً حتى تلغيها من حساب المتجر. ومدى الحياة يُدفع مرة واحدة. والأسعار يعرضها المتجر بعملتك.',
    ],
    'rewardedTitle': ['Open one locked write-off free', 'افتح خصماً مقفلاً مجاناً'],
    'rewardedBody': [
      'Watch a short ad and this write-off opens for good.',
      'شاهد إعلاناً قصيراً وسيُفتح هذا الخصم نهائياً.',
    ],
    'rewardedButton': ['Watch ad, open it', 'شاهد الإعلان وافتحه'],
    'rewardedUnavailable': [
      'No ad is ready right now. Try again in a moment.',
      'لا يوجد إعلان جاهز الآن. حاول بعد لحظات.',
    ],
    'lockedFreeCount': [
      '{free} of {total} write-offs are free.',
      '{free} من {total} خصماً مجانية.',
    ],
    'guidesAll': ['All guides', 'كل الأدلة'],
    'guidesLead': [
      'Longer reads, step by step. All of them are free.',
      'قراءات أطول، خطوة بخطوة. وكلها مجانية.',
    ],
    'settingsWhatsappChat': ['Chat on WhatsApp', 'محادثة واتساب'],
    'logExplainTitle': ['How the log works', 'كيف يعمل السجل'],
    'logExplainBody': [
      'Add each expense the day you spend it: amount, category, and a short note. Example: 45 for fuel, in Vehicle. Add a photo of the receipt to any entry; it stays on this phone only. You can edit or delete any entry, and export the year as PDF or CSV for your accountant.',
      'أضف كل مصروف يوم تنفقه: المبلغ والفئة وملاحظة قصيرة. مثال: 45 للوقود في فئة المركبة. أضف صورة الإيصال لأي قيد؛ تبقى على هذا الهاتف فقط. يمكنك تعديل أي قيد أو حذفه، وتصدير السنة ملف PDF أو CSV لمحاسبك.',
    ],
    'gotIt': ['Got it', 'فهمت'],
    'editExpense': ['Edit expense', 'تعديل المصروف'],
    'deleteExpenseTitle': ['Delete this expense?', 'حذف هذا المصروف؟'],
    'exportPdf': ['Export PDF', 'تصدير PDF'],
    'receiptAdd': ['Add receipt photo', 'أضف صورة الإيصال'],
    'receiptView': ['View receipt', 'عرض الإيصال'],
    'receiptReplace': ['Replace receipt', 'استبدال الإيصال'],
    'receiptDelete': ['Delete receipt', 'حذف الإيصال'],
    'receiptCamera': ['Take a photo', 'التقط صورة'],
    'receiptGallery': ['Choose from gallery', 'اختر من المعرض'],
    'receiptOnPhone': [
      'The photo stays on this phone only. It is never uploaded.',
      'تبقى الصورة على هذا الهاتف فقط. لا تُرفع أبداً.',
    ],
    'receiptDeleteTitle': ['Delete this receipt photo?', 'حذف صورة الإيصال هذه؟'],
    'receiptDeleteBody': [
      'The photo is deleted from this phone. The expense entry stays.',
      'تُحذف الصورة من هذا الهاتف. ويبقى قيد المصروف.',
    ],
    'toolChecklist': ['Checklist for your business', 'قائمة فحص لنشاطك'],
    'toolQuarterlyDates': ['Quarterly payment dates', 'مواعيد الدفعات ربع السنوية'],
    'checklistLead': [
      'Pick your kind of business. These are the write-offs it usually has.',
      'اختر نوع نشاطك. هذه الخصومات التي تكون عنده عادة.',
    ],
    'checklistExplainTitle': ['How this list works', 'كيف تعمل هذه القائمة'],
    'checklistExplainBody': [
      'For each write-off, tap "I have this" or "Not for me". Example: a driver taps "I have this" on Business mileage. Your answers are saved on this phone. Marking an item does not unlock it; locked write-offs still need Pro.',
      'لكل خصم اضغط «عندي» أو «ما عندي». مثال: السائق يضغط «عندي» على مسافات العمل. تُحفظ إجاباتك على هذا الهاتف. والتعليم لا يفتح الخصم؛ المقفل يبقى يحتاج Pro.',
    ],
    'checkHave': ['I have this', 'عندي'],
    'checkDont': ['Not for me', 'ما عندي'],
    'checkProgress': ['{done} of {total} answered', 'أجبت عن {done} من {total}'],
    'quarterlyLead': [
      'If you work for yourself in the US, you pay tax during the year, in 4 parts. These are the dates.',
      'إذا كنت تعمل لحسابك في أمريكا، تدفع الضريبة خلال السنة على 4 دفعات. هذه مواعيدها.',
    ],
    'quarterlyExplainTitle': ['What are these payments?', 'ما هذه الدفعات؟'],
    'quarterlyExplainBody': [
      'They are called estimated tax payments. You send part of your tax 4 times a year, instead of all of it at once. Example: for 2026 the dates are 15 Apr, 15 Jun, 15 Sep 2026 and 15 Jan 2027. This app only reminds you of the dates; it does not send any payment.',
      'اسمها دفعات الضريبة التقديرية. ترسل جزءاً من ضريبتك 4 مرات في السنة بدل دفعة واحدة كبيرة. مثال: مواعيد 2026 هي 15 Apr و15 Jun و15 Sep 2026 و15 Jan 2027. هذا التطبيق يذكّرك بالمواعيد فقط؛ لا يرسل أي دفعة.',
    ],
    'quarterlyNext': ['Next payment date', 'موعد الدفعة التالية'],
    'quarterlyMoved': [
      'Moved from {date}: that day is a weekend or a holiday, so the next work day counts.',
      'نُقل من {date}: ذلك اليوم عطلة أو نهاية أسبوع، فيُحسب يوم العمل التالي.',
    ],
    'reminderSwitch': ['Remind me before each date', 'ذكّرني قبل كل موعد'],
    'reminderSwitchSub': [
      'A note on this phone 7 days and 1 day before, at 9 in the morning. No account. Turn it off any time.',
      'تنبيه على هذا الهاتف قبل 7 أيام وقبل يوم واحد، الساعة 9 صباحاً. بلا حساب. أوقفه متى شئت.',
    ],
    'reminderDenied': [
      'Notifications are off for this app. Turn them on in phone settings, then try again.',
      'الإشعارات مغلقة لهذا التطبيق. فعّلها من إعدادات الهاتف ثم حاول مرة أخرى.',
    ],
    'reminderTitle': ['Quarterly tax payment soon', 'دفعة الضريبة ربع السنوية قريبة'],
    'reminderBody': [
      'The next IRS estimated payment is due {date}, in {days} day(s).',
      'الدفعة التقديرية التالية لمصلحة الضرائب موعدها {date}، بعد {days} يوم.',
    ],
    'settingsEmail': ['Email support', 'الدعم بالبريد'],
    'settingsDeveloper': ['Made by', 'من تطوير'],
    'settingsWebsite': ['Website', 'الموقع'],
    'deleteExpenseBody': [
      'This deletes {name} ({amount}) from your log. Nothing else changes.',
      'سيُحذف {name} ({amount}) من سجلك. ولن يتغير شيء آخر.',
    ],
  };

  static const List<String> locales = ['en', 'ar'];

  String operator [](String key) {
    final row = table[key];
    if (row == null) return key;
    return isAr ? row[1] : row[0];
  }

  /// "5 write-offs" in English, «5 خصومات» in Arabic, with the agreement
  /// right: خصومات for three to ten, خصماً for eleven and above, خصمان for two.
  String writeOffs(int n) =>
      isAr ? arCount(n, 'خصومات', 'خصماً', 'خصمان') : '$n write-offs';

  /// "23 categories" / «23 فئة».
  String families(int n) =>
      isAr ? arCount(n, 'فئات', 'فئة', 'فئتان') : '$n categories';

  String get appName => this['appName'];
  String get tagline => this['appTagline'];
  String get disclaimerText => this['disclaimer'];
}

/// The locale every widget reads. A ValueNotifier keeps the whole tree in
/// one language without threading a context through every screen.
final ValueNotifier<String> appLocale = ValueNotifier<String>('en');

AppStrings get s => AppStrings(appLocale.value);

/// Arabic counts: three to ten take the plural, eleven and above take the
/// singular accusative, and the number stays in Latin digits.
String arCount(int n, String plural, String singular, [String? dual]) {
  if (n == 1) return singular == 'خصماً' ? 'خصم واحد' : 'فئة واحدة';
  if (n == 2) return dual ?? '$n $singular';
  final rest = n % 100;
  if (rest >= 3 && rest <= 10) return '$n $plural';
  return '$n $singular';
}

/// Numbers are Latin digits in both languages, always.
String num0(num value) => value.toStringAsFixed(0);

String num2(num value) => value.toStringAsFixed(2);

String money(num value, [String symbol = '']) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final head = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < head.length; i++) {
    if (i > 0 && (head.length - i) % 3 == 0) buffer.write(',');
    buffer.write(head[i]);
  }
  final sign = value < 0 ? '-' : '';
  final out = '$sign$buffer.${parts[1]}';
  return symbol.isEmpty ? out : '$out $symbol';
}
