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
};
