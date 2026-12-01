import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication Tracker'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your medication schedule, kept private on this device.'**
  String get appTagline;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'A reminder tool'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This app is a reminder tool only and does not replace your doctor\'s instructions.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerPoint1.
  ///
  /// In en, this message translates to:
  /// **'Follow the dose your doctor prescribed.'**
  String get disclaimerPoint1;

  /// No description provided for @disclaimerPoint2.
  ///
  /// In en, this message translates to:
  /// **'Never change or stop treatment without medical advice.'**
  String get disclaimerPoint2;

  /// No description provided for @disclaimerPoint3.
  ///
  /// In en, this message translates to:
  /// **'Contact emergency services for urgent medical help.'**
  String get disclaimerPoint3;

  /// No description provided for @acceptAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Accept and continue'**
  String get acceptAndContinue;

  /// No description provided for @todayTab.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayTab;

  /// No description provided for @medicationsTab.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medicationsTab;

  /// No description provided for @recordsTab.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get recordsTab;

  /// No description provided for @historyTab.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTab;

  /// No description provided for @settingsTab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTab;

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayTitle;

  /// No description provided for @weekLabel.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekLabel;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily progress'**
  String get progressLabel;

  /// No description provided for @takenOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {total} doses'**
  String takenOfTotal(Object taken, Object total);

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @midday.
  ///
  /// In en, this message translates to:
  /// **'Mid-day'**
  String get midday;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @night.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get night;

  /// No description provided for @taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get taken;

  /// No description provided for @takenLowercase.
  ///
  /// In en, this message translates to:
  /// **'taken'**
  String get takenLowercase;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10 min'**
  String get snooze;

  /// No description provided for @late.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get late;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @missed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get missed;

  /// No description provided for @doseAtTime.
  ///
  /// In en, this message translates to:
  /// **'{dose} at {time}'**
  String doseAtTime(Object dose, Object time);

  /// No description provided for @takenAtTime.
  ///
  /// In en, this message translates to:
  /// **'Taken at {time}'**
  String takenAtTime(Object time);

  /// No description provided for @skippedAtTime.
  ///
  /// In en, this message translates to:
  /// **'Skipped at {time}'**
  String skippedAtTime(Object time);

  /// No description provided for @noDosesTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'No doses scheduled'**
  String get noDosesTodayTitle;

  /// No description provided for @noDosesTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Add a medication to see reminders and track each dose.'**
  String get noDosesTodayBody;

  /// No description provided for @noDosesForDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled'**
  String get noDosesForDateTitle;

  /// No description provided for @noDosesForDateBody.
  ///
  /// In en, this message translates to:
  /// **'There are no doses for this date.'**
  String get noDosesForDateBody;

  /// No description provided for @addMedication.
  ///
  /// In en, this message translates to:
  /// **'Add medication'**
  String get addMedication;

  /// No description provided for @todayProgressSemantics.
  ///
  /// In en, this message translates to:
  /// **'Daily medication progress'**
  String get todayProgressSemantics;

  /// No description provided for @phaseCount.
  ///
  /// In en, this message translates to:
  /// **'Phase {current} of {total}'**
  String phaseCount(Object current, Object total);

  /// No description provided for @currentDose.
  ///
  /// In en, this message translates to:
  /// **'Current dose'**
  String get currentDose;

  /// No description provided for @asNeeded.
  ///
  /// In en, this message translates to:
  /// **'As prescribed'**
  String get asNeeded;

  /// No description provided for @cannotOpenPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone app available for this number.'**
  String get cannotOpenPhone;

  /// No description provided for @callDoctor.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String callDoctor(Object name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @searchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTooltip;

  /// No description provided for @addTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addTooltip;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// No description provided for @moreTooltip.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreTooltip;

  /// No description provided for @checkRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Check the highlighted fields.'**
  String get checkRequiredFields;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This item no longer exists.'**
  String get errorNotFound;

  /// No description provided for @medicationDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Medication details'**
  String get medicationDetailsSection;

  /// No description provided for @medications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medications;

  /// No description provided for @medicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medicationsTitle;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @addMedicationTitle.
  ///
  /// In en, this message translates to:
  /// **'New medication'**
  String get addMedicationTitle;

  /// No description provided for @editMedicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit medication'**
  String get editMedicationTitle;

  /// No description provided for @medicationName.
  ///
  /// In en, this message translates to:
  /// **'Medication name'**
  String get medicationName;

  /// No description provided for @medicationNameHint.
  ///
  /// In en, this message translates to:
  /// **'For example, Prednisone'**
  String get medicationNameHint;

  /// No description provided for @dose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get dose;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @doseUnit.
  ///
  /// In en, this message translates to:
  /// **'Dose unit'**
  String get doseUnit;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Before food, with water…'**
  String get notesHint;

  /// No description provided for @beforeFood.
  ///
  /// In en, this message translates to:
  /// **'Before food'**
  String get beforeFood;

  /// No description provided for @afterFood.
  ///
  /// In en, this message translates to:
  /// **'After food'**
  String get afterFood;

  /// No description provided for @withFood.
  ///
  /// In en, this message translates to:
  /// **'With food'**
  String get withFood;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @noEndDate.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get noEndDate;

  /// No description provided for @linkVisit.
  ///
  /// In en, this message translates to:
  /// **'Link to visit'**
  String get linkVisit;

  /// No description provided for @noVisit.
  ///
  /// In en, this message translates to:
  /// **'No visit'**
  String get noVisit;

  /// No description provided for @pillsRemaining.
  ///
  /// In en, this message translates to:
  /// **'Pills remaining'**
  String get pillsRemaining;

  /// No description provided for @pillsRemainingHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get pillsRemainingHint;

  /// No description provided for @accentColor.
  ///
  /// In en, this message translates to:
  /// **'Card color'**
  String get accentColor;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @scheduleType.
  ///
  /// In en, this message translates to:
  /// **'Schedule type'**
  String get scheduleType;

  /// No description provided for @fixedTimes.
  ///
  /// In en, this message translates to:
  /// **'Fixed times'**
  String get fixedTimes;

  /// No description provided for @everyXHours.
  ///
  /// In en, this message translates to:
  /// **'Every X hours'**
  String get everyXHours;

  /// No description provided for @specificDays.
  ///
  /// In en, this message translates to:
  /// **'Specific days'**
  String get specificDays;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get times;

  /// No description provided for @addTime.
  ///
  /// In en, this message translates to:
  /// **'Add time'**
  String get addTime;

  /// No description provided for @everyHours.
  ///
  /// In en, this message translates to:
  /// **'Every {hours} hours'**
  String everyHours(Object hours);

  /// No description provided for @intervalHours.
  ///
  /// In en, this message translates to:
  /// **'Interval (hours)'**
  String get intervalHours;

  /// No description provided for @firstDoseTime.
  ///
  /// In en, this message translates to:
  /// **'First dose time'**
  String get firstDoseTime;

  /// No description provided for @daysOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Days of the week'**
  String get daysOfWeek;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sunday;

  /// No description provided for @mondayShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mondayShort;

  /// No description provided for @tuesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesdayShort;

  /// No description provided for @wednesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesdayShort;

  /// No description provided for @thursdayShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursdayShort;

  /// No description provided for @fridayShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fridayShort;

  /// No description provided for @saturdayShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturdayShort;

  /// No description provided for @sundayShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sundayShort;

  /// No description provided for @taperPlan.
  ///
  /// In en, this message translates to:
  /// **'Taper plan'**
  String get taperPlan;

  /// No description provided for @taperPlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Use one phase for a steady dose, or several phases when your dose changes over time.'**
  String get taperPlanDescription;

  /// No description provided for @addPhase.
  ///
  /// In en, this message translates to:
  /// **'Add phase'**
  String get addPhase;

  /// No description provided for @phase.
  ///
  /// In en, this message translates to:
  /// **'Phase {number}'**
  String phase(Object number);

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'Duration in days'**
  String get durationDays;

  /// No description provided for @durationHint.
  ///
  /// In en, this message translates to:
  /// **'Empty means ongoing'**
  String get durationHint;

  /// No description provided for @removePhase.
  ///
  /// In en, this message translates to:
  /// **'Remove phase'**
  String get removePhase;

  /// No description provided for @phaseOngoingDescription.
  ///
  /// In en, this message translates to:
  /// **'Ongoing until you change it'**
  String get phaseOngoingDescription;

  /// No description provided for @saveMedication.
  ///
  /// In en, this message translates to:
  /// **'Save medication'**
  String get saveMedication;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a medication name.'**
  String get nameRequired;

  /// No description provided for @doseInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a dose greater than zero.'**
  String get doseInvalid;

  /// No description provided for @timesRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one time.'**
  String get timesRequired;

  /// No description provided for @weekdaysRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one day.'**
  String get weekdaysRequired;

  /// No description provided for @durationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of days greater than zero.'**
  String get durationInvalid;

  /// No description provided for @intervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an interval between 1 and 24 hours.'**
  String get intervalInvalid;

  /// No description provided for @pillsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter zero or more pills.'**
  String get pillsInvalid;

  /// No description provided for @endDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'End date must be on or after the start date.'**
  String get endDateInvalid;

  /// No description provided for @ongoingPhaseMustBeLast.
  ///
  /// In en, this message translates to:
  /// **'Only the last phase can be ongoing.'**
  String get ongoingPhaseMustBeLast;

  /// No description provided for @atLeastOnePhase.
  ///
  /// In en, this message translates to:
  /// **'Add at least one phase.'**
  String get atLeastOnePhase;

  /// No description provided for @medicationSaved.
  ///
  /// In en, this message translates to:
  /// **'Medication saved.'**
  String get medicationSaved;

  /// No description provided for @medicationPaused.
  ///
  /// In en, this message translates to:
  /// **'Medication paused.'**
  String get medicationPaused;

  /// No description provided for @medicationResumed.
  ///
  /// In en, this message translates to:
  /// **'Medication resumed.'**
  String get medicationResumed;

  /// No description provided for @medicationFinished.
  ///
  /// In en, this message translates to:
  /// **'Medication finished.'**
  String get medicationFinished;

  /// No description provided for @medicationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Medication deleted.'**
  String get medicationDeleted;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @deleteMedication.
  ///
  /// In en, this message translates to:
  /// **'Delete medication'**
  String get deleteMedication;

  /// No description provided for @deleteMedicationBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the medication, its schedule, and its dose history. This cannot be undone.'**
  String get deleteMedicationBody;

  /// No description provided for @medicationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medicationDetailsTitle;

  /// No description provided for @taperTimeline.
  ///
  /// In en, this message translates to:
  /// **'Phase timeline'**
  String get taperTimeline;

  /// No description provided for @currentPhase.
  ///
  /// In en, this message translates to:
  /// **'Current phase'**
  String get currentPhase;

  /// No description provided for @pastPhase.
  ///
  /// In en, this message translates to:
  /// **'Completed phase'**
  String get pastPhase;

  /// No description provided for @upcomingPhase.
  ///
  /// In en, this message translates to:
  /// **'Upcoming phase'**
  String get upcomingPhase;

  /// No description provided for @prescribedBy.
  ///
  /// In en, this message translates to:
  /// **'Prescribed by'**
  String get prescribedBy;

  /// No description provided for @prescribedOn.
  ///
  /// In en, this message translates to:
  /// **'From the visit on {date}'**
  String prescribedOn(Object date);

  /// No description provided for @refill.
  ///
  /// In en, this message translates to:
  /// **'Refill'**
  String get refill;

  /// No description provided for @pillsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String pillsLeft(Object count);

  /// No description provided for @refillSoon.
  ///
  /// In en, this message translates to:
  /// **'Running low. Plan a refill.'**
  String get refillSoon;

  /// No description provided for @noPillsTracked.
  ///
  /// In en, this message translates to:
  /// **'Pill count not tracked'**
  String get noPillsTracked;

  /// No description provided for @scheduleSummaryFixed.
  ///
  /// In en, this message translates to:
  /// **'Daily at {times}'**
  String scheduleSummaryFixed(Object times);

  /// No description provided for @scheduleSummaryInterval.
  ///
  /// In en, this message translates to:
  /// **'Every {hours} hours from {time}'**
  String scheduleSummaryInterval(Object hours, Object time);

  /// No description provided for @scheduleSummaryWeekly.
  ///
  /// In en, this message translates to:
  /// **'{days} at {times}'**
  String scheduleSummaryWeekly(Object days, Object times);

  /// No description provided for @noNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get noNotes;

  /// No description provided for @linkedVisit.
  ///
  /// In en, this message translates to:
  /// **'Linked visit'**
  String get linkedVisit;

  /// No description provided for @notScheduled.
  ///
  /// In en, this message translates to:
  /// **'Not scheduled'**
  String get notScheduled;

  /// No description provided for @statusTimeline.
  ///
  /// In en, this message translates to:
  /// **'Medication status'**
  String get statusTimeline;

  /// No description provided for @durationAndPrescriber.
  ///
  /// In en, this message translates to:
  /// **'Dates and prescriber'**
  String get durationAndPrescriber;

  /// No description provided for @startedOn.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedOn(Object date);

  /// No description provided for @endsOn.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}'**
  String endsOn(Object date);

  /// No description provided for @doctorLabel.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get doctorLabel;

  /// No description provided for @doctor.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get doctor;

  /// No description provided for @doctorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get doctorsTitle;

  /// No description provided for @visitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visitsTitle;

  /// No description provided for @addDoctor.
  ///
  /// In en, this message translates to:
  /// **'Add doctor'**
  String get addDoctor;

  /// No description provided for @addVisit.
  ///
  /// In en, this message translates to:
  /// **'Add visit'**
  String get addVisit;

  /// No description provided for @editDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit doctor'**
  String get editDoctorTitle;

  /// No description provided for @newDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'New doctor'**
  String get newDoctorTitle;

  /// No description provided for @doctorName.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s name'**
  String get doctorName;

  /// No description provided for @doctorNameHint.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get doctorNameHint;

  /// No description provided for @specialty.
  ///
  /// In en, this message translates to:
  /// **'Specialty'**
  String get specialty;

  /// No description provided for @specialtyHint.
  ///
  /// In en, this message translates to:
  /// **'For example, Dermatology'**
  String get specialtyHint;

  /// No description provided for @clinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic or hospital'**
  String get clinic;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @doctorNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get doctorNotes;

  /// No description provided for @doctorDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get doctorDetailsTitle;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @prescribedMedications.
  ///
  /// In en, this message translates to:
  /// **'Prescribed medications'**
  String get prescribedMedications;

  /// No description provided for @noVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits yet'**
  String get noVisits;

  /// No description provided for @noVisitsBody.
  ///
  /// In en, this message translates to:
  /// **'Visits with this doctor will appear here.'**
  String get noVisitsBody;

  /// No description provided for @noMedications.
  ///
  /// In en, this message translates to:
  /// **'No medications yet'**
  String get noMedications;

  /// No description provided for @noMedicationsBody.
  ///
  /// In en, this message translates to:
  /// **'Medications linked to this doctor\'s visits will appear here.'**
  String get noMedicationsBody;

  /// No description provided for @deleteDoctor.
  ///
  /// In en, this message translates to:
  /// **'Delete doctor'**
  String get deleteDoctor;

  /// No description provided for @deleteDoctorBody.
  ///
  /// In en, this message translates to:
  /// **'This doctor has linked visits or medications. Remove those links first.'**
  String get deleteDoctorBody;

  /// No description provided for @doctorSaved.
  ///
  /// In en, this message translates to:
  /// **'Doctor saved.'**
  String get doctorSaved;

  /// No description provided for @doctorDeleted.
  ///
  /// In en, this message translates to:
  /// **'Doctor deleted.'**
  String get doctorDeleted;

  /// No description provided for @nameRequiredShort.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get nameRequiredShort;

  /// No description provided for @noDoctorsTitle.
  ///
  /// In en, this message translates to:
  /// **'No doctors yet'**
  String get noDoctorsTitle;

  /// No description provided for @noDoctorsBody.
  ///
  /// In en, this message translates to:
  /// **'Add your doctor to link visits and prescriptions.'**
  String get noDoctorsBody;

  /// No description provided for @newVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'New visit'**
  String get newVisitTitle;

  /// No description provided for @editVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get editVisitTitle;

  /// No description provided for @visitDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit details'**
  String get visitDetailsTitle;

  /// No description provided for @visitDate.
  ///
  /// In en, this message translates to:
  /// **'Visit date'**
  String get visitDate;

  /// No description provided for @chooseDoctor.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor'**
  String get chooseDoctor;

  /// No description provided for @visitReason.
  ///
  /// In en, this message translates to:
  /// **'Reason or diagnosis'**
  String get visitReason;

  /// No description provided for @visitReasonHint.
  ///
  /// In en, this message translates to:
  /// **'For example, follow-up'**
  String get visitReasonHint;

  /// No description provided for @visitNotes.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s notes'**
  String get visitNotes;

  /// No description provided for @prescriptionPhotos.
  ///
  /// In en, this message translates to:
  /// **'Prescription photos'**
  String get prescriptionPhotos;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Choose from library'**
  String get chooseFromLibrary;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @photoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Photo removed.'**
  String get photoRemoved;

  /// No description provided for @nextVisitDate.
  ///
  /// In en, this message translates to:
  /// **'Next visit'**
  String get nextVisitDate;

  /// No description provided for @noNextVisit.
  ///
  /// In en, this message translates to:
  /// **'No next visit'**
  String get noNextVisit;

  /// No description provided for @nextVisitReminderNote.
  ///
  /// In en, this message translates to:
  /// **'You will be reminded one day before.'**
  String get nextVisitReminderNote;

  /// No description provided for @saveVisit.
  ///
  /// In en, this message translates to:
  /// **'Save visit'**
  String get saveVisit;

  /// No description provided for @visitDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a date.'**
  String get visitDateRequired;

  /// No description provided for @doctorRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor.'**
  String get doctorRequired;

  /// No description provided for @visitSaved.
  ///
  /// In en, this message translates to:
  /// **'Visit saved.'**
  String get visitSaved;

  /// No description provided for @visitDeleted.
  ///
  /// In en, this message translates to:
  /// **'Visit deleted.'**
  String get visitDeleted;

  /// No description provided for @deleteVisit.
  ///
  /// In en, this message translates to:
  /// **'Delete visit'**
  String get deleteVisit;

  /// No description provided for @deleteVisitBody.
  ///
  /// In en, this message translates to:
  /// **'The visit and its photos will be deleted. Linked medications will stay in your history.'**
  String get deleteVisitBody;

  /// No description provided for @viewPhoto.
  ///
  /// In en, this message translates to:
  /// **'View prescription photo'**
  String get viewPhoto;

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} photos'**
  String photoCount(Object count);

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @noVisitsTitle.
  ///
  /// In en, this message translates to:
  /// **'No visits yet'**
  String get noVisitsTitle;

  /// No description provided for @noVisitsYetBody.
  ///
  /// In en, this message translates to:
  /// **'Add a visit to keep your prescriptions and notes together.'**
  String get noVisitsYetBody;

  /// No description provided for @addDoctorFirst.
  ///
  /// In en, this message translates to:
  /// **'Add a doctor first'**
  String get addDoctorFirst;

  /// No description provided for @addDoctorFirstBody.
  ///
  /// In en, this message translates to:
  /// **'A visit needs a doctor. Add one to continue.'**
  String get addDoctorFirstBody;

  /// No description provided for @prescribeMedication.
  ///
  /// In en, this message translates to:
  /// **'Add medication from this visit'**
  String get prescribeMedication;

  /// No description provided for @linkedToThisVisit.
  ///
  /// In en, this message translates to:
  /// **'Linked to this visit'**
  String get linkedToThisVisit;

  /// No description provided for @photoPickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photo picker.'**
  String get photoPickerFailed;

  /// No description provided for @photoSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the photo.'**
  String get photoSaveFailed;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @adherence.
  ///
  /// In en, this message translates to:
  /// **'Adherence'**
  String get adherence;

  /// No description provided for @adherencePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% adherence'**
  String adherencePercent(Object percent);

  /// No description provided for @adherenceDescription.
  ///
  /// In en, this message translates to:
  /// **'Taken doses out of all doses due in this month.'**
  String get adherenceDescription;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @legend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get legend;

  /// No description provided for @calendarTaken.
  ///
  /// In en, this message translates to:
  /// **'All taken'**
  String get calendarTaken;

  /// No description provided for @calendarMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed dose'**
  String get calendarMissed;

  /// No description provided for @calendarSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped dose'**
  String get calendarSkipped;

  /// No description provided for @calendarFuture.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get calendarFuture;

  /// No description provided for @dayDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Day details'**
  String get dayDetailsTitle;

  /// No description provided for @noHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get noHistoryTitle;

  /// No description provided for @noHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Doses you take or skip will appear here.'**
  String get noHistoryBody;

  /// No description provided for @doses.
  ///
  /// In en, this message translates to:
  /// **'Doses'**
  String get doses;

  /// No description provided for @doseSummary.
  ///
  /// In en, this message translates to:
  /// **'{taken} taken · {skipped} skipped · {missed} missed'**
  String doseSummary(Object missed, Object skipped, Object taken);

  /// No description provided for @noDosesThatDay.
  ///
  /// In en, this message translates to:
  /// **'No doses were scheduled for this day.'**
  String get noDosesThatDay;

  /// No description provided for @adherenceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No doses due yet'**
  String get adherenceUnavailable;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Medications, doctors, visits'**
  String get searchHint;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Search your records'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Find a medication, doctor, or visit.'**
  String get searchEmptyBody;

  /// No description provided for @noSearchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noSearchResultsTitle;

  /// No description provided for @noSearchResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different name or word.'**
  String get noSearchResultsBody;

  /// No description provided for @searchMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get searchMedications;

  /// No description provided for @searchDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get searchDoctors;

  /// No description provided for @searchVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get searchVisits;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @accessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get accessibility;

  /// No description provided for @largeText.
  ///
  /// In en, this message translates to:
  /// **'Larger text'**
  String get largeText;

  /// No description provided for @largeTextDescription.
  ///
  /// In en, this message translates to:
  /// **'Increase text size throughout the app.'**
  String get largeTextDescription;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Privacy and security'**
  String get security;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get appLock;

  /// No description provided for @appLockDescription.
  ///
  /// In en, this message translates to:
  /// **'Require biometrics or your device PIN to open the app.'**
  String get appLockDescription;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Hide names on lock screen'**
  String get privacy;

  /// No description provided for @privacyDescription.
  ///
  /// In en, this message translates to:
  /// **'Medication names are hidden in notifications.'**
  String get privacyDescription;

  /// No description provided for @appLockEnabled.
  ///
  /// In en, this message translates to:
  /// **'App lock enabled.'**
  String get appLockEnabled;

  /// No description provided for @appLockDisabled.
  ///
  /// In en, this message translates to:
  /// **'App lock disabled.'**
  String get appLockDisabled;

  /// No description provided for @appLockUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device does not have a secure screen lock configured.'**
  String get appLockUnavailable;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed.'**
  String get authFailed;

  /// No description provided for @unlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock Medication Tracker'**
  String get unlockTitle;

  /// No description provided for @unlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockButton;

  /// No description provided for @unlockReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to view your medication records.'**
  String get unlockReason;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Dose reminders and refill alerts.'**
  String get notificationsDescription;

  /// No description provided for @notificationsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications are allowed'**
  String get notificationsAllowed;

  /// No description provided for @notificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsDenied;

  /// No description provided for @notificationsDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications so reminders can reach you.'**
  String get notificationsDeniedBody;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// No description provided for @exactAlarms.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms'**
  String get exactAlarms;

  /// No description provided for @exactAlarmsDescription.
  ///
  /// In en, this message translates to:
  /// **'Required for reminders at the exact scheduled time.'**
  String get exactAlarmsDescription;

  /// No description provided for @exactAlarmsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are allowed'**
  String get exactAlarmsAllowed;

  /// No description provided for @exactAlarmsDenied.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are off'**
  String get exactAlarmsDenied;

  /// No description provided for @allowExactAlarms.
  ///
  /// In en, this message translates to:
  /// **'Allow exact alarms'**
  String get allowExactAlarms;

  /// No description provided for @notificationsPermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Notification permission granted.'**
  String get notificationsPermissionGranted;

  /// No description provided for @exactAlarmPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are still off. Reminders may arrive late.'**
  String get exactAlarmPermissionDenied;

  /// No description provided for @notificationsOffSnack.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. Allow them in system settings.'**
  String get notificationsOffSnack;

  /// No description provided for @alertSound.
  ///
  /// In en, this message translates to:
  /// **'Alert sound'**
  String get alertSound;

  /// No description provided for @alertSoundDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the tone and how dose alerts behave.'**
  String get alertSoundDescription;

  /// No description provided for @alertSoundPolite.
  ///
  /// In en, this message translates to:
  /// **'Polite'**
  String get alertSoundPolite;

  /// No description provided for @alertSoundSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get alertSoundSystem;

  /// No description provided for @alertSoundVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration only'**
  String get alertSoundVibration;

  /// No description provided for @alertSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Alerts use the alarm volume. Make sure it is not muted, and allow this app in Do Not Disturb if you want alerts at night.'**
  String get alertSoundHint;

  /// No description provided for @alertKeepRinging.
  ///
  /// In en, this message translates to:
  /// **'Keep ringing until I respond'**
  String get alertKeepRinging;

  /// No description provided for @alertKeepRingingDescription.
  ///
  /// In en, this message translates to:
  /// **'The alert repeats until you press Taken, Snooze or Skip.'**
  String get alertKeepRingingDescription;

  /// No description provided for @alertVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibrate'**
  String get alertVibrate;

  /// No description provided for @alertVibrateDescription.
  ///
  /// In en, this message translates to:
  /// **'Vibrate with dose alerts.'**
  String get alertVibrateDescription;

  /// No description provided for @sendTestAlert.
  ///
  /// In en, this message translates to:
  /// **'Send a test alert'**
  String get sendTestAlert;

  /// No description provided for @alertTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Test alert'**
  String get alertTestTitle;

  /// No description provided for @alertTestBody.
  ///
  /// In en, this message translates to:
  /// **'This is how your dose alert will look.'**
  String get alertTestBody;

  /// No description provided for @alertTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test alert sent.'**
  String get alertTestSent;

  /// No description provided for @alertTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the test alert.'**
  String get alertTestFailed;

  /// No description provided for @batteryGuidance.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization'**
  String get batteryGuidance;

  /// No description provided for @batteryGuidanceDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep reminders on time on Android.'**
  String get batteryGuidanceDescription;

  /// No description provided for @batteryGuidanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep reminders on time'**
  String get batteryGuidanceTitle;

  /// No description provided for @batteryGuidanceBody.
  ///
  /// In en, this message translates to:
  /// **'Android may delay scheduled notifications to save battery. To reduce delays, allow this app to run without battery restrictions.'**
  String get batteryGuidanceBody;

  /// No description provided for @batteryGuidanceSteps.
  ///
  /// In en, this message translates to:
  /// **'Open system settings, choose Apps, find Medication Tracker, then Battery and select Unrestricted. On some devices, also disable adaptive battery for this app.'**
  String get batteryGuidanceSteps;

  /// No description provided for @batteryGuidanceHint.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms and unrestricted battery both help, but device makers may still apply their own limits.'**
  String get batteryGuidanceHint;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Doctor report'**
  String get reports;

  /// No description provided for @reportsDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a PDF with current medications and dose history.'**
  String get reportsDescription;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Back up data'**
  String get backup;

  /// No description provided for @backupDescription.
  ///
  /// In en, this message translates to:
  /// **'Share or save a ZIP with your records and prescription photos.'**
  String get backupDescription;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created.'**
  String get backupCreated;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the backup.'**
  String get backupFailed;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get restore;

  /// No description provided for @restoreDescription.
  ///
  /// In en, this message translates to:
  /// **'Replace your current records with a backup file.'**
  String get restoreDescription;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your current records, dose history, and photos will be replaced. This cannot be undone.'**
  String get restoreConfirmBody;

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @restoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup restored.'**
  String get restoreSuccess;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore this backup.'**
  String get restoreFailed;

  /// No description provided for @invalidBackup.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid Medication Tracker backup.'**
  String get invalidBackup;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About Medication Tracker'**
  String get aboutApp;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'A private, offline medication and taper reminder companion. No account, no analytics, no network.'**
  String get aboutDescription;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get versionLabel;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'Open-source license'**
  String get license;

  /// No description provided for @licenseDescription.
  ///
  /// In en, this message translates to:
  /// **'Medication Tracker is released under the MIT License.'**
  String get licenseDescription;

  /// No description provided for @thirdPartyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-party licenses'**
  String get thirdPartyLicenses;

  /// No description provided for @alertToneCredit.
  ///
  /// In en, this message translates to:
  /// **'Alert tone: Notifications by akx (CC0)'**
  String get alertToneCredit;

  /// No description provided for @madeFor.
  ///
  /// In en, this message translates to:
  /// **'Built for clarity, privacy, and safer routines.'**
  String get madeFor;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor report'**
  String get reportsTitle;

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get dateRange;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toDate;

  /// No description provided for @generateReport.
  ///
  /// In en, this message translates to:
  /// **'Share PDF report'**
  String get generateReport;

  /// No description provided for @reportNoData.
  ///
  /// In en, this message translates to:
  /// **'Add a medication or dose history before creating a report.'**
  String get reportNoData;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the PDF report.'**
  String get reportFailed;

  /// No description provided for @currentMedications.
  ///
  /// In en, this message translates to:
  /// **'Current medications'**
  String get currentMedications;

  /// No description provided for @doseHistory.
  ///
  /// In en, this message translates to:
  /// **'Dose history'**
  String get doseHistory;

  /// No description provided for @generatedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated {date}'**
  String generatedOn(Object date);

  /// No description provided for @reportMedicationLine.
  ///
  /// In en, this message translates to:
  /// **'{dose} · {schedule}'**
  String reportMedicationLine(Object dose, Object schedule);

  /// No description provided for @reportPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get reportPage;

  /// No description provided for @reportFor.
  ///
  /// In en, this message translates to:
  /// **'Medication report'**
  String get reportFor;

  /// No description provided for @noDoseHistoryInRange.
  ///
  /// In en, this message translates to:
  /// **'No dose history in this range.'**
  String get noDoseHistoryInRange;

  /// No description provided for @backupShareText.
  ///
  /// In en, this message translates to:
  /// **'Medication Tracker backup'**
  String get backupShareText;

  /// No description provided for @backupSubject.
  ///
  /// In en, this message translates to:
  /// **'Medication Tracker backup'**
  String get backupSubject;

  /// No description provided for @notificationChannelMedication.
  ///
  /// In en, this message translates to:
  /// **'Dose reminders'**
  String get notificationChannelMedication;

  /// No description provided for @notificationChannelMedicationDescription.
  ///
  /// In en, this message translates to:
  /// **'Exact reminders for scheduled doses.'**
  String get notificationChannelMedicationDescription;

  /// No description provided for @notificationChannelRefill.
  ///
  /// In en, this message translates to:
  /// **'Refill reminders'**
  String get notificationChannelRefill;

  /// No description provided for @notificationChannelRefillDescription.
  ///
  /// In en, this message translates to:
  /// **'Alerts when your pill supply is low.'**
  String get notificationChannelRefillDescription;

  /// No description provided for @notificationChannelVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit reminders'**
  String get notificationChannelVisit;

  /// No description provided for @notificationChannelVisitDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders for upcoming doctor visits.'**
  String get notificationChannelVisitDescription;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for {name}'**
  String notificationTitle(Object name);

  /// No description provided for @notificationBody.
  ///
  /// In en, this message translates to:
  /// **'{dose} · {time}'**
  String notificationBody(Object dose, Object time);

  /// No description provided for @notificationBodyWithNote.
  ///
  /// In en, this message translates to:
  /// **'{dose} · {time} · {note}'**
  String notificationBodyWithNote(Object dose, Object note, Object time);

  /// No description provided for @notificationPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication reminder'**
  String get notificationPrivacyTitle;

  /// No description provided for @notificationPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app to see your schedule.'**
  String get notificationPrivacyBody;

  /// No description provided for @notificationRepeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder: {name}'**
  String notificationRepeatTitle(Object name);

  /// No description provided for @notificationRefillTitle.
  ///
  /// In en, this message translates to:
  /// **'Refill {name}'**
  String notificationRefillTitle(Object name);

  /// No description provided for @notificationRefillBody.
  ///
  /// In en, this message translates to:
  /// **'About {days} days of supply left.'**
  String notificationRefillBody(Object days);

  /// No description provided for @notificationRefillPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Refill reminder'**
  String get notificationRefillPrivacyTitle;

  /// No description provided for @notificationRefillPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'A medication is running low.'**
  String get notificationRefillPrivacyBody;

  /// No description provided for @notificationVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit tomorrow'**
  String get notificationVisitTitle;

  /// No description provided for @notificationVisitBody.
  ///
  /// In en, this message translates to:
  /// **'Appointment with {doctor}.'**
  String notificationVisitBody(Object doctor);

  /// No description provided for @notificationVisitBodyNoDoctor.
  ///
  /// In en, this message translates to:
  /// **'You have a doctor\'s visit tomorrow.'**
  String get notificationVisitBodyNoDoctor;

  /// No description provided for @notifActionTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get notifActionTaken;

  /// No description provided for @notifActionSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10 min'**
  String get notifActionSnooze;

  /// No description provided for @notifActionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get notifActionSkip;

  /// No description provided for @notifActionStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get notifActionStop;

  /// No description provided for @notifSnoozeTitle.
  ///
  /// In en, this message translates to:
  /// **'Snoozed reminder'**
  String get notifSnoozeTitle;

  /// No description provided for @notifSnoozeBody.
  ///
  /// In en, this message translates to:
  /// **'Time for {name}'**
  String notifSnoozeBody(Object name);

  /// No description provided for @widgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Next dose'**
  String get widgetTitle;

  /// No description provided for @widgetNoDose.
  ///
  /// In en, this message translates to:
  /// **'No upcoming doses'**
  String get widgetNoDose;

  /// No description provided for @widgetNoDoseHint.
  ///
  /// In en, this message translates to:
  /// **'Open the app to add a medication.'**
  String get widgetNoDoseHint;

  /// No description provided for @widgetOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open Medication Tracker'**
  String get widgetOpenApp;

  /// No description provided for @widgetUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String widgetUpdated(Object time);

  /// No description provided for @todayDate.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String todayDate(Object date);

  /// No description provided for @dateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dateToday;

  /// No description provided for @dayPickerSemantics.
  ///
  /// In en, this message translates to:
  /// **'Select {date}'**
  String dayPickerSemantics(Object date);

  /// No description provided for @settingsSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsSemantics;

  /// No description provided for @searchSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open search'**
  String get searchSemantics;

  /// No description provided for @closeSheetSemantics.
  ///
  /// In en, this message translates to:
  /// **'Close sheet'**
  String get closeSheetSemantics;

  /// No description provided for @discardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Your edits will not be saved.'**
  String get discardChangesBody;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @photoPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo or camera access is denied. Allow it in system settings.'**
  String get photoPermissionDenied;

  /// No description provided for @emptyNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes added.'**
  String get emptyNotes;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @todayRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} remaining'**
  String todayRemaining(Object count);

  /// No description provided for @visitTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Next visit tomorrow'**
  String get visitTomorrow;

  /// No description provided for @visitUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Next visit {date}'**
  String visitUpcoming(Object date);

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @noPausedMedications.
  ///
  /// In en, this message translates to:
  /// **'No paused medications'**
  String get noPausedMedications;

  /// No description provided for @noFinishedMedications.
  ///
  /// In en, this message translates to:
  /// **'No finished medications'**
  String get noFinishedMedications;

  /// No description provided for @noActiveMedications.
  ///
  /// In en, this message translates to:
  /// **'No current medications'**
  String get noActiveMedications;

  /// No description provided for @medicationListEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Medications you add will appear here.'**
  String get medicationListEmptyBody;

  /// No description provided for @noRecordsYet.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get noRecordsYet;

  /// No description provided for @todaySummaryDate.
  ///
  /// In en, this message translates to:
  /// **'{weekday}, {date}'**
  String todaySummaryDate(Object date, Object weekday);

  /// No description provided for @refillAlerts.
  ///
  /// In en, this message translates to:
  /// **'Refill alerts'**
  String get refillAlerts;

  /// No description provided for @refillThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'You will be notified at about three days of supply left.'**
  String get refillThresholdHint;

  /// No description provided for @visitLinkedMedication.
  ///
  /// In en, this message translates to:
  /// **'Prescribed at this visit'**
  String get visitLinkedMedication;

  /// No description provided for @unlinkVisit.
  ///
  /// In en, this message translates to:
  /// **'No linked visit'**
  String get unlinkVisit;

  /// No description provided for @permissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Permission required'**
  String get permissionRequired;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get notAvailable;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All doses handled'**
  String get allDone;

  /// No description provided for @remainingDoses.
  ///
  /// In en, this message translates to:
  /// **'Doses left today'**
  String get remainingDoses;

  /// No description provided for @scheduleHelpFixed.
  ///
  /// In en, this message translates to:
  /// **'The same times every day.'**
  String get scheduleHelpFixed;

  /// No description provided for @scheduleHelpInterval.
  ///
  /// In en, this message translates to:
  /// **'Repeats continuously from the first dose time.'**
  String get scheduleHelpInterval;

  /// No description provided for @scheduleHelpWeekly.
  ///
  /// In en, this message translates to:
  /// **'Only on the selected weekdays.'**
  String get scheduleHelpWeekly;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @photoViewerHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom'**
  String get photoViewerHint;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @visitAtClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get visitAtClinic;

  /// No description provided for @noSpecialty.
  ///
  /// In en, this message translates to:
  /// **'No specialty'**
  String get noSpecialty;

  /// No description provided for @phoneNotAdded.
  ///
  /// In en, this message translates to:
  /// **'No phone number'**
  String get phoneNotAdded;

  /// No description provided for @addressNotAdded.
  ///
  /// In en, this message translates to:
  /// **'No address'**
  String get addressNotAdded;

  /// No description provided for @callError.
  ///
  /// In en, this message translates to:
  /// **'Could not start the call.'**
  String get callError;

  /// No description provided for @appLockPrompt.
  ///
  /// In en, this message translates to:
  /// **'Confirm to enable app lock.'**
  String get appLockPrompt;

  /// No description provided for @appLockUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Biometrics and device authentication are unavailable.'**
  String get appLockUnsupported;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings updated.'**
  String get settingsSaved;

  /// No description provided for @notificationsRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Reminders updated.'**
  String get notificationsRescheduled;

  /// No description provided for @phaseTimelineInactive.
  ///
  /// In en, this message translates to:
  /// **'This medication is not active today.'**
  String get phaseTimelineInactive;

  /// No description provided for @doseNumber.
  ///
  /// In en, this message translates to:
  /// **'Dose {number}'**
  String doseNumber(Object number);

  /// No description provided for @searchResultCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String searchResultCount(Object count);

  /// No description provided for @dayStatusMixed.
  ///
  /// In en, this message translates to:
  /// **'Some doses missed'**
  String get dayStatusMixed;

  /// No description provided for @legendUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get legendUpcoming;

  /// No description provided for @progressPerfect.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get progressPerfect;

  /// No description provided for @widgetDate.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String widgetDate(Object date);

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'This report was generated from the user\'s records. It is not medical advice.'**
  String get pdfFooter;

  /// No description provided for @refillOneDay.
  ///
  /// In en, this message translates to:
  /// **'About 1 day of supply left.'**
  String get refillOneDay;

  /// No description provided for @permissionExplain.
  ///
  /// In en, this message translates to:
  /// **'Medication Tracker only uses this permission to deliver the reminders you schedule.'**
  String get permissionExplain;

  /// No description provided for @reduceTransparency.
  ///
  /// In en, this message translates to:
  /// **'Reduce transparency'**
  String get reduceTransparency;

  /// No description provided for @reduceTransparencyDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep the same dark glass fill without the backdrop blur.'**
  String get reduceTransparencyDescription;

  /// No description provided for @glassQuality.
  ///
  /// In en, this message translates to:
  /// **'Glass quality'**
  String get glassQuality;

  /// No description provided for @glassQualityDescription.
  ///
  /// In en, this message translates to:
  /// **'Lite is smoothest on older phones and looks almost identical to Full.'**
  String get glassQualityDescription;

  /// No description provided for @glassQualityLite.
  ///
  /// In en, this message translates to:
  /// **'Lite (recommended)'**
  String get glassQualityLite;

  /// No description provided for @glassQualityFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get glassQualityFull;

  /// No description provided for @animations.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get animations;

  /// No description provided for @animationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Reduced shortens entrances and turns off optional idle motion.'**
  String get animationsDescription;

  /// No description provided for @animationsFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get animationsFull;

  /// No description provided for @animationsReduced.
  ///
  /// In en, this message translates to:
  /// **'Reduced'**
  String get animationsReduced;

  /// No description provided for @maxRefreshRate.
  ///
  /// In en, this message translates to:
  /// **'Max refresh rate'**
  String get maxRefreshRate;

  /// No description provided for @maxRefreshRateDescription.
  ///
  /// In en, this message translates to:
  /// **'Auto only requests a high rate in Full glass mode.'**
  String get maxRefreshRateDescription;

  /// No description provided for @refreshAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get refreshAuto;

  /// No description provided for @refreshSixty.
  ///
  /// In en, this message translates to:
  /// **'60 Hz'**
  String get refreshSixty;

  /// No description provided for @noDosesTodayRow.
  ///
  /// In en, this message translates to:
  /// **'No doses today'**
  String get noDosesTodayRow;

  /// No description provided for @addFirstMedication.
  ///
  /// In en, this message translates to:
  /// **'Add your first medication'**
  String get addFirstMedication;

  /// No description provided for @nextDose.
  ///
  /// In en, this message translates to:
  /// **'Next dose'**
  String get nextDose;

  /// No description provided for @noDoses.
  ///
  /// In en, this message translates to:
  /// **'No doses'**
  String get noDoses;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesShort;

  /// No description provided for @hoursShort.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get hoursShort;

  /// No description provided for @takenCountOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {total} taken'**
  String takenCountOfTotal(String taken, String total);

  /// No description provided for @skipDoseTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip this dose?'**
  String get skipDoseTitle;

  /// No description provided for @skipDoseBody.
  ///
  /// In en, this message translates to:
  /// **'It will be recorded as skipped.'**
  String get skipDoseBody;

  /// No description provided for @activeMedicationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Active medications'**
  String get activeMedicationsLabel;

  /// No description provided for @nextVisitLabel.
  ///
  /// In en, this message translates to:
  /// **'Next visit'**
  String get nextVisitLabel;

  /// No description provided for @sheetHandleSemantics.
  ///
  /// In en, this message translates to:
  /// **'Expand or collapse the sheet'**
  String get sheetHandleSemantics;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @noticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Please read before you start'**
  String get noticeTitle;

  /// No description provided for @noticeBody1.
  ///
  /// In en, this message translates to:
  /// **'This app was built with AI-assisted “vibe coding”. It is free, open source, and provided “as is” without any warranty.'**
  String get noticeBody1;

  /// No description provided for @noticeBody2.
  ///
  /// In en, this message translates to:
  /// **'It is only a reminder tool. It cannot be relied on 100%. Errors of any kind may happen: late or missed notifications, wrong schedules, phone battery or notification settings, software bugs, and more.'**
  String get noticeBody2;

  /// No description provided for @noticeBody3.
  ///
  /// In en, this message translates to:
  /// **'Test it first with your own medications and follow it personally. Always keep another way to remember your doses (an alarm, a family member, your pharmacist).'**
  String get noticeBody3;

  /// No description provided for @noticeBody4.
  ///
  /// In en, this message translates to:
  /// **'It does not replace your doctor\'s instructions. Never skip or change a dose because of this app.'**
  String get noticeBody4;

  /// No description provided for @noticeBody5.
  ///
  /// In en, this message translates to:
  /// **'The developer is not responsible for any missed dose, harm, or damage resulting from using or relying on this app.'**
  String get noticeBody5;

  /// No description provided for @noticeAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand and accept'**
  String get noticeAccept;

  /// No description provided for @noticeScrollHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll to the end to continue'**
  String get noticeScrollHint;

  /// No description provided for @importantNotice.
  ///
  /// In en, this message translates to:
  /// **'Important notice'**
  String get importantNotice;

  /// No description provided for @importantNoticeDescription.
  ///
  /// In en, this message translates to:
  /// **'How this reminder app should be used.'**
  String get importantNoticeDescription;

  /// No description provided for @noticeAcceptedOn.
  ///
  /// In en, this message translates to:
  /// **'Accepted on {date}'**
  String noticeAcceptedOn(String date);

  /// No description provided for @settingsReminderFooter.
  ///
  /// In en, this message translates to:
  /// **'Reminder only. Not medical advice.'**
  String get settingsReminderFooter;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @developerName.
  ///
  /// In en, this message translates to:
  /// **'Mostafa Hegazy'**
  String get developerName;

  /// No description provided for @openSource.
  ///
  /// In en, this message translates to:
  /// **'Open source'**
  String get openSource;

  /// No description provided for @github.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get github;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get couldNotOpenLink;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open {name}'**
  String openLink(String name);

  /// No description provided for @developerLinksSemantics.
  ///
  /// In en, this message translates to:
  /// **'Developer links'**
  String get developerLinksSemantics;

  /// No description provided for @undoDoseTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo this dose?'**
  String get undoDoseTitle;

  /// No description provided for @undoDoseBody.
  ///
  /// In en, this message translates to:
  /// **'This will mark “{medication} · {dose}” (taken at {time}) as NOT taken. If you really took it, do not undo it: taking it again could cause a double dose. Only continue if you did NOT take it.'**
  String undoDoseBody(String medication, String dose, String time);

  /// No description provided for @undoDoseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, I did not take it'**
  String get undoDoseConfirm;

  /// No description provided for @undoSkipTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo skip?'**
  String get undoSkipTitle;

  /// No description provided for @undoSkipBody.
  ///
  /// In en, this message translates to:
  /// **'This will return the dose to your schedule.'**
  String get undoSkipBody;

  /// No description provided for @undoSkipConfirm.
  ///
  /// In en, this message translates to:
  /// **'Undo skip'**
  String get undoSkipConfirm;

  /// No description provided for @undoSkip.
  ///
  /// In en, this message translates to:
  /// **'Undo skip'**
  String get undoSkip;

  /// No description provided for @doseMarkedTaken.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as taken'**
  String get doseMarkedTaken;

  /// No description provided for @doseMarkedSkipped.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as skipped'**
  String get doseMarkedSkipped;

  /// No description provided for @doseRestored.
  ///
  /// In en, this message translates to:
  /// **'Dose restored to your schedule'**
  String get doseRestored;

  /// No description provided for @undoDoseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not undo the dose.'**
  String get undoDoseFailed;

  /// No description provided for @blisterFilledSemantics.
  ///
  /// In en, this message translates to:
  /// **'{filled} of {total} slots filled'**
  String blisterFilledSemantics(String filled, String total);

  /// No description provided for @blisterEmptySlotSemantics.
  ///
  /// In en, this message translates to:
  /// **'Empty slot, add medication'**
  String get blisterEmptySlotSemantics;

  /// No description provided for @blisterOverflow.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String blisterOverflow(String count);

  /// No description provided for @dayArcSemantics.
  ///
  /// In en, this message translates to:
  /// **'Day timeline, now {time}, {doses} doses, {taken} taken'**
  String dayArcSemantics(String time, String doses, String taken);

  /// No description provided for @dayArcDoseChip.
  ///
  /// In en, this message translates to:
  /// **'{medication} · {time}'**
  String dayArcDoseChip(String medication, String time);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
