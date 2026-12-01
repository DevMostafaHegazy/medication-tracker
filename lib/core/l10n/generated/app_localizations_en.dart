// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Medication Tracker';

  @override
  String get appTagline =>
      'Your medication schedule, kept private on this device.';

  @override
  String get disclaimerTitle => 'A reminder tool';

  @override
  String get disclaimerBody =>
      'This app is a reminder tool only and does not replace your doctor\'s instructions.';

  @override
  String get disclaimerPoint1 => 'Follow the dose your doctor prescribed.';

  @override
  String get disclaimerPoint2 =>
      'Never change or stop treatment without medical advice.';

  @override
  String get disclaimerPoint3 =>
      'Contact emergency services for urgent medical help.';

  @override
  String get acceptAndContinue => 'Accept and continue';

  @override
  String get todayTab => 'Today';

  @override
  String get medicationsTab => 'Medications';

  @override
  String get recordsTab => 'Records';

  @override
  String get historyTab => 'History';

  @override
  String get settingsTab => 'Settings';

  @override
  String get todayTitle => 'Today';

  @override
  String get weekLabel => 'Week';

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get selectDate => 'Select date';

  @override
  String get progressLabel => 'Daily progress';

  @override
  String takenOfTotal(Object taken, Object total) {
    return '$taken of $total doses';
  }

  @override
  String get morning => 'Morning';

  @override
  String get midday => 'Mid-day';

  @override
  String get evening => 'Evening';

  @override
  String get night => 'Night';

  @override
  String get taken => 'Taken';

  @override
  String get takenLowercase => 'taken';

  @override
  String get skip => 'Skip';

  @override
  String get snooze => 'Snooze 10 min';

  @override
  String get late => 'Late';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get skipped => 'Skipped';

  @override
  String get missed => 'Missed';

  @override
  String doseAtTime(Object dose, Object time) {
    return '$dose at $time';
  }

  @override
  String takenAtTime(Object time) {
    return 'Taken at $time';
  }

  @override
  String skippedAtTime(Object time) {
    return 'Skipped at $time';
  }

  @override
  String get noDosesTodayTitle => 'No doses scheduled';

  @override
  String get noDosesTodayBody =>
      'Add a medication to see reminders and track each dose.';

  @override
  String get noDosesForDateTitle => 'Nothing scheduled';

  @override
  String get noDosesForDateBody => 'There are no doses for this date.';

  @override
  String get addMedication => 'Add medication';

  @override
  String get todayProgressSemantics => 'Daily medication progress';

  @override
  String phaseCount(Object current, Object total) {
    return 'Phase $current of $total';
  }

  @override
  String get currentDose => 'Current dose';

  @override
  String get asNeeded => 'As prescribed';

  @override
  String get cannotOpenPhone => 'No phone app available for this number.';

  @override
  String callDoctor(Object name) {
    return 'Call $name';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get remove => 'Remove';

  @override
  String get edit => 'Edit';

  @override
  String get done => 'Done';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get searchTooltip => 'Search';

  @override
  String get addTooltip => 'Add';

  @override
  String get backTooltip => 'Back';

  @override
  String get moreTooltip => 'More actions';

  @override
  String get checkRequiredFields => 'Check the highlighted fields.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorNotFound => 'This item no longer exists.';

  @override
  String get medicationDetailsSection => 'Medication details';

  @override
  String get medications => 'Medications';

  @override
  String get medicationsTitle => 'Medications';

  @override
  String get current => 'Current';

  @override
  String get finished => 'Finished';

  @override
  String get paused => 'Paused';

  @override
  String get active => 'Active';

  @override
  String get addMedicationTitle => 'New medication';

  @override
  String get editMedicationTitle => 'Edit medication';

  @override
  String get medicationName => 'Medication name';

  @override
  String get medicationNameHint => 'For example, Prednisone';

  @override
  String get dose => 'Dose';

  @override
  String get unit => 'Unit';

  @override
  String get doseUnit => 'Dose unit';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint => 'Before food, with water…';

  @override
  String get beforeFood => 'Before food';

  @override
  String get afterFood => 'After food';

  @override
  String get withFood => 'With food';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'End date';

  @override
  String get ongoing => 'Ongoing';

  @override
  String get noEndDate => 'No end date';

  @override
  String get linkVisit => 'Link to visit';

  @override
  String get noVisit => 'No visit';

  @override
  String get pillsRemaining => 'Pills remaining';

  @override
  String get pillsRemainingHint => 'Optional';

  @override
  String get accentColor => 'Card color';

  @override
  String get schedule => 'Schedule';

  @override
  String get scheduleType => 'Schedule type';

  @override
  String get fixedTimes => 'Fixed times';

  @override
  String get everyXHours => 'Every X hours';

  @override
  String get specificDays => 'Specific days';

  @override
  String get times => 'Times';

  @override
  String get addTime => 'Add time';

  @override
  String everyHours(Object hours) {
    return 'Every $hours hours';
  }

  @override
  String get intervalHours => 'Interval (hours)';

  @override
  String get firstDoseTime => 'First dose time';

  @override
  String get daysOfWeek => 'Days of the week';

  @override
  String get monday => 'Mon';

  @override
  String get tuesday => 'Tue';

  @override
  String get wednesday => 'Wed';

  @override
  String get thursday => 'Thu';

  @override
  String get friday => 'Fri';

  @override
  String get saturday => 'Sat';

  @override
  String get sunday => 'Sun';

  @override
  String get mondayShort => 'Mon';

  @override
  String get tuesdayShort => 'Tue';

  @override
  String get wednesdayShort => 'Wed';

  @override
  String get thursdayShort => 'Thu';

  @override
  String get fridayShort => 'Fri';

  @override
  String get saturdayShort => 'Sat';

  @override
  String get sundayShort => 'Sun';

  @override
  String get taperPlan => 'Taper plan';

  @override
  String get taperPlanDescription =>
      'Use one phase for a steady dose, or several phases when your dose changes over time.';

  @override
  String get addPhase => 'Add phase';

  @override
  String phase(Object number) {
    return 'Phase $number';
  }

  @override
  String get durationDays => 'Duration in days';

  @override
  String get durationHint => 'Empty means ongoing';

  @override
  String get removePhase => 'Remove phase';

  @override
  String get phaseOngoingDescription => 'Ongoing until you change it';

  @override
  String get saveMedication => 'Save medication';

  @override
  String get nameRequired => 'Enter a medication name.';

  @override
  String get doseInvalid => 'Enter a dose greater than zero.';

  @override
  String get timesRequired => 'Add at least one time.';

  @override
  String get weekdaysRequired => 'Choose at least one day.';

  @override
  String get durationInvalid =>
      'Enter a whole number of days greater than zero.';

  @override
  String get intervalInvalid => 'Enter an interval between 1 and 24 hours.';

  @override
  String get pillsInvalid => 'Enter zero or more pills.';

  @override
  String get endDateInvalid => 'End date must be on or after the start date.';

  @override
  String get ongoingPhaseMustBeLast => 'Only the last phase can be ongoing.';

  @override
  String get atLeastOnePhase => 'Add at least one phase.';

  @override
  String get medicationSaved => 'Medication saved.';

  @override
  String get medicationPaused => 'Medication paused.';

  @override
  String get medicationResumed => 'Medication resumed.';

  @override
  String get medicationFinished => 'Medication finished.';

  @override
  String get medicationDeleted => 'Medication deleted.';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get finish => 'Finish';

  @override
  String get deleteMedication => 'Delete medication';

  @override
  String get deleteMedicationBody =>
      'This removes the medication, its schedule, and its dose history. This cannot be undone.';

  @override
  String get medicationDetailsTitle => 'Medication';

  @override
  String get taperTimeline => 'Phase timeline';

  @override
  String get currentPhase => 'Current phase';

  @override
  String get pastPhase => 'Completed phase';

  @override
  String get upcomingPhase => 'Upcoming phase';

  @override
  String get prescribedBy => 'Prescribed by';

  @override
  String prescribedOn(Object date) {
    return 'From the visit on $date';
  }

  @override
  String get refill => 'Refill';

  @override
  String pillsLeft(Object count) {
    return '$count left';
  }

  @override
  String get refillSoon => 'Running low. Plan a refill.';

  @override
  String get noPillsTracked => 'Pill count not tracked';

  @override
  String scheduleSummaryFixed(Object times) {
    return 'Daily at $times';
  }

  @override
  String scheduleSummaryInterval(Object hours, Object time) {
    return 'Every $hours hours from $time';
  }

  @override
  String scheduleSummaryWeekly(Object days, Object times) {
    return '$days at $times';
  }

  @override
  String get noNotes => 'No notes';

  @override
  String get linkedVisit => 'Linked visit';

  @override
  String get notScheduled => 'Not scheduled';

  @override
  String get statusTimeline => 'Medication status';

  @override
  String get durationAndPrescriber => 'Dates and prescriber';

  @override
  String startedOn(Object date) {
    return 'Started $date';
  }

  @override
  String endsOn(Object date) {
    return 'Ends $date';
  }

  @override
  String get doctorLabel => 'Doctor';

  @override
  String get doctor => 'Doctors';

  @override
  String get doctorsTitle => 'Doctors';

  @override
  String get visitsTitle => 'Visits';

  @override
  String get addDoctor => 'Add doctor';

  @override
  String get addVisit => 'Add visit';

  @override
  String get editDoctorTitle => 'Edit doctor';

  @override
  String get newDoctorTitle => 'New doctor';

  @override
  String get doctorName => 'Doctor\'s name';

  @override
  String get doctorNameHint => 'Full name';

  @override
  String get specialty => 'Specialty';

  @override
  String get specialtyHint => 'For example, Dermatology';

  @override
  String get clinic => 'Clinic or hospital';

  @override
  String get phone => 'Phone';

  @override
  String get address => 'Address';

  @override
  String get doctorNotes => 'Notes';

  @override
  String get doctorDetailsTitle => 'Doctor';

  @override
  String get visits => 'Visits';

  @override
  String get prescribedMedications => 'Prescribed medications';

  @override
  String get noVisits => 'No visits yet';

  @override
  String get noVisitsBody => 'Visits with this doctor will appear here.';

  @override
  String get noMedications => 'No medications yet';

  @override
  String get noMedicationsBody =>
      'Medications linked to this doctor\'s visits will appear here.';

  @override
  String get deleteDoctor => 'Delete doctor';

  @override
  String get deleteDoctorBody =>
      'This doctor has linked visits or medications. Remove those links first.';

  @override
  String get doctorSaved => 'Doctor saved.';

  @override
  String get doctorDeleted => 'Doctor deleted.';

  @override
  String get nameRequiredShort => 'Enter a name.';

  @override
  String get noDoctorsTitle => 'No doctors yet';

  @override
  String get noDoctorsBody =>
      'Add your doctor to link visits and prescriptions.';

  @override
  String get newVisitTitle => 'New visit';

  @override
  String get editVisitTitle => 'Edit visit';

  @override
  String get visitDetailsTitle => 'Visit details';

  @override
  String get visitDate => 'Visit date';

  @override
  String get chooseDoctor => 'Choose a doctor';

  @override
  String get visitReason => 'Reason or diagnosis';

  @override
  String get visitReasonHint => 'For example, follow-up';

  @override
  String get visitNotes => 'Doctor\'s notes';

  @override
  String get prescriptionPhotos => 'Prescription photos';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromLibrary => 'Choose from library';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get photoRemoved => 'Photo removed.';

  @override
  String get nextVisitDate => 'Next visit';

  @override
  String get noNextVisit => 'No next visit';

  @override
  String get nextVisitReminderNote => 'You will be reminded one day before.';

  @override
  String get saveVisit => 'Save visit';

  @override
  String get visitDateRequired => 'Choose a date.';

  @override
  String get doctorRequired => 'Choose a doctor.';

  @override
  String get visitSaved => 'Visit saved.';

  @override
  String get visitDeleted => 'Visit deleted.';

  @override
  String get deleteVisit => 'Delete visit';

  @override
  String get deleteVisitBody =>
      'The visit and its photos will be deleted. Linked medications will stay in your history.';

  @override
  String get viewPhoto => 'View prescription photo';

  @override
  String photoCount(Object count) {
    return '$count photos';
  }

  @override
  String get viewDetails => 'View details';

  @override
  String get noVisitsTitle => 'No visits yet';

  @override
  String get noVisitsYetBody =>
      'Add a visit to keep your prescriptions and notes together.';

  @override
  String get addDoctorFirst => 'Add a doctor first';

  @override
  String get addDoctorFirstBody =>
      'A visit needs a doctor. Add one to continue.';

  @override
  String get prescribeMedication => 'Add medication from this visit';

  @override
  String get linkedToThisVisit => 'Linked to this visit';

  @override
  String get photoPickerFailed => 'Could not open the photo picker.';

  @override
  String get photoSaveFailed => 'Could not save the photo.';

  @override
  String get historyTitle => 'History';

  @override
  String get adherence => 'Adherence';

  @override
  String adherencePercent(Object percent) {
    return '$percent% adherence';
  }

  @override
  String get adherenceDescription =>
      'Taken doses out of all doses due in this month.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get legend => 'Legend';

  @override
  String get calendarTaken => 'All taken';

  @override
  String get calendarMissed => 'Missed dose';

  @override
  String get calendarSkipped => 'Skipped dose';

  @override
  String get calendarFuture => 'Upcoming';

  @override
  String get dayDetailsTitle => 'Day details';

  @override
  String get noHistoryTitle => 'No history yet';

  @override
  String get noHistoryBody => 'Doses you take or skip will appear here.';

  @override
  String get doses => 'Doses';

  @override
  String doseSummary(Object missed, Object skipped, Object taken) {
    return '$taken taken · $skipped skipped · $missed missed';
  }

  @override
  String get noDosesThatDay => 'No doses were scheduled for this day.';

  @override
  String get adherenceUnavailable => 'No doses due yet';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchHint => 'Medications, doctors, visits';

  @override
  String get clear => 'Clear';

  @override
  String get searchEmptyTitle => 'Search your records';

  @override
  String get searchEmptyBody => 'Find a medication, doctor, or visit.';

  @override
  String get noSearchResultsTitle => 'No results';

  @override
  String get noSearchResultsBody => 'Try a different name or word.';

  @override
  String get searchMedications => 'Medications';

  @override
  String get searchDoctors => 'Doctors';

  @override
  String get searchVisits => 'Visits';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get accessibility => 'Accessibility';

  @override
  String get largeText => 'Larger text';

  @override
  String get largeTextDescription => 'Increase text size throughout the app.';

  @override
  String get security => 'Privacy and security';

  @override
  String get appLock => 'App lock';

  @override
  String get appLockDescription =>
      'Require biometrics or your device PIN to open the app.';

  @override
  String get privacy => 'Hide names on lock screen';

  @override
  String get privacyDescription =>
      'Medication names are hidden in notifications.';

  @override
  String get appLockEnabled => 'App lock enabled.';

  @override
  String get appLockDisabled => 'App lock disabled.';

  @override
  String get appLockUnavailable =>
      'This device does not have a secure screen lock configured.';

  @override
  String get authFailed => 'Authentication failed.';

  @override
  String get unlockTitle => 'Unlock Medication Tracker';

  @override
  String get unlockButton => 'Unlock';

  @override
  String get unlockReason => 'Authenticate to view your medication records.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsDescription => 'Dose reminders and refill alerts.';

  @override
  String get notificationsAllowed => 'Notifications are allowed';

  @override
  String get notificationsDenied => 'Notifications are off';

  @override
  String get notificationsDeniedBody =>
      'Allow notifications so reminders can reach you.';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get exactAlarms => 'Exact alarms';

  @override
  String get exactAlarmsDescription =>
      'Required for reminders at the exact scheduled time.';

  @override
  String get exactAlarmsAllowed => 'Exact alarms are allowed';

  @override
  String get exactAlarmsDenied => 'Exact alarms are off';

  @override
  String get allowExactAlarms => 'Allow exact alarms';

  @override
  String get notificationsPermissionGranted =>
      'Notification permission granted.';

  @override
  String get exactAlarmPermissionDenied =>
      'Exact alarms are still off. Reminders may arrive late.';

  @override
  String get notificationsOffSnack =>
      'Notifications are off. Allow them in system settings.';

  @override
  String get alertSound => 'Alert sound';

  @override
  String get alertSoundDescription =>
      'Choose the tone and how dose alerts behave.';

  @override
  String get alertSoundPolite => 'Polite';

  @override
  String get alertSoundSystem => 'System default';

  @override
  String get alertSoundVibration => 'Vibration only';

  @override
  String get alertSoundHint =>
      'Alerts use the alarm volume. Make sure it is not muted, and allow this app in Do Not Disturb if you want alerts at night.';

  @override
  String get alertKeepRinging => 'Keep ringing until I respond';

  @override
  String get alertKeepRingingDescription =>
      'The alert repeats until you press Taken, Snooze or Skip.';

  @override
  String get alertVibrate => 'Vibrate';

  @override
  String get alertVibrateDescription => 'Vibrate with dose alerts.';

  @override
  String get sendTestAlert => 'Send a test alert';

  @override
  String get alertTestTitle => 'Test alert';

  @override
  String get alertTestBody => 'This is how your dose alert will look.';

  @override
  String get alertTestSent => 'Test alert sent.';

  @override
  String get alertTestFailed => 'Could not send the test alert.';

  @override
  String get batteryGuidance => 'Battery optimization';

  @override
  String get batteryGuidanceDescription => 'Keep reminders on time on Android.';

  @override
  String get batteryGuidanceTitle => 'Keep reminders on time';

  @override
  String get batteryGuidanceBody =>
      'Android may delay scheduled notifications to save battery. To reduce delays, allow this app to run without battery restrictions.';

  @override
  String get batteryGuidanceSteps =>
      'Open system settings, choose Apps, find Medication Tracker, then Battery and select Unrestricted. On some devices, also disable adaptive battery for this app.';

  @override
  String get batteryGuidanceHint =>
      'Exact alarms and unrestricted battery both help, but device makers may still apply their own limits.';

  @override
  String get data => 'Data';

  @override
  String get reports => 'Doctor report';

  @override
  String get reportsDescription =>
      'Create a PDF with current medications and dose history.';

  @override
  String get backup => 'Back up data';

  @override
  String get backupDescription =>
      'Share or save a ZIP with your records and prescription photos.';

  @override
  String get backupCreated => 'Backup created.';

  @override
  String get backupFailed => 'Could not create the backup.';

  @override
  String get restore => 'Restore backup';

  @override
  String get restoreDescription =>
      'Replace your current records with a backup file.';

  @override
  String get restoreConfirmTitle => 'Restore this backup?';

  @override
  String get restoreConfirmBody =>
      'Your current records, dose history, and photos will be replaced. This cannot be undone.';

  @override
  String get restoreAction => 'Restore';

  @override
  String get restoreSuccess => 'Backup restored.';

  @override
  String get restoreFailed => 'Could not restore this backup.';

  @override
  String get invalidBackup =>
      'This file is not a valid Medication Tracker backup.';

  @override
  String get about => 'About';

  @override
  String get aboutApp => 'About Medication Tracker';

  @override
  String get aboutDescription =>
      'A private, offline medication and taper reminder companion. No account, no analytics, no network.';

  @override
  String get versionLabel => 'Version 1.0.0';

  @override
  String get license => 'Open-source license';

  @override
  String get licenseDescription =>
      'Medication Tracker is released under the MIT License.';

  @override
  String get thirdPartyLicenses => 'Third-party licenses';

  @override
  String get alertToneCredit => 'Alert tone: Notifications by akx (CC0)';

  @override
  String get madeFor => 'Built for clarity, privacy, and safer routines.';

  @override
  String get reportsTitle => 'Doctor report';

  @override
  String get dateRange => 'Date range';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get statusLabel => 'Status';

  @override
  String get fromDate => 'From';

  @override
  String get toDate => 'To';

  @override
  String get generateReport => 'Share PDF report';

  @override
  String get reportNoData =>
      'Add a medication or dose history before creating a report.';

  @override
  String get reportFailed => 'Could not create the PDF report.';

  @override
  String get currentMedications => 'Current medications';

  @override
  String get doseHistory => 'Dose history';

  @override
  String generatedOn(Object date) {
    return 'Generated $date';
  }

  @override
  String reportMedicationLine(Object dose, Object schedule) {
    return '$dose · $schedule';
  }

  @override
  String get reportPage => 'Page';

  @override
  String get reportFor => 'Medication report';

  @override
  String get noDoseHistoryInRange => 'No dose history in this range.';

  @override
  String get backupShareText => 'Medication Tracker backup';

  @override
  String get backupSubject => 'Medication Tracker backup';

  @override
  String get notificationChannelMedication => 'Dose reminders';

  @override
  String get notificationChannelMedicationDescription =>
      'Exact reminders for scheduled doses.';

  @override
  String get notificationChannelRefill => 'Refill reminders';

  @override
  String get notificationChannelRefillDescription =>
      'Alerts when your pill supply is low.';

  @override
  String get notificationChannelVisit => 'Visit reminders';

  @override
  String get notificationChannelVisitDescription =>
      'Reminders for upcoming doctor visits.';

  @override
  String notificationTitle(Object name) {
    return 'Time for $name';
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
  String get notificationPrivacyTitle => 'Medication reminder';

  @override
  String get notificationPrivacyBody => 'Open the app to see your schedule.';

  @override
  String notificationRepeatTitle(Object name) {
    return 'Reminder: $name';
  }

  @override
  String notificationRefillTitle(Object name) {
    return 'Refill $name';
  }

  @override
  String notificationRefillBody(Object days) {
    return 'About $days days of supply left.';
  }

  @override
  String get notificationRefillPrivacyTitle => 'Refill reminder';

  @override
  String get notificationRefillPrivacyBody => 'A medication is running low.';

  @override
  String get notificationVisitTitle => 'Visit tomorrow';

  @override
  String notificationVisitBody(Object doctor) {
    return 'Appointment with $doctor.';
  }

  @override
  String get notificationVisitBodyNoDoctor =>
      'You have a doctor\'s visit tomorrow.';

  @override
  String get notifActionTaken => 'Taken';

  @override
  String get notifActionSnooze => 'Snooze 10 min';

  @override
  String get notifActionSkip => 'Skip';

  @override
  String get notifActionStop => 'Stop';

  @override
  String get notifSnoozeTitle => 'Snoozed reminder';

  @override
  String notifSnoozeBody(Object name) {
    return 'Time for $name';
  }

  @override
  String get widgetTitle => 'Next dose';

  @override
  String get widgetNoDose => 'No upcoming doses';

  @override
  String get widgetNoDoseHint => 'Open the app to add a medication.';

  @override
  String get widgetOpenApp => 'Open Medication Tracker';

  @override
  String widgetUpdated(Object time) {
    return 'Updated $time';
  }

  @override
  String todayDate(Object date) {
    return 'Today, $date';
  }

  @override
  String get dateToday => 'Today';

  @override
  String dayPickerSemantics(Object date) {
    return 'Select $date';
  }

  @override
  String get settingsSemantics => 'Open settings';

  @override
  String get searchSemantics => 'Open search';

  @override
  String get closeSheetSemantics => 'Close sheet';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesBody => 'Your edits will not be saved.';

  @override
  String get discard => 'Discard';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get photoPermissionDenied =>
      'Photo or camera access is denied. Allow it in system settings.';

  @override
  String get emptyNotes => 'No notes added.';

  @override
  String get optional => 'Optional';

  @override
  String get required => 'Required';

  @override
  String todayRemaining(Object count) {
    return '$count remaining';
  }

  @override
  String get visitTomorrow => 'Next visit tomorrow';

  @override
  String visitUpcoming(Object date) {
    return 'Next visit $date';
  }

  @override
  String get showAll => 'Show all';

  @override
  String get noPausedMedications => 'No paused medications';

  @override
  String get noFinishedMedications => 'No finished medications';

  @override
  String get noActiveMedications => 'No current medications';

  @override
  String get medicationListEmptyBody => 'Medications you add will appear here.';

  @override
  String get noRecordsYet => 'No records yet';

  @override
  String todaySummaryDate(Object date, Object weekday) {
    return '$weekday, $date';
  }

  @override
  String get refillAlerts => 'Refill alerts';

  @override
  String get refillThresholdHint =>
      'You will be notified at about three days of supply left.';

  @override
  String get visitLinkedMedication => 'Prescribed at this visit';

  @override
  String get unlinkVisit => 'No linked visit';

  @override
  String get permissionRequired => 'Permission required';

  @override
  String get openSettings => 'Open settings';

  @override
  String get notAvailable => 'Not available on this device';

  @override
  String get allDone => 'All doses handled';

  @override
  String get remainingDoses => 'Doses left today';

  @override
  String get scheduleHelpFixed => 'The same times every day.';

  @override
  String get scheduleHelpInterval =>
      'Repeats continuously from the first dose time.';

  @override
  String get scheduleHelpWeekly => 'Only on the selected weekdays.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get photoViewerHint => 'Pinch to zoom';

  @override
  String get today => 'Today';

  @override
  String get visitAtClinic => 'Clinic';

  @override
  String get noSpecialty => 'No specialty';

  @override
  String get phoneNotAdded => 'No phone number';

  @override
  String get addressNotAdded => 'No address';

  @override
  String get callError => 'Could not start the call.';

  @override
  String get appLockPrompt => 'Confirm to enable app lock.';

  @override
  String get appLockUnsupported =>
      'Biometrics and device authentication are unavailable.';

  @override
  String get settingsSaved => 'Settings updated.';

  @override
  String get notificationsRescheduled => 'Reminders updated.';

  @override
  String get phaseTimelineInactive => 'This medication is not active today.';

  @override
  String doseNumber(Object number) {
    return 'Dose $number';
  }

  @override
  String searchResultCount(Object count) {
    return '$count results';
  }

  @override
  String get dayStatusMixed => 'Some doses missed';

  @override
  String get legendUpcoming => 'Upcoming';

  @override
  String get progressPerfect => 'Complete';

  @override
  String widgetDate(Object date) {
    return '$date';
  }

  @override
  String get pdfFooter =>
      'This report was generated from the user\'s records. It is not medical advice.';

  @override
  String get refillOneDay => 'About 1 day of supply left.';

  @override
  String get permissionExplain =>
      'Medication Tracker only uses this permission to deliver the reminders you schedule.';

  @override
  String get reduceTransparency => 'Reduce transparency';

  @override
  String get reduceTransparencyDescription =>
      'Keep the same dark glass fill without the backdrop blur.';

  @override
  String get glassQuality => 'Glass quality';

  @override
  String get glassQualityDescription =>
      'Lite is smoothest on older phones and looks almost identical to Full.';

  @override
  String get glassQualityLite => 'Lite (recommended)';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get animations => 'Animations';

  @override
  String get animationsDescription =>
      'Reduced shortens entrances and turns off optional idle motion.';

  @override
  String get animationsFull => 'Full';

  @override
  String get animationsReduced => 'Reduced';

  @override
  String get maxRefreshRate => 'Max refresh rate';

  @override
  String get maxRefreshRateDescription =>
      'Auto only requests a high rate in Full glass mode.';

  @override
  String get refreshAuto => 'Auto';

  @override
  String get refreshSixty => '60 Hz';

  @override
  String get noDosesTodayRow => 'No doses today';

  @override
  String get addFirstMedication => 'Add your first medication';

  @override
  String get nextDose => 'Next dose';

  @override
  String get noDoses => 'No doses';

  @override
  String get minutesShort => 'min';

  @override
  String get hoursShort => 'h';

  @override
  String takenCountOfTotal(String taken, String total) {
    return '$taken of $total taken';
  }

  @override
  String get skipDoseTitle => 'Skip this dose?';

  @override
  String get skipDoseBody => 'It will be recorded as skipped.';

  @override
  String get activeMedicationsLabel => 'Active medications';

  @override
  String get nextVisitLabel => 'Next visit';

  @override
  String get sheetHandleSemantics => 'Expand or collapse the sheet';

  @override
  String get undo => 'Undo';

  @override
  String get noticeTitle => 'Please read before you start';

  @override
  String get noticeBody1 =>
      'This app was built with AI-assisted “vibe coding”. It is free, open source, and provided “as is” without any warranty.';

  @override
  String get noticeBody2 =>
      'It is only a reminder tool. It cannot be relied on 100%. Errors of any kind may happen: late or missed notifications, wrong schedules, phone battery or notification settings, software bugs, and more.';

  @override
  String get noticeBody3 =>
      'Test it first with your own medications and follow it personally. Always keep another way to remember your doses (an alarm, a family member, your pharmacist).';

  @override
  String get noticeBody4 =>
      'It does not replace your doctor\'s instructions. Never skip or change a dose because of this app.';

  @override
  String get noticeBody5 =>
      'The developer is not responsible for any missed dose, harm, or damage resulting from using or relying on this app.';

  @override
  String get noticeAccept => 'I understand and accept';

  @override
  String get noticeScrollHint => 'Scroll to the end to continue';

  @override
  String get importantNotice => 'Important notice';

  @override
  String get importantNoticeDescription =>
      'How this reminder app should be used.';

  @override
  String noticeAcceptedOn(String date) {
    return 'Accepted on $date';
  }

  @override
  String get settingsReminderFooter => 'Reminder only. Not medical advice.';

  @override
  String get developer => 'Developer';

  @override
  String get developerName => 'Mostafa Hegazy';

  @override
  String get openSource => 'Open source';

  @override
  String get github => 'GitHub';

  @override
  String get facebook => 'Facebook';

  @override
  String get couldNotOpenLink => 'Could not open the link';

  @override
  String openLink(String name) {
    return 'Open $name';
  }

  @override
  String get developerLinksSemantics => 'Developer links';

  @override
  String get undoDoseTitle => 'Undo this dose?';

  @override
  String undoDoseBody(String medication, String dose, String time) {
    return 'This will mark “$medication · $dose” (taken at $time) as NOT taken. If you really took it, do not undo it: taking it again could cause a double dose. Only continue if you did NOT take it.';
  }

  @override
  String get undoDoseConfirm => 'Yes, I did not take it';

  @override
  String get undoSkipTitle => 'Undo skip?';

  @override
  String get undoSkipBody => 'This will return the dose to your schedule.';

  @override
  String get undoSkipConfirm => 'Undo skip';

  @override
  String get undoSkip => 'Undo skip';

  @override
  String get doseMarkedTaken => 'Dose marked as taken';

  @override
  String get doseMarkedSkipped => 'Dose marked as skipped';

  @override
  String get doseRestored => 'Dose restored to your schedule';

  @override
  String get undoDoseFailed => 'Could not undo the dose.';

  @override
  String blisterFilledSemantics(String filled, String total) {
    return '$filled of $total slots filled';
  }

  @override
  String get blisterEmptySlotSemantics => 'Empty slot, add medication';

  @override
  String blisterOverflow(String count) {
    return '+$count';
  }

  @override
  String dayArcSemantics(String time, String doses, String taken) {
    return 'Day timeline, now $time, $doses doses, $taken taken';
  }

  @override
  String dayArcDoseChip(String medication, String time) {
    return '$medication · $time';
  }
}
