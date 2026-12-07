// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonShare => 'Share';

  @override
  String get commonArchive => 'Archive';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonDismiss => 'Dismiss';

  @override
  String get commonOk => 'OK';

  @override
  String get commonClose => 'Close';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonError => 'Error';

  @override
  String get prefsDebugToolsShown => 'Debug tools shown at the bottom';

  @override
  String get prefsDebugToolsHidden => 'Debug tools hidden';

  @override
  String get prefsSectionAppearance => 'Appearance';

  @override
  String get prefsSectionReminders => 'Reminders';

  @override
  String get prefsSectionStorage => 'Storage';

  @override
  String get prefsSectionDailyFiles => 'Daily Files';

  @override
  String get prefsSectionHeaders => 'Header Preferences';

  @override
  String get prefsSectionWidgetHealth => 'Widget Health';

  @override
  String get prefsSectionAbout => 'About';

  @override
  String get prefsWidgetDarkTheme => 'Widget Dark Theme';

  @override
  String get prefsWidgetDarkThemeSubtitle =>
      'Use dark theme for home screen widget';

  @override
  String get prefsWidgetTransparency => 'Widget Transparency';

  @override
  String prefsWidgetOpacity(int percent) {
    return '$percent% opaque';
  }

  @override
  String prefsPercent(int percent) {
    return '$percent%';
  }

  @override
  String get prefsWidgetTextSize => 'Widget Text Size';

  @override
  String get prefsDailyTemplateTitle => 'Daily File Template';

  @override
  String get prefsDailyTemplateNone => 'No template set';

  @override
  String get prefsDailyTemplateSet => 'Template configured';

  @override
  String get prefsDailyTemplateDescription =>
      'Set a template that will be used when creating new daily files. You can use Markdown syntax.';

  @override
  String get prefsDailyFileNameTitle => 'Daily File Name';

  @override
  String get prefsDailyFileNameDescription =>
      'Name the file of each day. Use YYYY for the year, MM for the month and DD for the day; anything else is kept as written.';

  @override
  String get prefsDailyFileNameLabel => 'Name Template';

  @override
  String prefsDailyFileNameToday(String fileName) {
    return 'Today: $fileName';
  }

  @override
  String get prefsDailyFileNameNote =>
      'The days that already have a file keep it: only the days written from now on take the new name.';

  @override
  String get prefsVersion => 'Version';

  @override
  String get prefsVersionUnknown => 'Unknown';

  @override
  String get prefsAboutTitle => 'About PlaneTxt';

  @override
  String get prefsAboutSubtitle =>
      'A future proof opinionated software to manage your life in plaintext';

  @override
  String get prefsAboutDescription =>
      'A future proof opinionated software written with Flutter to manage your life in plaintext: todo, agenda, journal and notes.';

  @override
  String get prefsAboutApproach =>
      'By using a more structured yet flexible approach with dailies Markdown files instead of a calendar.txt and todo.txt, PlaneTxt provides a more efficient, scalable, and user-friendly experience.';

  @override
  String get themeModeTitle => 'Theme Mode';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get themeModeDialogTitle => 'Choose Theme';

  @override
  String get themeModeSystemDescription => 'Follow system setting';

  @override
  String get themeModeLightDescription => 'Always use light theme';

  @override
  String get themeModeDarkDescription => 'Always use dark theme';

  @override
  String get themeColorTitle => 'Color Theme';

  @override
  String get themeColorDialogTitle => 'Choose Color Theme';

  @override
  String get themeDescriptionGruvbox => 'Retro groove color scheme';

  @override
  String get themeDescriptionNord => 'Arctic, north-bluish color palette';

  @override
  String get themeDescriptionAdwaita => 'GNOME default theme';

  @override
  String get themeDescriptionMonokai => 'Classic monokai color scheme';

  @override
  String get themeDescriptionEverforest =>
      'Comfortable and pleasant color scheme';

  @override
  String get headersTodoTitle => 'Todo Header Pattern';

  @override
  String get headersTodoDescription =>
      'Set a regex pattern to match the header where todos should be inserted.';

  @override
  String get headersTodoExample =>
      'Matches \"# Todos\", \"## Tasks\", \"# ✅ Todos\", etc.';

  @override
  String get headersEventTitle => 'Event Header Pattern';

  @override
  String get headersEventDescription =>
      'Set a regex pattern to match the header where events should be inserted.';

  @override
  String get headersEventExample =>
      'Matches \"# Events\", \"## Events\", \"# 📅 Events\", etc.';

  @override
  String get headersLogTitle => 'Log Header Pattern';

  @override
  String get headersLogDescription =>
      'Set a regex pattern to match the header where log entries should be inserted.';

  @override
  String get headersLogExample =>
      'Matches \"# Logs\", \"## Journal\", \"# 📝 Logs\", etc.';

  @override
  String get headersNoPattern => 'No pattern set';

  @override
  String headersPattern(String regex) {
    return 'Pattern: $regex';
  }

  @override
  String get headersExamplePatterns => 'Example patterns:';

  @override
  String get headersRegexLabel => 'Regex Pattern';

  @override
  String get headersRegexHelper => 'Use regex syntax. ^ matches start of line.';

  @override
  String get headersSaved => 'Pattern saved successfully';

  @override
  String headersInvalid(String error) {
    return 'Invalid regex pattern: $error';
  }

  @override
  String get remindersTitle => 'Event reminders';

  @override
  String get remindersOff => 'Off';

  @override
  String get remindersAtStart => 'When the event starts';

  @override
  String get remindersOneHourBefore => '1 hour before';

  @override
  String remindersMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes before',
      one: '1 minute before',
    );
    return '$_temp0';
  }

  @override
  String get storageLocationTitle => 'Storage Location';

  @override
  String get storageDefaultDisplay => 'Default (App Documents/Org)';

  @override
  String get storageResetTooltip => 'Reset to default';

  @override
  String get storageChooseTitle => 'Choose Storage Location';

  @override
  String get storageChoosePrompt =>
      'Select where you want to store your PlaneTxt files:';

  @override
  String get storageChooseHintAndroid =>
      'Pick a folder synced by Syncthing, Dropbox, etc. to access your files from other devices. No special permission is required.';

  @override
  String get storageChooseHintOther =>
      'Pick any folder to share your files with other tools.';

  @override
  String get storageDefaultTitle => 'Default Location';

  @override
  String get storageDefaultDescriptionAndroid =>
      'Private to PlaneTxt: sync apps cannot see it, and uninstalling the app deletes it';

  @override
  String get storageDefaultDescriptionOther =>
      'The Org folder in your Documents';

  @override
  String get storageCustomTitle => 'Custom Folder';

  @override
  String get storageCustomSubtitle => 'Choose a folder (e.g. a synced one)';

  @override
  String storageCannotWrite(String path, String error) {
    return 'Cannot write to $path: $error\nThe storage location was not changed.';
  }

  @override
  String storageChanged(String location) {
    return 'Storage location changed to: $location';
  }

  @override
  String storagePickError(String error) {
    return 'Error selecting folder: $error';
  }

  @override
  String get storageResetTitle => 'Reset Storage Location';

  @override
  String get storageResetConfirm =>
      'Are you sure you want to reset the storage location to the default folder?';

  @override
  String get storageResetButton => 'Reset';

  @override
  String get storageResetDone => 'Storage location reset to default';

  @override
  String get notesSearchHint => 'Search notes...';

  @override
  String get notesAddButton => 'Add Note';

  @override
  String get notesEmpty => 'No notes yet';

  @override
  String get notesNoneFound => 'No notes found';

  @override
  String get notesEmptyHint => 'Tap the + button to create your first note';

  @override
  String get notesNoneFoundHint => 'Try a different search term';

  @override
  String notesCopiedToClipboard(String name) {
    return '\"$name\" copied to the clipboard';
  }

  @override
  String notesShareFailed(String error) {
    return 'Could not share: $error';
  }

  @override
  String notesMovedTo(String name, String path) {
    return '\"$name\" moved to $path';
  }

  @override
  String notesRestoreFailed(String error) {
    return 'Could not restore: $error';
  }

  @override
  String notesArchiveFailed(String error) {
    return 'Could not archive: $error';
  }

  @override
  String get notesDeleteTitle => 'Delete Note';

  @override
  String notesDeleteConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String notesUnreadable(String name) {
    return '\"$name\" could not be read (is it valid UTF-8 text?). It was left untouched.';
  }

  @override
  String notesNoLongerExists(String name) {
    return '\"$name\" no longer exists';
  }

  @override
  String get notesAddTitle => 'Add Note';

  @override
  String get notesNameLabel => 'Note Name';

  @override
  String get notesNameHint => 'Enter note name';

  @override
  String get notesFolderLabel => 'Folder (optional)';

  @override
  String get notesFolderHint => 'e.g., Work, Personal';

  @override
  String get notesCreate => 'Create';

  @override
  String get notesAlreadyExists => 'A note with this name already exists';

  @override
  String notesCreateFailed(String error) {
    return 'Could not create the note: $error';
  }

  @override
  String get notesRenameTitle => 'Rename Note';

  @override
  String notesRenamed(String name) {
    return 'Note renamed to \"$name\"';
  }

  @override
  String get notesRenameFailed =>
      'Failed to rename note. A file with that name may already exist.';

  @override
  String get noteItemEmpty => 'Empty note';

  @override
  String get editorNoteHint =>
      'Write your note here...\n\nYou can use Markdown syntax:\n# Header\n**bold** *italic*\n- bullet list\n1. numbered list\n- [ ] todo item';

  @override
  String get editorNoteSaved => 'Note saved';

  @override
  String editorDailyTitle(String date) {
    return 'Daily Notes - $date';
  }

  @override
  String get editorDailyHint =>
      'Write your daily notes here...\n\nYou can use Markdown syntax:\n# Header\n- @09:30 event\n- [ ] todo item\n**bold** *italic*\n- bullet list\n1. numbered list';

  @override
  String get editorDailySaved => 'Daily notes saved';

  @override
  String editorAutosaveFailed(String error) {
    return 'Autosave failed: $error';
  }

  @override
  String editorSaveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String editorSaveCopyFailed(String error) {
    return 'Could not save your version: $error';
  }

  @override
  String get editorBold => 'Bold';

  @override
  String get editorItalic => 'Italic';

  @override
  String get editorHeader => 'Header';

  @override
  String get editorBulletList => 'Bullet List';

  @override
  String get editorNumberedList => 'Numbered List';

  @override
  String get editorToggleTodo => 'Toggle Todo';

  @override
  String get editorTodoItem => 'Todo Item';

  @override
  String get editorInsertTime => 'Insert Time';

  @override
  String get editorCode => 'Code';

  @override
  String get editorContentSaved => 'Content saved';

  @override
  String get editorSelectTime => 'Select time:';

  @override
  String editorTimePreview(String inserted) {
    return 'Preview: $inserted';
  }

  @override
  String get editorInsert => 'Insert';

  @override
  String get editorConflictTitle => 'File changed outside PlaneTxt';

  @override
  String get editorConflictDeleted =>
      'Another app or a sync tool deleted this file while you were editing it.';

  @override
  String get editorConflictChanged =>
      'Another app or a sync tool changed this file while you were editing it.';

  @override
  String get editorConflictKeepBothHint =>
      '\"Keep both\" saves your version as a separate note.';

  @override
  String get editorConflictDiscardMine => 'Discard mine';

  @override
  String get editorConflictLoadTheirs => 'Load theirs';

  @override
  String get editorConflictKeepBoth => 'Keep both';

  @override
  String get editorConflictRecreateWithMine => 'Recreate with mine';

  @override
  String get editorConflictKeepMine => 'Keep mine';

  @override
  String get searchHint => 'Search days and notes';

  @override
  String get searchPrompt => 'Type to search';

  @override
  String get searchNoResults => 'No results';

  @override
  String markdownOpenFailed(String link) {
    return 'Could not open $link';
  }

  @override
  String get conflictTitle => 'Sync conflicts';

  @override
  String get conflictNoneLeft => 'No conflicting versions left.';

  @override
  String conflictHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count files changed in two places at once. Open one to compare both versions and keep what you need.',
      one:
          'One file changed in two places at once. Open it to compare both versions and keep what you need.',
    );
    return '$_temp0';
  }

  @override
  String conflictUnreadable(String error) {
    return 'This copy can\'t be read: $error';
  }

  @override
  String get conflictCurrentGone =>
      'The file this copy was made from is gone. Keep the copy to put it back, or drop it.';

  @override
  String get conflictSameText =>
      'Both versions hold the same text, so the copy can be dropped.';

  @override
  String get conflictDiffLegend =>
      'Lines only in the copy are marked +, lines only in the current file are marked -.';

  @override
  String get conflictCurrentFile => 'Current file';

  @override
  String get conflictCopy => 'Copy';

  @override
  String get conflictKeepBoth => 'Keep both';

  @override
  String get conflictDropCopy => 'Drop the copy';

  @override
  String get conflictKeepCurrent => 'Keep the current file';

  @override
  String get conflictKeepCopy => 'Keep the copy';

  @override
  String get conflictCopyDeleted => 'Copy deleted';

  @override
  String conflictCopyKeptAs(String path) {
    return 'Copy kept as $path';
  }

  @override
  String conflictCannotResolve(String error) {
    return 'The conflict can\'t be resolved: $error';
  }

  @override
  String get mainNavCalendar => 'Calendar';

  @override
  String get mainNavNotes => 'Notes';

  @override
  String get mainNavSettings => 'Settings';

  @override
  String get mainStorageChoiceTitle => 'Where should your files live?';

  @override
  String get mainStorageChoiceBody =>
      'PlaneTxt keeps your days and notes as plain Markdown files.\n\nPick a folder shared by a sync app (Syncthing, Dropbox, ...) to reach them from your other devices. By default they stay private to PlaneTxt: sync apps cannot see them, and uninstalling the app deletes them.\n\nYou can change this later in Settings.';

  @override
  String get mainKeepDefault => 'Keep default';

  @override
  String get mainChooseFolder => 'Choose a folder';

  @override
  String get mainStorageLost =>
      'Your storage folder can\'t be reached (deleted, moved, or access revoked). Until you select it again, changes are saved to the app\'s private folder and won\'t sync.';

  @override
  String get mainLater => 'Later';

  @override
  String get mainSelectFolder => 'Select folder';

  @override
  String mainConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files have two conflicting versions.',
      one: 'A file has two conflicting versions.',
    );
    return '$_temp0';
  }

  @override
  String get mainResolve => 'Resolve';

  @override
  String get mainBuildingCache => 'Building cache...';

  @override
  String mainBuildingCacheProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Building cache... $done/$total files',
      one: 'Building cache... $done/$total file',
    );
    return '$_temp0';
  }

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarSearchTooltip => 'Search days and notes';

  @override
  String get calendarQuickAddTooltip => 'Quick add event or todo';

  @override
  String get calendarEditTooltip => 'Edit daily notes';

  @override
  String get calendarMoreTooltip => 'More';

  @override
  String get calendarCarryOverMenu => 'Carry over undone todos';

  @override
  String get calendarWeekReviewMenu => 'Week review';

  @override
  String calendarUndoneOn(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count todos left undone on $day',
      one: '1 todo left undone on $day',
    );
    return '$_temp0';
  }

  @override
  String get calendarCarryOver => 'Carry over';

  @override
  String get calendarNothingToday => 'Nothing planned yet today';

  @override
  String get calendarNothingThisDay => 'Nothing for this day';

  @override
  String get calendarStartDay => 'Start the day';

  @override
  String get calendarWriteDay => 'Write this day';

  @override
  String get calendarQuickAdd => 'Quick add';

  @override
  String calendarSaveFailed(String error) {
    return 'Could not save: $error';
  }

  @override
  String get calendarReadFailed =>
      'This day\'s file could not be read (is it valid UTF-8 text?). It was left untouched.';

  @override
  String get calendarNoUndoneTodos => 'No undone todos found in previous days';

  @override
  String calendarTodosMoved(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count todos to $date',
      one: 'Moved 1 todo to $date',
    );
    return '$_temp0';
  }

  @override
  String calendarTodosCopied(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count todos to $date',
      one: 'Copied 1 todo to $date',
    );
    return '$_temp0';
  }

  @override
  String get quickAddTitle => 'Quick Add';

  @override
  String quickAddAddingTo(String date) {
    return 'Adding to $date';
  }

  @override
  String get quickAddEvent => 'Event';

  @override
  String get quickAddTodo => 'Todo';

  @override
  String get quickAddLog => 'Log';

  @override
  String get quickAddNote => 'Note';

  @override
  String get quickAddTitleHint => 'Enter title...';

  @override
  String get quickAddAddEvent => 'Add Event';

  @override
  String get quickAddAddTodo => 'Add Todo';

  @override
  String get quickAddAddLog => 'Add Log';

  @override
  String get quickAddSaveNote => 'Save Note';

  @override
  String get quickAddTitleRequired => 'Please enter a title';

  @override
  String get quickAddEventAdded => 'Event added';

  @override
  String get quickAddTodoAdded => 'Todo added';

  @override
  String get quickAddLogAdded => 'Log added';

  @override
  String get quickAddNoteSaved => 'Note saved';

  @override
  String get refillTitle => 'Carry over undone todos';

  @override
  String get refillMove => 'Move';

  @override
  String get refillCopy => 'Copy';

  @override
  String get refillMoveHelp =>
      'They leave their day and appear on the selected one.';

  @override
  String get refillCopyHelp =>
      'They stay in their day and also appear on the selected one.';

  @override
  String get refillSelectAll => 'Select All';

  @override
  String get refillSelectNone => 'Select None';

  @override
  String get refillMoveHere => 'Move here';

  @override
  String get refillCopyHere => 'Copy here';

  @override
  String get weekReviewTitle => 'Week review';

  @override
  String get weekReviewPreviousWeek => 'Previous week';

  @override
  String get weekReviewNextWeek => 'Next week';

  @override
  String weekReviewRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String weekReviewSummary(int doneCount, int openCount, int eventCount) {
    String _temp0 = intl.Intl.pluralLogic(
      eventCount,
      locale: localeName,
      other: '$eventCount events',
      one: '1 event',
    );
    return '$doneCount done, $openCount still open, $_temp0';
  }

  @override
  String get weekReviewCarriedOver => 'Carried over';

  @override
  String weekReviewOnDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'on $count days',
      one: 'on 1 day',
    );
    return '$_temp0';
  }

  @override
  String get weekReviewStillOpen => 'Still open';

  @override
  String get weekReviewDone => 'Done';

  @override
  String get weekReviewEvents => 'Events';

  @override
  String get dayEvents => 'Events';

  @override
  String get dayTasks => 'Tasks';

  @override
  String get dayLogs => 'Logs';

  @override
  String get dayNotes => 'Notes';

  @override
  String get errorInitFailed =>
      'Failed to initialize the application. Please restart app.';

  @override
  String get errorFileOperation =>
      'Failed to perform file operation. Please check your storage permissions.';

  @override
  String get errorDirectory =>
      'Failed to access directory. Please check your storage permissions.';

  @override
  String get errorPermissionDenied =>
      'Permission denied. Please grant necessary permissions.';

  @override
  String get errorParse =>
      'Failed to parse content. The file format may be invalid.';

  @override
  String get errorValidation =>
      'Invalid input. Please check your data and try again.';

  @override
  String get errorNetwork =>
      'Network error. Please check your internet connection.';

  @override
  String get errorWidget => 'Widget operation failed. Please try again.';

  @override
  String get errorNotification =>
      'Failed to send notification. Please check your notification settings.';

  @override
  String get errorGeneric => 'An error occurred. Please try again.';

  @override
  String get errorScreenTitle => 'Oops! Something went wrong';

  @override
  String get errorUnexpected =>
      'An unexpected error occurred. Please restart the app.';

  @override
  String get errorTemplateEmpty => 'The template cannot be empty.';

  @override
  String get errorTemplatePathSeparator =>
      'The template cannot hold a path separator.';

  @override
  String get errorTemplateIllegalCharacters =>
      'The template cannot hold : * ? \" < > | characters.';

  @override
  String get errorTemplateLeadingDot => 'The template cannot start with a dot.';

  @override
  String errorTemplateMissing(String placeholder) {
    return 'The template must hold $placeholder.';
  }

  @override
  String errorTemplateRepeated(String placeholder) {
    return 'The template must hold $placeholder only once.';
  }

  @override
  String shareSaveError(String error) {
    return 'Could not save: $error';
  }

  @override
  String get icsFileEmpty => 'File is empty or could not be read';

  @override
  String icsReadError(String error) {
    return 'Error reading file: $error';
  }

  @override
  String get icsNotACalendar =>
      'This is not a calendar file (.ics): nothing was imported';

  @override
  String get icsNoEvents => 'No events found in calendar file';

  @override
  String icsProcessError(String error) {
    return 'Error processing calendar: $error';
  }

  @override
  String get icsAddTitle => 'Add Calendar Events';

  @override
  String icsFoundEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Found $count events to add:',
      one: 'Found 1 event to add:',
    );
    return '$_temp0';
  }

  @override
  String get icsAddButton => 'Add Events';

  @override
  String get icsAlreadyThere => 'These events are already in PlaneTxt';

  @override
  String icsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count events',
      one: 'Added 1 event',
    );
    return '$_temp0';
  }

  @override
  String icsAddedSomeSkipped(int added, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: 'Added $added events',
      one: 'Added 1 event',
    );
    return '$_temp0, $skipped already there';
  }

  @override
  String icsAddError(String error) {
    return 'Error adding events: $error';
  }

  @override
  String get notificationChannelName => 'Event Reminders';

  @override
  String get notificationChannelDescription =>
      'Notifications for upcoming events in PlaneTxt';

  @override
  String get notificationOpenAction => 'Open notification';

  @override
  String get homeWidgetNoContentToday => 'No content for today';

  @override
  String get homeWidgetEvents => 'Events';

  @override
  String get homeWidgetTasks => 'Tasks';

  @override
  String get homeWidgetNoEventsOrTasks => 'No events or tasks for today';

  @override
  String get homeWidgetNoRecentNotes => 'No recent notes';
}
