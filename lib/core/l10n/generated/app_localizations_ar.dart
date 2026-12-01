// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'متتبع الأدوية';

  @override
  String get appTagline => 'جدول أدويتك، محفوظ بخصوصية على هذا الجهاز.';

  @override
  String get disclaimerTitle => 'أداة تذكير';

  @override
  String get disclaimerBody =>
      'هذا التطبيق أداة تذكير فقط ولا يغني عن تعليمات طبيبك.';

  @override
  String get disclaimerPoint1 => 'اتبع الجرعة التي وصفها طبيبك.';

  @override
  String get disclaimerPoint2 => 'لا تغيّر العلاج أو توقفه دون استشارة طبية.';

  @override
  String get disclaimerPoint3 =>
      'اتصل بخدمات الطوارئ عند الحاجة إلى مساعدة عاجلة.';

  @override
  String get acceptAndContinue => 'أوافق وأتابع';

  @override
  String get todayTab => 'اليوم';

  @override
  String get medicationsTab => 'الأدوية';

  @override
  String get recordsTab => 'السجلات';

  @override
  String get historyTab => 'السجل';

  @override
  String get settingsTab => 'الإعدادات';

  @override
  String get todayTitle => 'اليوم';

  @override
  String get weekLabel => 'الأسبوع';

  @override
  String get previousWeek => 'الأسبوع السابق';

  @override
  String get nextWeek => 'الأسبوع التالي';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get progressLabel => 'تقدم اليوم';

  @override
  String takenOfTotal(Object taken, Object total) {
    return '$taken من $total جرعات';
  }

  @override
  String get morning => 'الصباح';

  @override
  String get midday => 'منتصف النهار';

  @override
  String get evening => 'المساء';

  @override
  String get night => 'الليل';

  @override
  String get taken => 'تم التناول';

  @override
  String get takenLowercase => 'تم التناول';

  @override
  String get skip => 'تخطي';

  @override
  String get snooze => 'تأجيل ١٠ دقائق';

  @override
  String get late => 'متأخرة';

  @override
  String get upcoming => 'قادمة';

  @override
  String get skipped => 'تم التخطي';

  @override
  String get missed => 'فاتت';

  @override
  String doseAtTime(Object dose, Object time) {
    return '$dose عند $time';
  }

  @override
  String takenAtTime(Object time) {
    return 'تم التناول عند $time';
  }

  @override
  String skippedAtTime(Object time) {
    return 'تم التخطي عند $time';
  }

  @override
  String get noDosesTodayTitle => 'لا توجد جرعات مجدولة';

  @override
  String get noDosesTodayBody => 'أضف دواءً لترى التذكيرات وتتابع كل جرعة.';

  @override
  String get noDosesForDateTitle => 'لا شيء مجدول';

  @override
  String get noDosesForDateBody => 'لا توجد جرعات في هذا التاريخ.';

  @override
  String get addMedication => 'إضافة دواء';

  @override
  String get todayProgressSemantics => 'تقدم الأدوية اليومي';

  @override
  String phaseCount(Object current, Object total) {
    return 'المرحلة $current من $total';
  }

  @override
  String get currentDose => 'الجرعة الحالية';

  @override
  String get asNeeded => 'حسب الوصفة';

  @override
  String get cannotOpenPhone => 'لا يوجد تطبيق هاتف متاح لهذا الرقم.';

  @override
  String callDoctor(Object name) {
    return 'الاتصال بـ $name';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get remove => 'إزالة';

  @override
  String get edit => 'تعديل';

  @override
  String get done => 'تم';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get searchTooltip => 'بحث';

  @override
  String get addTooltip => 'إضافة';

  @override
  String get backTooltip => 'رجوع';

  @override
  String get moreTooltip => 'إجراءات أخرى';

  @override
  String get checkRequiredFields => 'راجع الحقول المحددة.';

  @override
  String get errorGeneric => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get errorNotFound => 'هذا العنصر لم يعد موجوداً.';

  @override
  String get medicationDetailsSection => 'تفاصيل الدواء';

  @override
  String get medications => 'الأدوية';

  @override
  String get medicationsTitle => 'الأدوية';

  @override
  String get current => 'الحالية';

  @override
  String get finished => 'المنتهية';

  @override
  String get paused => 'المتوقفة';

  @override
  String get active => 'نشط';

  @override
  String get addMedicationTitle => 'دواء جديد';

  @override
  String get editMedicationTitle => 'تعديل الدواء';

  @override
  String get medicationName => 'اسم الدواء';

  @override
  String get medicationNameHint => 'مثال: بريدنيزون';

  @override
  String get dose => 'الجرعة';

  @override
  String get unit => 'الوحدة';

  @override
  String get doseUnit => 'وحدة الجرعة';

  @override
  String get notes => 'ملاحظات';

  @override
  String get notesHint => 'قبل الطعام، مع الماء…';

  @override
  String get beforeFood => 'قبل الطعام';

  @override
  String get afterFood => 'بعد الطعام';

  @override
  String get withFood => 'مع الطعام';

  @override
  String get startDate => 'تاريخ البدء';

  @override
  String get endDate => 'تاريخ الانتهاء';

  @override
  String get ongoing => 'مستمر';

  @override
  String get noEndDate => 'دون تاريخ انتهاء';

  @override
  String get linkVisit => 'ربط بزيارة';

  @override
  String get noVisit => 'دون زيارة';

  @override
  String get pillsRemaining => 'الحبوب المتبقية';

  @override
  String get pillsRemainingHint => 'اختياري';

  @override
  String get accentColor => 'لون البطاقة';

  @override
  String get schedule => 'الجدول';

  @override
  String get scheduleType => 'نوع الجدول';

  @override
  String get fixedTimes => 'أوقات ثابتة';

  @override
  String get everyXHours => 'كل عدد ساعات';

  @override
  String get specificDays => 'أيام محددة';

  @override
  String get times => 'الأوقات';

  @override
  String get addTime => 'إضافة وقت';

  @override
  String everyHours(Object hours) {
    return 'كل $hours ساعات';
  }

  @override
  String get intervalHours => 'الفاصل الزمني (ساعات)';

  @override
  String get firstDoseTime => 'وقت الجرعة الأولى';

  @override
  String get daysOfWeek => 'أيام الأسبوع';

  @override
  String get monday => 'الاثنين';

  @override
  String get tuesday => 'الثلاثاء';

  @override
  String get wednesday => 'الأربعاء';

  @override
  String get thursday => 'الخميس';

  @override
  String get friday => 'الجمعة';

  @override
  String get saturday => 'السبت';

  @override
  String get sunday => 'الأحد';

  @override
  String get mondayShort => 'اثن';

  @override
  String get tuesdayShort => 'ثلا';

  @override
  String get wednesdayShort => 'أرب';

  @override
  String get thursdayShort => 'خمي';

  @override
  String get fridayShort => 'جمع';

  @override
  String get saturdayShort => 'سبت';

  @override
  String get sundayShort => 'أحد';

  @override
  String get taperPlan => 'خطة التدرج';

  @override
  String get taperPlanDescription =>
      'استخدم مرحلة واحدة لجرعة ثابتة، أو عدة مراحل عندما تتغير الجرعة مع الوقت.';

  @override
  String get addPhase => 'إضافة مرحلة';

  @override
  String phase(Object number) {
    return 'المرحلة $number';
  }

  @override
  String get durationDays => 'المدة بالأيام';

  @override
  String get durationHint => 'فارغ يعني مستمر';

  @override
  String get removePhase => 'إزالة المرحلة';

  @override
  String get phaseOngoingDescription => 'مستمرة حتى تغيّرها';

  @override
  String get saveMedication => 'حفظ الدواء';

  @override
  String get nameRequired => 'أدخل اسم الدواء.';

  @override
  String get doseInvalid => 'أدخل جرعة أكبر من صفر.';

  @override
  String get timesRequired => 'أضف وقتاً واحداً على الأقل.';

  @override
  String get weekdaysRequired => 'اختر يوماً واحداً على الأقل.';

  @override
  String get durationInvalid => 'أدخل عدد أيام صحيحاً أكبر من صفر.';

  @override
  String get intervalInvalid => 'أدخل فاصلاً بين ١ و٢٤ ساعة.';

  @override
  String get pillsInvalid => 'أدخل صفراً أو أكثر من الحبوب.';

  @override
  String get endDateInvalid =>
      'يجب أن يكون تاريخ الانتهاء في تاريخ البدء أو بعده.';

  @override
  String get ongoingPhaseMustBeLast =>
      'يمكن أن تكون المرحلة الأخيرة فقط مستمرة.';

  @override
  String get atLeastOnePhase => 'أضف مرحلة واحدة على الأقل.';

  @override
  String get medicationSaved => 'تم حفظ الدواء.';

  @override
  String get medicationPaused => 'تم إيقاف الدواء مؤقتاً.';

  @override
  String get medicationResumed => 'تم استئناف الدواء.';

  @override
  String get medicationFinished => 'تم إنهاء الدواء.';

  @override
  String get medicationDeleted => 'تم حذف الدواء.';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get finish => 'إنهاء';

  @override
  String get deleteMedication => 'حذف الدواء';

  @override
  String get deleteMedicationBody =>
      'سيؤدي هذا إلى حذف الدواء وجدوله وسجل جرعاته. لا يمكن التراجع.';

  @override
  String get medicationDetailsTitle => 'الدواء';

  @override
  String get taperTimeline => 'الجدول الزمني للمراحل';

  @override
  String get currentPhase => 'المرحلة الحالية';

  @override
  String get pastPhase => 'مرحلة مكتملة';

  @override
  String get upcomingPhase => 'مرحلة قادمة';

  @override
  String get prescribedBy => 'وصفه';

  @override
  String prescribedOn(Object date) {
    return 'من زيارة بتاريخ $date';
  }

  @override
  String get refill => 'إعادة التعبئة';

  @override
  String pillsLeft(Object count) {
    return 'متبقي $count';
  }

  @override
  String get refillSoon => 'الكمية على وشك الانتهاء. خطط لإعادة التعبئة.';

  @override
  String get noPillsTracked => 'عدد الحبوب غير متتبع';

  @override
  String scheduleSummaryFixed(Object times) {
    return 'يومياً عند $times';
  }

  @override
  String scheduleSummaryInterval(Object hours, Object time) {
    return 'كل $hours ساعات من $time';
  }

  @override
  String scheduleSummaryWeekly(Object days, Object times) {
    return '$days عند $times';
  }

  @override
  String get noNotes => 'لا توجد ملاحظات';

  @override
  String get linkedVisit => 'الزيارة المرتبطة';

  @override
  String get notScheduled => 'غير مجدول';

  @override
  String get statusTimeline => 'حالة الدواء';

  @override
  String get durationAndPrescriber => 'التواريخ والطبيب الواصف';

  @override
  String startedOn(Object date) {
    return 'بدأ في $date';
  }

  @override
  String endsOn(Object date) {
    return 'ينتهي في $date';
  }

  @override
  String get doctorLabel => 'الطبيب';

  @override
  String get doctor => 'الأطباء';

  @override
  String get doctorsTitle => 'الأطباء';

  @override
  String get visitsTitle => 'الزيارات';

  @override
  String get addDoctor => 'إضافة طبيب';

  @override
  String get addVisit => 'إضافة زيارة';

  @override
  String get editDoctorTitle => 'تعديل الطبيب';

  @override
  String get newDoctorTitle => 'طبيب جديد';

  @override
  String get doctorName => 'اسم الطبيب';

  @override
  String get doctorNameHint => 'الاسم الكامل';

  @override
  String get specialty => 'التخصص';

  @override
  String get specialtyHint => 'مثال: الأمراض الجلدية';

  @override
  String get clinic => 'العيادة أو المستشفى';

  @override
  String get phone => 'الهاتف';

  @override
  String get address => 'العنوان';

  @override
  String get doctorNotes => 'ملاحظات';

  @override
  String get doctorDetailsTitle => 'الطبيب';

  @override
  String get visits => 'الزيارات';

  @override
  String get prescribedMedications => 'الأدوية الموصوفة';

  @override
  String get noVisits => 'لا توجد زيارات بعد';

  @override
  String get noVisitsBody => 'ستظهر الزيارات مع هذا الطبيب هنا.';

  @override
  String get noMedications => 'لا توجد أدوية بعد';

  @override
  String get noMedicationsBody =>
      'ستظهر الأدوية المرتبطة بزيارات هذا الطبيب هنا.';

  @override
  String get deleteDoctor => 'حذف الطبيب';

  @override
  String get deleteDoctorBody =>
      'هذا الطبيب مرتبط بزيارات أو أدوية. أزل هذه الروابط أولاً.';

  @override
  String get doctorSaved => 'تم حفظ الطبيب.';

  @override
  String get doctorDeleted => 'تم حذف الطبيب.';

  @override
  String get nameRequiredShort => 'أدخل اسماً.';

  @override
  String get noDoctorsTitle => 'لا يوجد أطباء بعد';

  @override
  String get noDoctorsBody => 'أضف طبيبك لربط الزيارات والوصفات.';

  @override
  String get newVisitTitle => 'زيارة جديدة';

  @override
  String get editVisitTitle => 'تعديل الزيارة';

  @override
  String get visitDetailsTitle => 'تفاصيل الزيارة';

  @override
  String get visitDate => 'تاريخ الزيارة';

  @override
  String get chooseDoctor => 'اختر طبيباً';

  @override
  String get visitReason => 'السبب أو التشخيص';

  @override
  String get visitReasonHint => 'مثال: متابعة';

  @override
  String get visitNotes => 'ملاحظات الطبيب';

  @override
  String get prescriptionPhotos => 'صور الوصفة';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromLibrary => 'الاختيار من المكتبة';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get photoRemoved => 'تمت إزالة الصورة.';

  @override
  String get nextVisitDate => 'الزيارة القادمة';

  @override
  String get noNextVisit => 'لا توجد زيارة قادمة';

  @override
  String get nextVisitReminderNote => 'سيتم تذكيرك قبل يوم واحد.';

  @override
  String get saveVisit => 'حفظ الزيارة';

  @override
  String get visitDateRequired => 'اختر تاريخاً.';

  @override
  String get doctorRequired => 'اختر طبيباً.';

  @override
  String get visitSaved => 'تم حفظ الزيارة.';

  @override
  String get visitDeleted => 'تم حذف الزيارة.';

  @override
  String get deleteVisit => 'حذف الزيارة';

  @override
  String get deleteVisitBody =>
      'ستُحذف الزيارة وصورها. ستبقى الأدوية المرتبطة في سجلك.';

  @override
  String get viewPhoto => 'عرض صورة الوصفة';

  @override
  String photoCount(Object count) {
    return '$count صور';
  }

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get noVisitsTitle => 'لا توجد زيارات بعد';

  @override
  String get noVisitsYetBody => 'أضف زيارة للاحتفاظ بوصفاتك وملاحظاتك معاً.';

  @override
  String get addDoctorFirst => 'أضف طبيباً أولاً';

  @override
  String get addDoctorFirstBody =>
      'تحتاج الزيارة إلى طبيب. أضف طبيباً للمتابعة.';

  @override
  String get prescribeMedication => 'إضافة دواء من هذه الزيارة';

  @override
  String get linkedToThisVisit => 'مرتبط بهذه الزيارة';

  @override
  String get photoPickerFailed => 'تعذر فتح منتقي الصور.';

  @override
  String get photoSaveFailed => 'تعذر حفظ الصورة.';

  @override
  String get historyTitle => 'السجل';

  @override
  String get adherence => 'الالتزام';

  @override
  String adherencePercent(Object percent) {
    return '$percent% التزام';
  }

  @override
  String get adherenceDescription =>
      'الجرعات المتناولة من كل الجرعات المستحقة هذا الشهر.';

  @override
  String get previousMonth => 'الشهر السابق';

  @override
  String get nextMonth => 'الشهر التالي';

  @override
  String get legend => 'الدليل';

  @override
  String get calendarTaken => 'تم تناول الكل';

  @override
  String get calendarMissed => 'جرعة فاتت';

  @override
  String get calendarSkipped => 'جرعة تم تخطيها';

  @override
  String get calendarFuture => 'قادمة';

  @override
  String get dayDetailsTitle => 'تفاصيل اليوم';

  @override
  String get noHistoryTitle => 'لا يوجد سجل بعد';

  @override
  String get noHistoryBody => 'ستظهر هنا الجرعات التي تتناولها أو تتخطاها.';

  @override
  String get doses => 'الجرعات';

  @override
  String doseSummary(Object missed, Object skipped, Object taken) {
    return '$taken تم تناولها · $skipped تم تخطيها · $missed فاتت';
  }

  @override
  String get noDosesThatDay => 'لم تكن هناك جرعات مجدولة في هذا اليوم.';

  @override
  String get adherenceUnavailable => 'لا توجد جرعات مستحقة بعد';

  @override
  String get searchTitle => 'بحث';

  @override
  String get searchHint => 'الأدوية والأطباء والزيارات';

  @override
  String get clear => 'مسح';

  @override
  String get searchEmptyTitle => 'ابحث في سجلاتك';

  @override
  String get searchEmptyBody => 'اعثر على دواء أو طبيب أو زيارة.';

  @override
  String get noSearchResultsTitle => 'لا نتائج';

  @override
  String get noSearchResultsBody => 'جرّب اسماً أو كلمة أخرى.';

  @override
  String get searchMedications => 'الأدوية';

  @override
  String get searchDoctors => 'الأطباء';

  @override
  String get searchVisits => 'الزيارات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get accessibility => 'إمكانية الوصول';

  @override
  String get largeText => 'نص أكبر';

  @override
  String get largeTextDescription => 'زيادة حجم النص في التطبيق كله.';

  @override
  String get security => 'الخصوصية والأمان';

  @override
  String get appLock => 'قفل التطبيق';

  @override
  String get appLockDescription => 'اطلب البصمة أو رمز الجهاز لفتح التطبيق.';

  @override
  String get privacy => 'إخفاء الأسماء على شاشة القفل';

  @override
  String get privacyDescription => 'تُخفى أسماء الأدوية في الإشعارات.';

  @override
  String get appLockEnabled => 'تم تفعيل قفل التطبيق.';

  @override
  String get appLockDisabled => 'تم إيقاف قفل التطبيق.';

  @override
  String get appLockUnavailable => 'لم يتم إعداد قفل آمن لشاشة هذا الجهاز.';

  @override
  String get authFailed => 'فشل التحقق.';

  @override
  String get unlockTitle => 'فتح متتبع الأدوية';

  @override
  String get unlockButton => 'فتح';

  @override
  String get unlockReason => 'تحقق من هويتك لعرض سجلات أدويتك.';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsDescription =>
      'تذكيرات الجرعات وتنبيهات إعادة التعبئة.';

  @override
  String get notificationsAllowed => 'الإشعارات مسموحة';

  @override
  String get notificationsDenied => 'الإشعارات متوقفة';

  @override
  String get notificationsDeniedBody => 'اسمح بالإشعارات حتى تصلك التذكيرات.';

  @override
  String get allowNotifications => 'السماح بالإشعارات';

  @override
  String get exactAlarms => 'المنبهات الدقيقة';

  @override
  String get exactAlarmsDescription =>
      'مطلوبة لتصل التذكيرات في وقتها المحدد تماماً.';

  @override
  String get exactAlarmsAllowed => 'المنبهات الدقيقة مسموحة';

  @override
  String get exactAlarmsDenied => 'المنبهات الدقيقة متوقفة';

  @override
  String get allowExactAlarms => 'السماح بالمنبهات الدقيقة';

  @override
  String get notificationsPermissionGranted => 'تم منح إذن الإشعارات.';

  @override
  String get exactAlarmPermissionDenied =>
      'المنبهات الدقيقة ما زالت متوقفة. قد تتأخر التذكيرات.';

  @override
  String get notificationsOffSnack =>
      'الإشعارات متوقفة. اسمح بها من إعدادات النظام.';

  @override
  String get alertSound => 'صوت التنبيه';

  @override
  String get alertSoundDescription => 'اختر النغمة وسلوك تنبيهات الجرعات.';

  @override
  String get alertSoundPolite => 'لطيف';

  @override
  String get alertSoundSystem => 'صوت النظام الافتراضي';

  @override
  String get alertSoundVibration => 'اهتزاز فقط';

  @override
  String get alertSoundHint =>
      'تستخدم التنبيهات مستوى صوت المنبه. تأكد من أنه غير مكتوم، واسمح لهذا التطبيق في وضع عدم الإزعاج إذا أردت تنبيهات ليلاً.';

  @override
  String get alertKeepRinging => 'استمر بالرنين حتى أستجيب';

  @override
  String get alertKeepRingingDescription =>
      'يتكرر التنبيه حتى تضغط «تم التناول» أو «تأجيل» أو «تخطي».';

  @override
  String get alertVibrate => 'اهتزاز';

  @override
  String get alertVibrateDescription => 'اهتزاز مع تنبيهات الجرعات.';

  @override
  String get sendTestAlert => 'إرسال تنبيه تجريبي';

  @override
  String get alertTestTitle => 'تنبيه تجريبي';

  @override
  String get alertTestBody => 'هكذا سيبدو تنبيه جرعتك.';

  @override
  String get alertTestSent => 'تم إرسال التنبيه التجريبي.';

  @override
  String get alertTestFailed => 'تعذر إرسال التنبيه التجريبي.';

  @override
  String get batteryGuidance => 'تحسين البطارية';

  @override
  String get batteryGuidanceDescription =>
      'حافظ على توقيت التذكيرات على أندرويد.';

  @override
  String get batteryGuidanceTitle => 'حافظ على توقيت التذكيرات';

  @override
  String get batteryGuidanceBody =>
      'قد يؤخر أندرويد الإشعارات المجدولة لتوفير البطارية. لتقليل التأخير، اسمح لهذا التطبيق بالعمل دون قيود البطارية.';

  @override
  String get batteryGuidanceSteps =>
      'افتح إعدادات النظام، اختر التطبيقات، ثم متتبع الأدوية، ثم البطارية واختر غير مُقيّد. على بعض الأجهزة، أوقف البطارية التكيفية لهذا التطبيق أيضاً.';

  @override
  String get batteryGuidanceHint =>
      'تساعد المنبهات الدقيقة والبطارية غير المقيّدة، لكن قد تطبق الشركات المصنعة قيوداً خاصة بها.';

  @override
  String get data => 'البيانات';

  @override
  String get reports => 'تقرير الطبيب';

  @override
  String get reportsDescription =>
      'أنشئ ملف PDF يحتوي الأدوية الحالية وسجل الجرعات.';

  @override
  String get backup => 'نسخ احتياطي';

  @override
  String get backupDescription => 'شارك أو احفظ ملف ZIP بسجلاتك وصور الوصفات.';

  @override
  String get backupCreated => 'تم إنشاء النسخة الاحتياطية.';

  @override
  String get backupFailed => 'تعذر إنشاء النسخة الاحتياطية.';

  @override
  String get restore => 'استعادة نسخة';

  @override
  String get restoreDescription => 'استبدل سجلاتك الحالية بملف نسخة احتياطية.';

  @override
  String get restoreConfirmTitle => 'استعادة هذه النسخة؟';

  @override
  String get restoreConfirmBody =>
      'ستُستبدل سجلاتك الحالية وسجل الجرعات والصور. لا يمكن التراجع.';

  @override
  String get restoreAction => 'استعادة';

  @override
  String get restoreSuccess => 'تمت استعادة النسخة الاحتياطية.';

  @override
  String get restoreFailed => 'تعذر استعادة هذه النسخة.';

  @override
  String get invalidBackup =>
      'هذا الملف ليس نسخة احتياطية صالحة من متتبع الأدوية.';

  @override
  String get about => 'حول';

  @override
  String get aboutApp => 'حول متتبع الأدوية';

  @override
  String get aboutDescription =>
      'رفيق خاص يعمل دون اتصال لتذكير الأدوية والتدرج. بلا حساب، بلا تحليلات، بلا شبكة.';

  @override
  String get versionLabel => 'الإصدار ١.٠.٠';

  @override
  String get license => 'ترخيص المصدر المفتوح';

  @override
  String get licenseDescription => 'يُصدر متتبع الأدوية تحت ترخيص MIT.';

  @override
  String get thirdPartyLicenses => 'تراخيص الأطراف الثالثة';

  @override
  String get alertToneCredit => 'نغمة التنبيه: Notifications من akx (CC0)';

  @override
  String get madeFor => 'صُنع للوضوح والخصوصية وروتين أكثر أماناً.';

  @override
  String get reportsTitle => 'تقرير الطبيب';

  @override
  String get dateRange => 'النطاق الزمني';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get statusLabel => 'الحالة';

  @override
  String get fromDate => 'من';

  @override
  String get toDate => 'إلى';

  @override
  String get generateReport => 'مشاركة تقرير PDF';

  @override
  String get reportNoData => 'أضف دواءً أو سجل جرعات قبل إنشاء تقرير.';

  @override
  String get reportFailed => 'تعذر إنشاء تقرير PDF.';

  @override
  String get currentMedications => 'الأدوية الحالية';

  @override
  String get doseHistory => 'سجل الجرعات';

  @override
  String generatedOn(Object date) {
    return 'أُنشئ في $date';
  }

  @override
  String reportMedicationLine(Object dose, Object schedule) {
    return '$dose · $schedule';
  }

  @override
  String get reportPage => 'صفحة';

  @override
  String get reportFor => 'تقرير الأدوية';

  @override
  String get noDoseHistoryInRange => 'لا يوجد سجل جرعات في هذا النطاق.';

  @override
  String get backupShareText => 'نسخة احتياطية من متتبع الأدوية';

  @override
  String get backupSubject => 'نسخة احتياطية من متتبع الأدوية';

  @override
  String get notificationChannelMedication => 'تذكيرات الجرعات';

  @override
  String get notificationChannelMedicationDescription =>
      'تذكيرات دقيقة للجرعات المجدولة.';

  @override
  String get notificationChannelRefill => 'تذكيرات إعادة التعبئة';

  @override
  String get notificationChannelRefillDescription =>
      'تنبيهات عند انخفاض كمية الحبوب.';

  @override
  String get notificationChannelVisit => 'تذكيرات الزيارات';

  @override
  String get notificationChannelVisitDescription =>
      'تذكيرات بزيارات الطبيب القادمة.';

  @override
  String notificationTitle(Object name) {
    return 'حان وقت $name';
  }

  @override
  String notificationBody(Object dose, Object time) {
    return '$dose · $time';
  }

  @override
  String notificationBodyWithNote(Object dose, Object note, Object time) {
    return '$dose · $time · $note';
  }

  @override
  String get notificationPrivacyTitle => 'تذكير بدواء';

  @override
  String get notificationPrivacyBody => 'افتح التطبيق لعرض جدولك.';

  @override
  String notificationRepeatTitle(Object name) {
    return 'تذكير: $name';
  }

  @override
  String notificationRefillTitle(Object name) {
    return 'أعد تعبئة $name';
  }

  @override
  String notificationRefillBody(Object days) {
    return 'بقيت كمية تكفي حوالي $days أيام.';
  }

  @override
  String get notificationRefillPrivacyTitle => 'تذكير بإعادة التعبئة';

  @override
  String get notificationRefillPrivacyBody =>
      'كمية أحد الأدوية على وشك الانتهاء.';

  @override
  String get notificationVisitTitle => 'زيارة غداً';

  @override
  String notificationVisitBody(Object doctor) {
    return 'موعد مع $doctor.';
  }

  @override
  String get notificationVisitBodyNoDoctor => 'لديك زيارة طبيب غداً.';

  @override
  String get notifActionTaken => 'تم التناول';

  @override
  String get notifActionSnooze => 'تأجيل ١٠ دقائق';

  @override
  String get notifActionSkip => 'تخطي';

  @override
  String get notifActionStop => 'إيقاف';

  @override
  String get notifSnoozeTitle => 'تذكير مؤجل';

  @override
  String notifSnoozeBody(Object name) {
    return 'حان وقت $name';
  }

  @override
  String get widgetTitle => 'الجرعة القادمة';

  @override
  String get widgetNoDose => 'لا توجد جرعات قادمة';

  @override
  String get widgetNoDoseHint => 'افتح التطبيق لإضافة دواء.';

  @override
  String get widgetOpenApp => 'فتح متتبع الأدوية';

  @override
  String widgetUpdated(Object time) {
    return 'آخر تحديث $time';
  }

  @override
  String todayDate(Object date) {
    return 'اليوم، $date';
  }

  @override
  String get dateToday => 'اليوم';

  @override
  String dayPickerSemantics(Object date) {
    return 'اختيار $date';
  }

  @override
  String get settingsSemantics => 'فتح الإعدادات';

  @override
  String get searchSemantics => 'فتح البحث';

  @override
  String get closeSheetSemantics => 'إغلاق النافذة';

  @override
  String get discardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get discardChangesBody => 'لن تُحفظ تعديلاتك.';

  @override
  String get discard => 'تجاهل';

  @override
  String get keepEditing => 'متابعة التعديل';

  @override
  String get photoPermissionDenied =>
      'الوصول إلى الصور أو الكاميرا مرفوض. اسمح به من إعدادات النظام.';

  @override
  String get emptyNotes => 'لا توجد ملاحظات.';

  @override
  String get optional => 'اختياري';

  @override
  String get required => 'مطلوب';

  @override
  String todayRemaining(Object count) {
    return 'بقيت $count';
  }

  @override
  String get visitTomorrow => 'الزيارة القادمة غداً';

  @override
  String visitUpcoming(Object date) {
    return 'الزيارة القادمة $date';
  }

  @override
  String get showAll => 'عرض الكل';

  @override
  String get noPausedMedications => 'لا توجد أدوية متوقفة';

  @override
  String get noFinishedMedications => 'لا توجد أدوية منتهية';

  @override
  String get noActiveMedications => 'لا توجد أدوية حالية';

  @override
  String get medicationListEmptyBody => 'ستظهر الأدوية التي تضيفها هنا.';

  @override
  String get noRecordsYet => 'لا توجد سجلات بعد';

  @override
  String todaySummaryDate(Object date, Object weekday) {
    return '$weekday، $date';
  }

  @override
  String get refillAlerts => 'تنبيهات إعادة التعبئة';

  @override
  String get refillThresholdHint =>
      'سيتم تنبيهك عند بقاء كمية تكفي ثلاثة أيام تقريباً.';

  @override
  String get visitLinkedMedication => 'موصوف في هذه الزيارة';

  @override
  String get unlinkVisit => 'دون زيارة مرتبطة';

  @override
  String get permissionRequired => 'الإذن مطلوب';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get notAvailable => 'غير متاح على هذا الجهاز';

  @override
  String get allDone => 'تمت معالجة كل الجرعات';

  @override
  String get remainingDoses => 'الجرعات المتبقية اليوم';

  @override
  String get scheduleHelpFixed => 'الأوقات نفسها كل يوم.';

  @override
  String get scheduleHelpInterval => 'يتكرر باستمرار من وقت الجرعة الأولى.';

  @override
  String get scheduleHelpWeekly => 'فقط في أيام الأسبوع المختارة.';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get unsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get photoViewerHint => 'قرّب بإصبعيك';

  @override
  String get today => 'اليوم';

  @override
  String get visitAtClinic => 'العيادة';

  @override
  String get noSpecialty => 'دون تخصص';

  @override
  String get phoneNotAdded => 'لا يوجد رقم هاتف';

  @override
  String get addressNotAdded => 'لا يوجد عنوان';

  @override
  String get callError => 'تعذر بدء الاتصال.';

  @override
  String get appLockPrompt => 'أكّد لتفعيل قفل التطبيق.';

  @override
  String get appLockUnsupported => 'البصمة أو مصادقة الجهاز غير متاحة.';

  @override
  String get settingsSaved => 'تم تحديث الإعدادات.';

  @override
  String get notificationsRescheduled => 'تم تحديث التذكيرات.';

  @override
  String get phaseTimelineInactive => 'هذا الدواء غير نشط اليوم.';

  @override
  String doseNumber(Object number) {
    return 'الجرعة $number';
  }

  @override
  String searchResultCount(Object count) {
    return '$count نتيجة';
  }

  @override
  String get dayStatusMixed => 'فاتت بعض الجرعات';

  @override
  String get legendUpcoming => 'قادمة';

  @override
  String get progressPerfect => 'مكتمل';

  @override
  String widgetDate(Object date) {
    return '$date';
  }

  @override
  String get pdfFooter =>
      'أُنشئ هذا التقرير من سجلات المستخدم. وهو ليس نصيحة طبية.';

  @override
  String get refillOneDay => 'بقيت كمية تكفي يوماً واحداً تقريباً.';

  @override
  String get permissionExplain =>
      'يستخدم متتبع الأدوية هذا الإذن فقط لإرسال التذكيرات التي تحددها.';

  @override
  String get reduceTransparency => 'تقليل الشفافية';

  @override
  String get reduceTransparencyDescription =>
      'الحفاظ على تعبئة الزجاج الداكنة نفسها دون ضبابية الخلفية.';

  @override
  String get glassQuality => 'جودة الزجاج';

  @override
  String get glassQualityDescription =>
      'الوضع الخفيف هو الأسلوب الأكثر سلاسة على الهواتف القديمة ويبدو شبيهاً بالوضع الكامل.';

  @override
  String get glassQualityLite => 'خفيف (موصى به)';

  @override
  String get glassQualityFull => 'كامل';

  @override
  String get animations => 'الرسوم المتحركة';

  @override
  String get animationsDescription =>
      'الوضع المخفف يقصّر الدخول ويوقف الحركة الاختيارية الخاملة.';

  @override
  String get animationsFull => 'كاملة';

  @override
  String get animationsReduced => 'مخففة';

  @override
  String get maxRefreshRate => 'أقصى معدل تحديث';

  @override
  String get maxRefreshRateDescription =>
      'تلقائي يطلب معدلاً عالياً في الوضع الكامل فقط.';

  @override
  String get refreshAuto => 'تلقائي';

  @override
  String get refreshSixty => '60 هرتز';

  @override
  String get noDosesTodayRow => 'لا توجد جرعات اليوم';

  @override
  String get addFirstMedication => 'أضف دواءك الأول';

  @override
  String get nextDose => 'الجرعة التالية';

  @override
  String get noDoses => 'لا توجد جرعات';

  @override
  String get minutesShort => 'د';

  @override
  String get hoursShort => 'س';

  @override
  String takenCountOfTotal(String taken, String total) {
    return '$taken من $total تم أخذها';
  }

  @override
  String get skipDoseTitle => 'تخطي هذه الجرعة؟';

  @override
  String get skipDoseBody => 'سيتم تسجيلها كمتخطاة.';

  @override
  String get activeMedicationsLabel => 'الأدوية النشطة';

  @override
  String get nextVisitLabel => 'الزيارة التالية';

  @override
  String get sheetHandleSemantics => 'توسيع أو طي اللوحة';

  @override
  String get undo => 'تراجع';

  @override
  String get noticeTitle => 'من فضلك اقرأ قبل البدء';

  @override
  String get noticeBody1 =>
      'تم إنشاء هذا التطبيق بمساعدة الذكاء الاصطناعي (Vibe Coding). وهو مجاني ومفتوح المصدر ويُقدَّم «كما هو» دون أي ضمان.';

  @override
  String get noticeBody2 =>
      'هو مجرد أداة تذكير ولا يمكن الاعتماد عليه بنسبة 100%. قد تحدث أخطاء من أي نوع: تأخر الإشعارات أو عدم ظهورها، أو أخطاء في الجداول، أو بسبب إعدادات البطارية والإشعارات في هاتفك، أو أخطاء برمجية، وغير ذلك.';

  @override
  String get noticeBody3 =>
      'جرّبه أولاً بأدويتك وتابعه بنفسك بشكل شخصي. واحتفظ دائماً بوسيلة أخرى لتذكّر جرعاتك (منبّه، أحد أفراد أسرتك، أو الصيدلي).';

  @override
  String get noticeBody4 =>
      'لا يغني عن تعليمات طبيبك. لا تتخطَّ جرعة ولا تغيّرها بسبب هذا التطبيق.';

  @override
  String get noticeBody5 =>
      'المطوّر غير مسؤول عن أي جرعة فائتة أو ضرر أو خسارة ناتجة عن استخدام التطبيق أو الاعتماد عليه.';

  @override
  String get noticeAccept => 'أفهم ذلك وأوافق';

  @override
  String get noticeScrollHint => 'مرّر إلى النهاية للمتابعة';

  @override
  String get importantNotice => 'تنبيه مهم';

  @override
  String get importantNoticeDescription =>
      'كيف ينبغي استخدام تطبيق التذكير هذا.';

  @override
  String noticeAcceptedOn(String date) {
    return 'تم القبول في $date';
  }

  @override
  String get settingsReminderFooter => 'للتذكير فقط. ليس نصيحة طبية.';

  @override
  String get developer => 'المطوّر';

  @override
  String get developerName => 'Mostafa Hegazy';

  @override
  String get openSource => 'مفتوح المصدر';

  @override
  String get github => 'GitHub';

  @override
  String get facebook => 'Facebook';

  @override
  String get couldNotOpenLink => 'تعذر فتح الرابط';

  @override
  String openLink(String name) {
    return 'فتح $name';
  }

  @override
  String get developerLinksSemantics => 'روابط المطوّر';

  @override
  String get undoDoseTitle => 'التراجع عن هذه الجرعة؟';

  @override
  String undoDoseBody(String medication, String dose, String time) {
    return 'سيتم تسجيل «$medication · $dose» (أُخذت الساعة $time) على أنها لم تُؤخذ. إذا كنت قد أخذتها فعلاً فلا تتراجع: أخذها مرة أخرى قد يسبب جرعة مضاعفة. تابع فقط إذا كنت لم تأخذها.';
  }

  @override
  String get undoDoseConfirm => 'نعم، لم آخذها';

  @override
  String get undoSkipTitle => 'التراجع عن التخطي؟';

  @override
  String get undoSkipBody => 'ستعود هذه الجرعة إلى جدولك.';

  @override
  String get undoSkipConfirm => 'التراجع عن التخطي';

  @override
  String get undoSkip => 'التراجع عن التخطي';

  @override
  String get doseMarkedTaken => 'تم تسجيل الجرعة كمأخوذة';

  @override
  String get doseMarkedSkipped => 'تم تسجيل الجرعة كمتخطاة';

  @override
  String get doseRestored => 'تمت إعادة الجرعة إلى جدولك';

  @override
  String get undoDoseFailed => 'تعذر التراجع عن الجرعة.';

  @override
  String blisterFilledSemantics(String filled, String total) {
    return '$filled من $total خانات ممتلئة';
  }

  @override
  String get blisterEmptySlotSemantics => 'خانة فارغة، أضف دواءً';

  @override
  String blisterOverflow(String count) {
    return '+$count';
  }

  @override
  String dayArcSemantics(String time, String doses, String taken) {
    return 'الخط الزمني لليوم، الآن $time، $doses جرعات، $taken تم أخذها';
  }

  @override
  String dayArcDoseChip(String medication, String time) {
    return '$medication · $time';
  }
}
