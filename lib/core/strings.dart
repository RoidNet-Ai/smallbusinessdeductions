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
    'homeSaved': ['Saved', 'المحفوظات'],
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
    'build': ['Build contract', 'أنشئ العقد'],
    'preview': ['Preview', 'معاينة'],
    'edit': ['Edit', 'تعديل'],
    'reset': ['Reset', 'إعادة تعيين'],
    'clear': ['Clear', 'مسح'],
    'all': ['All', 'الكل'],
    'readMore': ['Read more', 'اقرأ المزيد'],
    'whatItMeans': ['What it means', 'ماذا يعني'],
    'whenToUse': ['When to use it', 'متى تستخدمه'],
    'sampleWording': ['Sample wording', 'صياغة نموذجية'],
    'whenToSend': ['When to send it', 'متى ترسلها'],
    'subject': ['Subject', 'الموضوع'],
    'body': ['Message', 'النص'],
    'template': ['Template', 'النموذج'],
    'clausesIncluded': ['Clauses in this contract', 'البنود في هذا العقد'],
    'fields': ['Your details', 'بياناتك'],
    'fieldClient': ['Client name', 'اسم العميل'],
    'fieldClientHint': ['e.g. Northwind Studio', 'مثال: شركة النور'],
    'fieldFreelancer': ['Your name or business', 'اسمك أو اسم نشاطك'],
    'fieldFreelancerHint': ['e.g. Sara Haddad Design', 'مثال: سارة حداد للتصميم'],
    'fieldProject': ['Project title', 'اسم المشروع'],
    'fieldProjectHint': ['e.g. Brand identity refresh', 'مثال: تجديد الهوية البصرية'],
    'fieldScope': ['What you will deliver', 'ما ستقدمه'],
    'fieldScopeHint': ['Deliverables, in a sentence or two', 'المخرجات في سطر أو سطرين'],
    'fieldFee': ['Fee', 'الأجر'],
    'fieldFeeHint': ['e.g. 2,400 USD', 'مثال: 2400 دولار'],
    'fieldDeposit': ['Deposit', 'الدفعة المقدمة'],
    'fieldDepositHint': ['e.g. 50% on signing', 'مثال: 50% عند التوقيع'],
    'fieldTerms': ['Payment terms', 'شروط الدفع'],
    'fieldTermsHint': ['e.g. Net 14 from invoice date', 'مثال: خلال 14 يوماً من تاريخ الفاتورة'],
    'fieldRevisions': ['Revisions included', 'عدد المراجعات المشمولة'],
    'fieldRevisionsHint': ['e.g. Two rounds', 'مثال: جولتان'],
    'fieldStart': ['Start date', 'تاريخ البدء'],
    'fieldDeadline': ['Delivery date', 'تاريخ التسليم'],
    'fieldJurisdiction': ['Governing law', 'القانون الحاكم'],
    'fieldJurisdictionHint': ['e.g. England and Wales', 'مثال: قوانين دولة الإمارات'],
    'fieldLateFee': ['Late payment fee', 'غرامة التأخير'],
    'fieldLateFeeHint': ['e.g. 1.5% per month', 'مثال: 1.5% شهرياً'],
    'fieldNotes': ['Anything else', 'أي تفاصيل أخرى'],
    'fieldNotesHint': ['Optional clause or note', 'بند أو ملاحظة اختيارية'],
    'required': ['Required', 'مطلوب'],
    'emptyContract': ['Fill the client and project fields first.', 'املأ بيانات العميل والمشروع أولاً.'],
    'signBlock': ['Signatures', 'التوقيعات'],
    'signFreelancer': ['Freelancer signature and date', 'توقيع المستقل والتاريخ'],
    'signClient': ['Client signature and date', 'توقيع العميل والتاريخ'],
    'toolLateFee': ['Late fee calculator', 'حاسبة غرامة التأخير'],
    'toolDeposit': ['Deposit split', 'تقسيم الدفعة'],
    'toolKillFee': ['Cancellation payout', 'تعويض الإلغاء'],
    'toolRateCheck': ['Day rate from project fee', 'الأجر اليومي من قيمة المشروع'],
    'calcInvoice': ['Invoice amount', 'قيمة الفاتورة'],
    'calcDaysLate': ['Days late', 'أيام التأخير'],
    'calcRate': ['Monthly rate (%)', 'النسبة الشهرية (%)'],
    'calcResult': ['Result', 'النتيجة'],
    'calcLateFeeResult': ['Late fee owed', 'غرامة التأخير المستحقة'],
    'calcTotal': ['New invoice total', 'إجمالي الفاتورة الجديد'],
    'calcProjectFee': ['Project fee', 'قيمة المشروع'],
    'calcWorkDays': ['Working days', 'أيام العمل'],
    'calcDayRate': ['Day rate', 'الأجر اليومي'],
    'calcDepositPct': ['Deposit (%)', 'نسبة الدفعة (%)'],
    'calcDepositNow': ['Due now', 'المستحق الآن'],
    'calcBalance': ['Balance on delivery', 'المتبقي عند التسليم'],
    'calcKillFeePct': ['Cancellation fee (%)', 'نسبة التعويض (%)'],
    'calcKillFeeResult': ['Payout if cancelled', 'التعويض عند الإلغاء'],
    'checklistIntro': [
      'Run this before you send a contract, and again before you sign one.',
      'مر على هذه القائمة قبل إرسال العقد، ومرة أخرى قبل التوقيع.',
    ],
    'checklistProgress': ['Done', 'المكتمل'],
    'savedEmpty': [
      'Contracts you build are saved here, on this device only.',
      'العقود التي تنشئها تُحفظ هنا على جهازك فقط.',
    ],
    'savedAt': ['Saved', 'حُفظ'],
    'deleteSaved': ['Delete this contract?', 'حذف هذا العقد؟'],
    'onboardingTitle1': ['Stop leaving money on the table', 'توقف عن ترك أموالك على الطاولة'],
    'onboardingBody1': [
      'One hundred and fifty write-offs in twenty-three categories: what each one covers, the number that caps it, the arithmetic worked out, and the proof that answers a question.',
      'مئة وخمسون خصماً في ثلاث وعشرين فئة: ما يغطيه كل خصم، والرقم الذي يحدّه، والحساب محلولاً، والإثبات الذي يجيب عن السؤال.',
    ],
    'onboardingTitle2': ['The numbers, already worked out', 'الأرقام محسوبة لك'],
    'onboardingBody2': [
      'Mileage at the published rate, the simplified home office at 5 dollars a square foot up to 300, and a quarterly tax estimate that shows what to set aside.',
      'المسافات بالسعر المنشور، والمكتب المنزلي المبسط بخمسة دولارات للقدم حتى 300 قدم، وتقدير ضريبي ربع سنوي يوضح ما تجنبه.',
    ],
    'onboardingTitle3': ['Log it the day you spend it', 'سجّلها يوم تنفقها'],
    'onboardingBody3': [
      'One tap to log an expense by family, a running total, and a CSV you can send to your accountant at the end of the year.',
      'لمسة واحدة لتسجيل مصروف بعائلته، وإجمالي جارٍ، وملف CSV ترسله لمحاسبك نهاية العام.',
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
    'settingsShare': ['Tell a freelancer', 'أخبر مستقلاً'],
    'settingsPrivacy': ['Privacy policy', 'سياسة الخصوصية'],
    'settingsTerms': ['Terms of use', 'شروط الاستخدام'],
    'settingsOurApps': ['More apps', 'تطبيقات أخرى'],
    'settingsSupport': ['Contact us', 'اتصل بنا'],
    'settingsVersion': ['Version', 'الإصدار'],
    'settingsWhatsapp': ['WhatsApp channel', 'قناة واتساب'],
    'paywallTitle': ['Everything unlocked', 'كل شيء مفتوح'],
    'paywallFree': [
      'Two whole categories of deductions, the guides and the log are free, forever.',
      'فئتان كاملتان من الخصومات والأدلة والسجل مجانية للأبد.',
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
    'words': ['words', 'كلمة'],
    'contractKit': ['Contract kit', 'حزمة العقد'],
    'openTemplate': ['Open template', 'افتح النموذج'],
    'useTemplate': ['Use this template', 'استخدم هذا النموذج'],
    'placeholdersNote': [
      'Fill the fields and the wording below fills itself in.',
      'املأ الحقول وستُستبدل الأقواس في النص تلقائياً.',
    ],
    'rawTemplate': ['Blank template', 'النموذج الفارغ'],
    'filled': ['Filled', 'معبأ'],
    'copyContract': ['Copy contract', 'انسخ العقد'],
    'shareContract': ['Share contract', 'شارك العقد'],
    'saveContract': ['Save to device', 'احفظ على الجهاز'],
    'groups': ['Groups', 'المجموعات'],
    'viewAll': ['View all', 'عرض الكل'],
    'toolMileage': ['Mileage deduction', 'خصم المسافات'],
    'toolHomeOffice': ['Home office deduction', 'خصم المكتب المنزلي'],
    'toolQuarterly': ['Quarterly tax estimate', 'تقدير الضريبة الربع سنوية'],
    'toolsLead': [
      'Three calculations that cover most of the work: miles, the room, and what to set aside.',
      'ثلاث حسابات تغطي معظم العمل: المسافات، والغرفة، وما يجب أن تجنبه.',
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
    'toolLeadShort': ['Three calculators and the list of what fails.', 'ثلاث حاسبات وقائمة بما يسقط.'],
    'logLeadShort': ['Log it the day you spend it.', 'سجّلها يوم تنفقها.'],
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
