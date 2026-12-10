///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en._(_root);
	late final Translations$common$en common = Translations$common$en._(_root);
	late final Translations$errors$en errors = Translations$errors$en._(_root);
	late final Translations$appearance$en appearance = Translations$appearance$en._(_root);
	late final Translations$auth$en auth = Translations$auth$en._(_root);
	late final Translations$shell$en shell = Translations$shell$en._(_root);
	late final Translations$profile$en profile = Translations$profile$en._(_root);
	late final Translations$applications$en applications = Translations$applications$en._(_root);
	late final Translations$notifications$en notifications = Translations$notifications$en._(_root);
	late final Translations$form$en form = Translations$form$en._(_root);
	late final Translations$documents$en documents = Translations$documents$en._(_root);
	late final Translations$tracker$en tracker = Translations$tracker$en._(_root);
	late final Translations$lock$en lock = Translations$lock$en._(_root);
	late final Translations$student$en student = Translations$student$en._(_root);
	late final Translations$gallery$en gallery = Translations$gallery$en._(_root);
	late final Translations$security$en security = Translations$security$en._(_root);
	late final Translations$helpdesk$en helpdesk = Translations$helpdesk$en._(_root);
	late final Translations$parent$en parent = Translations$parent$en._(_root);
	late final Translations$teacher$en teacher = Translations$teacher$en._(_root);
	late final Translations$counselling$en counselling = Translations$counselling$en._(_root);
	late final Translations$staff$en staff = Translations$staff$en._(_root);
	late final Translations$staffPortal$en staffPortal = Translations$staffPortal$en._(_root);
	late final Translations$announcements$en announcements = Translations$announcements$en._(_root);
	late final Translations$admissionsOffice$en admissionsOffice = Translations$admissionsOffice$en._(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Heuser'
	String get name => 'Heuser';

	/// en: 'Where learning knows no limits'
	String get tagline => 'Where learning knows no limits';
}

// Path: common
class Translations$common$en {
	Translations$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Try again'
	String get retry => 'Try again';

	/// en: 'Discard what you typed?'
	String get discardTitle => 'Discard what you typed?';

	/// en: 'Discard'
	String get discard => 'Discard';

	/// en: 'Keep editing'
	String get keepEditing => 'Keep editing';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Continue'
	String get kContinue => 'Continue';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Loading…'
	String get loading => 'Loading…';

	/// en: 'You're offline. We'll retry when you're back.'
	String get offline => 'You\'re offline. We\'ll retry when you\'re back.';

	/// en: 'Something went wrong. Please try again.'
	String get somethingWentWrong => 'Something went wrong. Please try again.';

	/// en: 'Sign out'
	String get signOut => 'Sign out';

	/// en: 'Later'
	String get later => 'Later';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'Not added'
	String get notAdded => 'Not added';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'No matches'
	String get noMatches => 'No matches';

	/// en: 'Could not load. Try again.'
	String get tryAgainLoad => 'Could not load. Try again.';

	/// en: 'Choose…'
	String get choose => 'Choose…';

	/// en: 'More'
	String get more => 'More';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No internet connection. Check your connection and try again.'
	String get noConnection => 'No internet connection. Check your connection and try again.';

	/// en: 'We can't reach the college right now. Please try again shortly.'
	String get unreachable => 'We can\'t reach the college right now. Please try again shortly.';

	/// en: 'That took too long. Please try again.'
	String get timeout => 'That took too long. Please try again.';

	/// en: 'Your session has ended. Please sign in again.'
	String get sessionExpired => 'Your session has ended. Please sign in again.';

	/// en: 'You don't have access to that.'
	String get forbidden => 'You don\'t have access to that.';

	/// en: 'We couldn't find that.'
	String get notFound => 'We couldn\'t find that.';

	/// en: 'Please check the details and try again.'
	String get invalid => 'Please check the details and try again.';

	/// en: 'That didn't go through. Please try again.'
	String get conflict => 'That didn\'t go through. Please try again.';

	/// en: 'Too many attempts. Please wait a minute and try again.'
	String get rateLimited => 'Too many attempts. Please wait a minute and try again.';

	/// en: 'The college has switched this part of the app off for now. Please check back later.'
	String get moduleDisabled => 'The college has switched this part of the app off for now. Please check back later.';

	/// en: 'The college's server had a problem. Please try again.'
	String get server => 'The college\'s server had a problem. Please try again.';

	/// en: 'Please confirm it's you, then try again.'
	String get reauthenticate => 'Please confirm it\'s you, then try again.';

	/// en: 'Admissions are closed right now. Please check back later.'
	String get admissionsClosed => 'Admissions are closed right now. Please check back later.';
}

// Path: appearance
class Translations$appearance$en {
	Translations$appearance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appearance'
	String get title => 'Appearance';

	/// en: 'Colour mode'
	String get modeTitle => 'Colour mode';

	/// en: 'System'
	String get modeSystem => 'System';

	/// en: 'Light'
	String get modeLight => 'Light';

	/// en: 'Dark'
	String get modeDark => 'Dark';

	/// en: 'Theme'
	String get presetTitle => 'Theme';

	/// en: 'Pick the palette you like. The college can change the default at any time.'
	String get presetHint => 'Pick the palette you like. The college can change the default at any time.';

	/// en: 'Your college has chosen the theme for everyone.'
	String get presetLocked => 'Your college has chosen the theme for everyone.';

	/// en: 'Set by college'
	String get setByAdmin => 'Set by college';

	/// en: 'Use the college default'
	String get resetPreset => 'Use the college default';
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your next step toward excellence'
	String get welcomeTitle => 'Your next step toward excellence';

	/// en: 'Apply to {name}, track your application and stay in touch with admissions.'
	String get welcomeBody => 'Apply to {name}, track your application and stay in touch with admissions.';

	/// en: 'Sign in'
	String get signIn => 'Sign in';

	/// en: 'Create account'
	String get createAccount => 'Create account';

	/// en: 'Continue with Google'
	String get continueWithGoogle => 'Continue with Google';

	/// en: 'Continue with Apple'
	String get continueWithApple => 'Continue with Apple';

	/// en: 'or'
	String get or => 'or';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'you@example.com'
	String get emailHint => 'you@example.com';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'At least 8 characters'
	String get passwordHint => 'At least 8 characters';

	/// en: 'Confirm password'
	String get confirmPassword => 'Confirm password';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'CNIC / B-Form'
	String get cnic => 'CNIC / B-Form';

	/// en: '13 digits, optional for now'
	String get cnicHelper => '13 digits, optional for now';

	/// en: 'Mobile number'
	String get phone => 'Mobile number';

	/// en: 'Forgot password?'
	String get forgotPassword => 'Forgot password?';

	/// en: 'Email me a sign-in code instead'
	String get signInWithCode => 'Email me a sign-in code instead';

	/// en: 'New to {name}?'
	String get noAccount => 'New to {name}?';

	/// en: 'Already have an account?'
	String get haveAccount => 'Already have an account?';

	/// en: 'By continuing you agree to the admissions terms of {name}.'
	String get termsNote => 'By continuing you agree to the admissions terms of {name}.';

	/// en: 'You were signed out because your session ended.'
	String get signedOutServer => 'You were signed out because your session ended.';

	/// en: 'We couldn't reach the college to restore your session.'
	String get signedOutOffline => 'We couldn\'t reach the college to restore your session.';

	/// en: 'Enter a valid email address.'
	String get invalidEmail => 'Enter a valid email address.';

	/// en: 'Use at least 8 characters.'
	String get passwordTooShort => 'Use at least 8 characters.';

	/// en: 'The passwords don't match.'
	String get passwordsDiffer => 'The passwords don\'t match.';

	/// en: 'Check your email'
	String get verifyTitle => 'Check your email';

	/// en: 'We sent a 6-character code to {email}. Enter it below.'
	String get verifyBody => 'We sent a 6-character code to {email}. Enter it below.';

	/// en: 'That code isn't right. Check it and try again.'
	String get verifyCodeInvalid => 'That code isn\'t right. Check it and try again.';

	/// en: 'Send a new code'
	String get resendCode => 'Send a new code';

	/// en: 'A new code is on its way.'
	String get codeSent => 'A new code is on its way.';

	/// en: 'Two-step verification'
	String get mfaTitle => 'Two-step verification';

	/// en: 'Enter the 6-digit code from your authenticator app.'
	String get mfaBody => 'Enter the 6-digit code from your authenticator app.';

	/// en: 'Use a recovery code'
	String get mfaRecovery => 'Use a recovery code';

	/// en: 'Recovery code'
	String get mfaRecoveryHint => 'Recovery code';

	/// en: 'Sign in with a code'
	String get loginCodeTitle => 'Sign in with a code';

	/// en: 'We'll email you a one-time code so you don't need your password.'
	String get loginCodeBody => 'We\'ll email you a one-time code so you don\'t need your password.';

	/// en: 'Send code'
	String get loginCodeSend => 'Send code';

	/// en: 'Enter your code'
	String get loginCodeConfirmTitle => 'Enter your code';

	/// en: 'Type the code we emailed to {email}.'
	String get loginCodeConfirmBody => 'Type the code we emailed to {email}.';

	/// en: 'Reset your password'
	String get forgotTitle => 'Reset your password';

	/// en: 'Enter your email and we'll send you a link to set a new password.'
	String get forgotBody => 'Enter your email and we\'ll send you a link to set a new password.';

	/// en: 'Send reset link'
	String get forgotSend => 'Send reset link';

	/// en: 'Check your inbox'
	String get forgotSentTitle => 'Check your inbox';

	/// en: 'If an account exists for {email}, a reset link is on its way.'
	String get forgotSentBody => 'If an account exists for {email}, a reset link is on its way.';

	/// en: 'Choose a new password'
	String get resetTitle => 'Choose a new password';

	/// en: 'Pick something you'll remember. You'll sign in again afterwards.'
	String get resetBody => 'Pick something you\'ll remember. You\'ll sign in again afterwards.';

	/// en: 'Set password'
	String get resetSubmit => 'Set password';

	/// en: 'Password updated'
	String get resetDoneTitle => 'Password updated';

	/// en: 'Sign in with your new password.'
	String get resetDoneBody => 'Sign in with your new password.';

	/// en: 'This reset link is invalid or has expired.'
	String get resetInvalidKey => 'This reset link is invalid or has expired.';

	/// en: 'Welcome, {name}'
	String get choiceTitle => 'Welcome, {name}';

	/// en: 'We don't have an account for {email} yet. Would you like to apply for admission to {college}?'
	String get choiceBody => 'We don\'t have an account for {email} yet. Would you like to apply for admission to {college}?';

	/// en: 'Apply for admission'
	String get choiceApply => 'Apply for admission';

	/// en: 'Use a different account'
	String get choiceNotMe => 'Use a different account';

	/// en: 'Nothing to show here yet'
	String get noPortalTitle => 'Nothing to show here yet';

	/// en: 'Your account doesn't have a mobile portal. Please use the web portal or contact the admissions office.'
	String get noPortalBody => 'Your account doesn\'t have a mobile portal. Please use the web portal or contact the admissions office.';

	/// en: 'Back to sign in'
	String get backToSignIn => 'Back to sign in';

	/// en: 'Google sign-in didn't complete.'
	String get googleFailed => 'Google sign-in didn\'t complete.';

	/// en: 'Sign in with Apple didn't complete.'
	String get appleFailed => 'Sign in with Apple didn\'t complete.';

	/// en: 'Verification code'
	String get codeFieldLabel => 'Verification code';
}

// Path: shell
class Translations$shell$en {
	Translations$shell$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Applications'
	String get applications => 'Applications';

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Timetable'
	String get timetable => 'Timetable';

	/// en: 'Results'
	String get results => 'Results';

	/// en: 'Inbox'
	String get inbox => 'Inbox';

	/// en: 'Me'
	String get me => 'Me';

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	late final Translations$shell$portal$en portal = Translations$shell$portal$en._(_root);

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Homework'
	String get homework => 'Homework';

	/// en: 'Approvals'
	String get approvals => 'Approvals';

	/// en: 'Find'
	String get find => 'Find';
}

// Path: profile
class Translations$profile$en {
	Translations$profile$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Appearance'
	String get appearance => 'Appearance';

	/// en: 'Change password'
	String get changePassword => 'Change password';

	/// en: 'Set a password'
	String get setPassword => 'Set a password';

	/// en: 'About'
	String get about => 'About';

	/// en: 'Version {version}'
	String get version => 'Version {version}';

	/// en: 'Sign out?'
	String get signOutConfirmTitle => 'Sign out?';

	/// en: 'You'll need your email and password to sign back in.'
	String get signOutConfirmBody => 'You\'ll need your email and password to sign back in.';

	/// en: 'Showing your last known details. We'll refresh when you're back online.'
	String get offlineSnapshot => 'Showing your last known details. We\'ll refresh when you\'re back online.';

	/// en: 'Enter your current password, then the new one twice.'
	String get changePasswordBody => 'Enter your current password, then the new one twice.';

	/// en: 'You signed in with Google or Apple. Set a password to sign in with your email too.'
	String get setPasswordBody => 'You signed in with Google or Apple. Set a password to sign in with your email too.';

	/// en: 'Current password'
	String get currentPassword => 'Current password';

	/// en: 'New password'
	String get newPassword => 'New password';

	/// en: 'Enter your current password.'
	String get currentPasswordNeeded => 'Enter your current password.';

	/// en: 'Password saved.'
	String get passwordChanged => 'Password saved.';

	/// en: 'Security'
	String get security => 'Security';

	/// en: 'App lock'
	String get appLock => 'App lock';

	/// en: 'Ask for your fingerprint, face or phone PIN when you open the app.'
	String get appLockSub => 'Ask for your fingerprint, face or phone PIN when you open the app.';

	/// en: 'Some work hasn't been sent'
	String get signOutUnsentTitle => 'Some work hasn\'t been sent';

	/// en: 'Sign out and delete it'
	String get signOutUnsentConfirm => 'Sign out and delete it';
}

// Path: applications
class Translations$applications$en {
	Translations$applications$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your applications'
	String get title => 'Your applications';

	/// en: 'No applications yet'
	String get emptyTitle => 'No applications yet';

	/// en: 'Start your application and we'll guide you through every step.'
	String get emptyBody => 'Start your application and we\'ll guide you through every step.';

	/// en: 'Start an application'
	String get start => 'Start an application';

	/// en: 'Start another application'
	String get startAnother => 'Start another application';

	/// en: 'Copy family details?'
	String get copyFamilyTitle => 'Copy family details?';

	/// en: 'Save time by copying parents, address and emergency contact from an earlier application.'
	String get copyFamilyBody => 'Save time by copying parents, address and emergency contact from an earlier application.';

	/// en: 'Copy from {name}'
	String get copyFamilyFrom => 'Copy from {name}';

	/// en: 'Start fresh'
	String get copyFamilyNone => 'Start fresh';

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Continue'
	String get continueDraft => 'Continue';

	/// en: 'Track'
	String get track => 'Track';

	/// en: 'Step {step} of 3'
	String get stepOf => 'Step {step} of 3';

	/// en: 'Updated {when}'
	String get updated => 'Updated {when}';

	/// en: 'just now'
	String get justNow => 'just now';

	/// en: '{n} min ago'
	String get minutesAgo => '{n} min ago';

	/// en: '{n} h ago'
	String get hoursAgo => '{n} h ago';

	/// en: '{n} d ago'
	String get daysAgo => '{n} d ago';

	/// en: 'Delete draft'
	String get deleteDraft => 'Delete draft';

	/// en: 'Delete this draft?'
	String get deleteDraftTitle => 'Delete this draft?';

	/// en: 'Everything you've typed in it will be gone.'
	String get deleteDraftBody => 'Everything you\'ve typed in it will be gone.';

	/// en: 'Draft deleted.'
	String get deleted => 'Draft deleted.';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Withdraw this application?'
	String get withdrawTitle => 'Withdraw this application?';

	/// en: 'The office will be told. You can start a new application later.'
	String get withdrawBody => 'The office will be told. You can start a new application later.';

	/// en: 'Application withdrawn.'
	String get withdrawn => 'Application withdrawn.';

	/// en: 'Admissions are closed'
	String get closedTitle => 'Admissions are closed';

	/// en: 'Applications are not being accepted right now. Please check back later.'
	String get closedBody => 'Applications are not being accepted right now. Please check back later.';

	/// en: 'Couldn't load your applications'
	String get loadFailedTitle => 'Couldn\'t load your applications';

	/// en: 'AS Level · first year'
	String get levelAS => 'AS Level · first year';

	/// en: 'A2 Level · joining second year'
	String get levelA2 => 'A2 Level · joining second year';

	/// en: 'Application sent'
	String get sentTitle => 'Application sent';

	/// en: 'Thank you. We'll be in touch about your documents and interview.'
	String get sentBody => 'Thank you. We\'ll be in touch about your documents and interview.';

	/// en: 'Tracking arrives in the next update. Watch your email for now.'
	String get trackerSoon => 'Tracking arrives in the next update. Watch your email for now.';
}

// Path: notifications
class Translations$notifications$en {
	Translations$notifications$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'You're all caught up'
	String get emptyTitle => 'You\'re all caught up';

	/// en: 'New messages from the college will appear here.'
	String get emptyBody => 'New messages from the college will appear here.';

	/// en: 'Mark all read'
	String get markAllRead => 'Mark all read';

	/// en: 'Couldn't load your notifications'
	String get loadFailed => 'Couldn\'t load your notifications';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Unread'
	String get unreadA11y => 'Unread';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Earlier'
	String get earlier => 'Earlier';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	late final Translations$notifications$prefs$en prefs = Translations$notifications$prefs$en._(_root);
}

// Path: form
class Translations$form$en {
	Translations$form$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$form$steps$en steps = Translations$form$steps$en._(_root);
	late final Translations$form$meta$en meta = Translations$form$meta$en._(_root);
	late final Translations$form$lede$en lede = Translations$form$lede$en._(_root);

	/// en: 'Step'
	String get step => 'Step';

	/// en: 'of'
	String get of => 'of';

	/// en: 'Finish later'
	String get finishLater => 'Finish later';

	/// en: 'Send application'
	String get sendApplication => 'Send application';

	/// en: 'Sending'
	String get sending => 'Sending';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Saved just now'
	String get savedJustNow => 'Saved just now';

	/// en: 'Saving…'
	String get saving => 'Saving…';

	/// en: 'Not saved'
	String get notSaved => 'Not saved';

	/// en: 'Saved on this phone. We'll send it when you're back online.'
	String get offlineSaved => 'Saved on this phone. We\'ll send it when you\'re back online.';

	/// en: 'A few things still need you. They're marked in red.'
	String get fixMarked => 'A few things still need you. They\'re marked in red.';

	/// en: 'Resume unsaved changes?'
	String get resumeTitle => 'Resume unsaved changes?';

	/// en: 'You made changes on this phone that never reached the college. Continue with them, or go back to the saved copy.'
	String get resumeBody => 'You made changes on this phone that never reached the college. Continue with them, or go back to the saved copy.';

	/// en: 'Resume'
	String get resumeYes => 'Resume';

	/// en: 'Use saved copy'
	String get resumeNo => 'Use saved copy';

	/// en: 'Saved. Pick up where you left off any time from your applications.'
	String get leftToast => 'Saved. Pick up where you left off any time from your applications.';

	/// en: 'Fields marked * are required.'
	String get requiredLegend => 'Fields marked * are required.';

	/// en: 'optional'
	String get optional => 'optional';

	/// en: 'from sign-in'
	String get prefilled => 'from sign-in';

	/// en: 'Not listed? Enter it manually'
	String get notListed => 'Not listed? Enter it manually';

	/// en: 'Search the list instead'
	String get searchInstead => 'Search the list instead';

	/// en: 'Type the name'
	String get typeNameHint => 'Type the name';

	late final Translations$form$about$en about = Translations$form$about$en._(_root);
	late final Translations$form$address$en address = Translations$form$address$en._(_root);
	late final Translations$form$parents$en parents = Translations$form$parents$en._(_root);
	late final Translations$form$emergency$en emergency = Translations$form$emergency$en._(_root);
	late final Translations$form$siblings$en siblings = Translations$form$siblings$en._(_root);
	late final Translations$form$school$en school = Translations$form$school$en._(_root);
	late final Translations$form$grades$en grades = Translations$form$grades$en._(_root);
	late final Translations$form$subjects$en subjects = Translations$form$subjects$en._(_root);
	late final Translations$form$referee$en referee = Translations$form$referee$en._(_root);
	late final Translations$form$beyond$en beyond = Translations$form$beyond$en._(_root);
	late final Translations$form$statement$en statement = Translations$form$statement$en._(_root);
	late final Translations$form$documentsBlock$en documentsBlock = Translations$form$documentsBlock$en._(_root);
	late final Translations$form$review$en review = Translations$form$review$en._(_root);
	late final Translations$form$declaration$en declaration = Translations$form$declaration$en._(_root);
	late final Translations$form$errors$en errors = Translations$form$errors$en._(_root);
}

// Path: documents
class Translations$documents$en {
	Translations$documents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$documents$groups$en groups = Translations$documents$groups$en._(_root);
	late final Translations$documents$pills$en pills = Translations$documents$pills$en._(_root);

	/// en: 'The office asked for a clearer copy. Please upload it again.'
	String get replaceSub => 'The office asked for a clearer copy. Please upload it again.';

	/// en: 'Upload'
	String get upload => 'Upload';

	/// en: 'Replace'
	String get replace => 'Replace';

	/// en: 'Later'
	String get later => 'Later';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Send a new copy'
	String get sendNewCopy => 'Send a new copy';

	/// en: 'Add another'
	String get addAnother => 'Add another';

	/// en: 'Uploading file'
	String get uploading => 'Uploading file';

	/// en: 'Another overall result statement'
	String get anotherOverallTitle => 'Another overall result statement';

	/// en: 'For subjects from a later sitting. Each statement is kept.'
	String get anotherOverallSub => 'For subjects from a later sitting. Each statement is kept.';

	/// en: '1 earlier copy kept on your record'
	String get earlierOne => '1 earlier copy kept on your record';

	/// en: '{n} earlier copies kept on your record'
	String get earlierMany => '{n} earlier copies kept on your record';

	/// en: 'was verified'
	String get wasVerified => 'was verified';

	/// en: 'replacement requested'
	String get replacementRequested => 'replacement requested';

	/// en: 'replaced before checking'
	String get replacedBefore => 'replaced before checking';

	/// en: 'File'
	String get file => 'File';

	late final Translations$documents$resultTitle$en resultTitle = Translations$documents$resultTitle$en._(_root);

	/// en: 'Upload it when results are announced.'
	String get resultSubPredicted => 'Upload it when results are announced.';

	/// en: 'You can add it now or later.'
	String get resultSubNow => 'You can add it now or later.';

	/// en: 'Awaiting result. Add it when it's announced, or send another combined statement.'
	String get resultAwaiting => 'Awaiting result. Add it when it\'s announced, or send another combined statement.';

	/// en: 'Add a file'
	String get pickTitle => 'Add a file';

	/// en: 'Take a photo'
	String get camera => 'Take a photo';

	/// en: 'Choose a photo'
	String get gallery => 'Choose a photo';

	/// en: 'Choose a file (PDF or image)'
	String get pickFile => 'Choose a file (PDF or image)';

	/// en: '{name} added.'
	String get added => '{name} added.';

	/// en: '{name} removed.'
	String get removed => '{name} removed.';

	/// en: 'Could not upload the file.'
	String get uploadFailed => 'Could not upload the file.';

	/// en: 'Could not remove the file.'
	String get removeFailed => 'Could not remove the file.';

	/// en: '{name} certificate'
	String get certificateFor => '{name} certificate';

	/// en: 'Result'
	String get result => 'Result';

	/// en: 'View'
	String get open => 'View';
}

// Path: tracker
class Translations$tracker$en {
	Translations$tracker$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hi {name}, here's where you are.'
	String get hi => 'Hi {name}, here\'s where you are.';

	/// en: 'Hi there, here's where you are.'
	String get hiThere => 'Hi there, here\'s where you are.';

	/// en: 'Everything happens here: interview, documents, offer, fees and enrollment.'
	String get lede => 'Everything happens here: interview, documents, offer, fees and enrollment.';

	/// en: 'Reference'
	String get reference => 'Reference';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Reference copied.'
	String get copied => 'Reference copied.';

	late final Translations$tracker$tabs$en tabs = Translations$tracker$tabs$en._(_root);

	/// en: 'Nothing left to do on this application.'
	String get nothingLeft => 'Nothing left to do on this application.';

	/// en: 'Every file is checked by the admissions office. If they need a clearer copy, an upload button appears here. You can send a newer result slip at any time before your offer; earlier copies stay on your record.'
	String get docsHint => 'Every file is checked by the admissions office. If they need a clearer copy, an upload button appears here. You can send a newer result slip at any time before your offer; earlier copies stay on your record.';

	/// en: 'A read-only copy of what you sent, exactly as the admissions office sees it. Contact the office if something needs correcting.'
	String get formHint => 'A read-only copy of what you sent, exactly as the admissions office sees it. Contact the office if something needs correcting.';

	/// en: 'Nothing yet.'
	String get historyEmpty => 'Nothing yet.';

	late final Translations$tracker$status$en status = Translations$tracker$status$en._(_root);
	late final Translations$tracker$docsTask$en docsTask = Translations$tracker$docsTask$en._(_root);
	late final Translations$tracker$interview$en interview = Translations$tracker$interview$en._(_root);
	late final Translations$tracker$slots$en slots = Translations$tracker$slots$en._(_root);
	late final Translations$tracker$trials$en trials = Translations$tracker$trials$en._(_root);
	late final Translations$tracker$aid$en aid = Translations$tracker$aid$en._(_root);
	late final Translations$tracker$enrolled$en enrolled = Translations$tracker$enrolled$en._(_root);
	late final Translations$tracker$results$en results = Translations$tracker$results$en._(_root);
	late final Translations$tracker$offer$en offer = Translations$tracker$offer$en._(_root);
	late final Translations$tracker$payment$en payment = Translations$tracker$payment$en._(_root);

	/// en: 'Stage {n} of {total}: {stage}'
	String get stageSummary => 'Stage {n} of {total}: {stage}';

	/// en: 'All {total} stages complete'
	String get stagesDone => 'All {total} stages complete';

	/// en: 'This application has ended'
	String get stagesEnded => 'This application has ended';

	late final Translations$tracker$taskState$en taskState = Translations$tracker$taskState$en._(_root);

	/// en: '{day} at {time}'
	String get slotAt => '{day} at {time}';
}

// Path: lock
class Translations$lock$en {
	Translations$lock$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Heuser is locked'
	String get title => 'Heuser is locked';

	/// en: 'Unlock with your fingerprint, face or phone PIN.'
	String get body => 'Unlock with your fingerprint, face or phone PIN.';

	/// en: 'Unlock'
	String get unlock => 'Unlock';

	/// en: 'Unlock Heuser'
	String get reason => 'Unlock Heuser';

	/// en: 'Confirm it is you to turn on app lock'
	String get enableReason => 'Confirm it is you to turn on app lock';
}

// Path: student
class Translations$student$en {
	Translations$student$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overall attendance'
	String get overall => 'Overall attendance';

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String ofClasses({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{attended} of 1 class',
		other: '{attended} of {n} classes',
	);

	/// en: 'Overall attendance {percent} percent'
	String get percentSemantics => 'Overall attendance {percent} percent';

	/// en: 'Your percentage counts after {n} more classes'
	String get notCounting => 'Your percentage counts after {n} more classes';

	/// en: 'Attendance figures will show here once term starts.'
	String get noStanding => 'Attendance figures will show here once term starts.';

	/// en: 'until {time}'
	String get until => 'until {time}';

	/// en: 'No classes today'
	String get noClasses => 'No classes today';

	/// en: 'Next: {day} · {time} · {subject}'
	String get nextClass => 'Next: {day} · {time} · {subject}';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'No more classes today'
	String get dayDone => 'No more classes today';

	/// en: '{subject} · {room}'
	String get classPlace => '{subject} · {room}';

	/// en: 'Changed'
	String get changed => 'Changed';

	/// en: 'Extra'
	String get extra => 'Extra';

	/// en: 'Online'
	String get online => 'Online';

	/// en: 'In at {time}'
	String get gateIn => 'In at {time}';

	/// en: 'By subject'
	String get bySubject => 'By subject';

	/// en: 'Subject'
	String get colSubject => 'Subject';

	/// en: 'Held'
	String get colHeld => 'Held';

	/// en: 'Present'
	String get colPresent => 'Present';

	/// en: '%'
	String get colPercent => '%';

	/// en: '{held} held · {present} present'
	String get heldPresent => '{held} held · {present} present';

	/// en: 'Below {requirement}%'
	String get belowLine => 'Below {requirement}%';

	/// en: 'Flag · {level}%'
	String get flagOpen => 'Flag · {level}%';

	/// en: 'Flags'
	String get flagsTitle => 'Flags';

	/// en: '{level}%: {action}'
	String get flagNote => '{level}%: {action}';

	/// en: 'What the lines mean'
	String get linesTitle => 'What the lines mean';

	/// en: '{level}% (requirement): {action}'
	String get lineNoteRequirement => '{level}% (requirement): {action}';

	/// en: '(one) {Counts after 1 more class} (other) {Counts after {n} more classes}'
	String countsAfter({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Counts after 1 more class',
		other: 'Counts after {n} more classes',
	);

	/// en: '{subject} is below {requirement}%. Attend every class to recover.'
	String get belowHint => '{subject} is below {requirement}%. Attend every class to recover.';

	/// en: 'Don't miss the next {subject} class: one more absence takes it below {threshold}%.'
	String get canMissNone => 'Don\'t miss the next {subject} class: one more absence takes it below {threshold}%.';

	/// en: '(one) {You can miss 1 more {subject} class and stay at {threshold}% or above.} (other) {You can miss {n} more {subject} classes and stay at {threshold}% or above.}'
	String canMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 more {subject} class and stay at {threshold}% or above.',
		other: 'You can miss {n} more {subject} classes and stay at {threshold}% or above.',
	);

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	/// en: 'Couldn't load today'
	String get loadFailedTitle => 'Couldn\'t load today';

	late final Translations$student$restriction$en restriction = Translations$student$restriction$en._(_root);

	/// en: '–'
	String get noFigure => '–';

	late final Translations$student$timetable$en timetable = Translations$student$timetable$en._(_root);
	late final Translations$student$results$en results = Translations$student$results$en._(_root);
	late final Translations$student$fees$en fees = Translations$student$fees$en._(_root);
	late final Translations$student$idCard$en idCard = Translations$student$idCard$en._(_root);
	late final Translations$student$leave$en leave = Translations$student$leave$en._(_root);
	late final Translations$student$counselling$en counselling = Translations$student$counselling$en._(_root);

	/// en: 'Beyond class'
	String get beyondClass => 'Beyond class';

	late final Translations$student$crp$en crp = Translations$student$crp$en._(_root);
	late final Translations$student$peer$en peer = Translations$student$peer$en._(_root);

	/// en: 'Help & account'
	String get helpAccount => 'Help & account';

	/// en: 'Open attendance'
	String get openAttendance => 'Open attendance';

	late final Translations$student$attendance$en attendance = Translations$student$attendance$en._(_root);

	/// en: 'Studies'
	String get studies => 'Studies';

	late final Translations$student$homework$en homework = Translations$student$homework$en._(_root);
	late final Translations$student$question$en question = Translations$student$question$en._(_root);
	late final Translations$student$guided$en guided = Translations$student$guided$en._(_root);
	late final Translations$student$records$en records = Translations$student$records$en._(_root);
	late final Translations$student$overview$en overview = Translations$student$overview$en._(_root);
	late final Translations$student$appeals$en appeals = Translations$student$appeals$en._(_root);
	late final Translations$student$changes$en changes = Translations$student$changes$en._(_root);

	/// en: 'Around college'
	String get aroundCollege => 'Around college';

	late final Translations$student$profileEdit$en profileEdit = Translations$student$profileEdit$en._(_root);
	late final Translations$student$appealReminder$en appealReminder = Translations$student$appealReminder$en._(_root);
	late final Translations$student$discipline$en discipline = Translations$student$discipline$en._(_root);
	late final Translations$student$library$en library = Translations$student$library$en._(_root);
}

// Path: gallery
class Translations$gallery$en {
	Translations$gallery$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Gallery'
	String get row => 'Gallery';

	/// en: 'Gallery'
	String get title => 'Gallery';

	/// en: 'Search albums'
	String get searchHint => 'Search albums';

	/// en: 'All years'
	String get allYears => 'All years';

	/// en: 'Couldn't load the gallery'
	String get loadFailedTitle => 'Couldn\'t load the gallery';

	/// en: 'The gallery isn't available'
	String get offTitle => 'The gallery isn\'t available';

	/// en: 'The college has switched the gallery off for now.'
	String get offMessage => 'The college has switched the gallery off for now.';

	/// en: 'No albums yet'
	String get emptyTitle => 'No albums yet';

	/// en: 'Photos the college shares with your classes appear here.'
	String get emptyMessage => 'Photos the college shares with your classes appear here.';

	/// en: 'No albums match.'
	String get noMatches => 'No albums match.';

	/// en: 'Show more albums'
	String get showMore => 'Show more albums';

	/// en: '(zero) {No photos} (one) {1 photo} (other) {{n} photos}'
	String photos({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'No photos',
		one: '1 photo',
		other: '{n} photos',
	);

	/// en: 'Couldn't load this album'
	String get albumFailedTitle => 'Couldn\'t load this album';

	/// en: 'No photos yet'
	String get noPhotosTitle => 'No photos yet';

	/// en: 'Photos appear here once they are ready.'
	String get noPhotosMessage => 'Photos appear here once they are ready.';

	/// en: 'Photo {n}'
	String get photoN => 'Photo {n}';

	/// en: '{p} of {n}'
	String get counter => '{p} of {n}';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'The photo was downloaded but nothing on this phone could open it.'
	String get couldNotOpen => 'The photo was downloaded but nothing on this phone could open it.';

	/// en: 'Video: play it on the web portal'
	String get videoOnWeb => 'Video: play it on the web portal';
}

// Path: security
class Translations$security$en {
	Translations$security$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Security'
	String get title => 'Security';

	/// en: 'Couldn't load your security settings'
	String get loadFailed => 'Couldn\'t load your security settings';

	/// en: 'Password'
	String get passwordTitle => 'Password';

	/// en: 'Set'
	String get set => 'Set';

	/// en: 'Not set'
	String get notSet => 'Not set';

	/// en: 'On'
	String get on => 'On';

	/// en: 'Off'
	String get off => 'Off';

	/// en: 'Two-step'
	String get twoStepShort => 'Two-step';

	/// en: '(one) {Device} (other) {Devices}'
	String devicesShort({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Device',
		other: 'Devices',
	);

	/// en: 'Use a password you don't use anywhere else.'
	String get passwordBody => 'Use a password you don\'t use anywhere else.';

	/// en: 'You sign in with Google or Apple. Set a password to sign in with your email too.'
	String get noPasswordBody => 'You sign in with Google or Apple. Set a password to sign in with your email too.';

	/// en: 'Change password'
	String get changePassword => 'Change password';

	/// en: 'Set a password'
	String get setPassword => 'Set a password';

	/// en: 'Two-step verification'
	String get twoStepTitle => 'Two-step verification';

	/// en: 'Ask for a code from an authenticator app as well as your password when you sign in.'
	String get twoStepOffBody => 'Ask for a code from an authenticator app as well as your password when you sign in.';

	/// en: 'Signing in asks for a code from your authenticator app. Keep your recovery codes somewhere safe.'
	String get twoStepOnBody => 'Signing in asks for a code from your authenticator app. Keep your recovery codes somewhere safe.';

	/// en: 'Set up'
	String get setUp => 'Set up';

	/// en: 'Authenticator app'
	String get authenticatorApp => 'Authenticator app';

	/// en: 'On since {date}'
	String get onSince => 'On since {date}';

	/// en: 'Recovery codes'
	String get recoveryCodes => 'Recovery codes';

	/// en: '(one) {1 left} (other) {{n} left}'
	String codesLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 left',
		other: '{n} left',
	);

	/// en: 'Turn off'
	String get turnOff => 'Turn off';

	/// en: 'Turn off two-step verification?'
	String get turnOffTitle => 'Turn off two-step verification?';

	/// en: 'Signing in will ask only for your password. Your recovery codes stop working.'
	String get turnOffBody => 'Signing in will ask only for your password. Your recovery codes stop working.';

	/// en: 'Two-step verification is off.'
	String get totpDisabled => 'Two-step verification is off.';

	/// en: 'Signed-in devices'
	String get devicesTitle => 'Signed-in devices';

	/// en: 'Sign out of anything you don't recognise.'
	String get devicesBody => 'Sign out of anything you don\'t recognise.';

	/// en: 'Heuser app'
	String get heuserApp => 'Heuser app';

	/// en: '{client} on {platform}'
	String get clientOn => '{client} on {platform}';

	/// en: 'Unknown device'
	String get unknownDevice => 'Unknown device';

	/// en: 'Active {when}'
	String get lastActive => 'Active {when}';

	/// en: 'This device'
	String get thisDevice => 'This device';

	/// en: 'Sign out'
	String get signOutDevice => 'Sign out';

	/// en: 'Sign out this device?'
	String get endTitle => 'Sign out this device?';

	/// en: 'It will need your password to sign in again.'
	String get endBody => 'It will need your password to sign in again.';

	/// en: 'Sign out all others'
	String get signOutOthers => 'Sign out all others';

	/// en: 'Sign out of other devices?'
	String get endOthersTitle => 'Sign out of other devices?';

	/// en: '(one) {1 other device will need your password to sign in again.} (other) {{n} other devices will need your password to sign in again.}'
	String endOthersBody({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 other device will need your password to sign in again.',
		other: '{n} other devices will need your password to sign in again.',
	);

	/// en: 'Device signed out.'
	String get sessionEnded => 'Device signed out.';

	/// en: 'Signed out of your other devices.'
	String get othersEnded => 'Signed out of your other devices.';

	/// en: 'Confirm it's you'
	String get reauthTitle => 'Confirm it\'s you';

	/// en: 'For your safety, enter your password to continue.'
	String get reauthPasswordBody => 'For your safety, enter your password to continue.';

	/// en: 'Enter the 6-digit code from your authenticator app, or a recovery code.'
	String get reauthCodeBody => 'Enter the 6-digit code from your authenticator app, or a recovery code.';

	/// en: 'This needs your password, and your account doesn't have one yet. Set a password first.'
	String get reauthNoPassword => 'This needs your password, and your account doesn\'t have one yet. Set a password first.';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Enter your password.'
	String get passwordNeeded => 'Enter your password.';

	/// en: 'Code'
	String get codeLabel => 'Code';

	/// en: '6-digit code or recovery code'
	String get codeHint => '6-digit code or recovery code';

	/// en: 'Enter the code.'
	String get codeNeeded => 'Enter the code.';

	/// en: 'Continue'
	String get confirm => 'Continue';

	/// en: 'Use your password instead'
	String get usePasswordInstead => 'Use your password instead';

	/// en: 'Use a code instead'
	String get useCodeInstead => 'Use a code instead';

	/// en: 'Couldn't start the setup'
	String get setupFailed => 'Couldn\'t start the setup';

	/// en: 'That code didn't work. Try the newest one.'
	String get wrongCode => 'That code didn\'t work. Try the newest one.';

	/// en: 'You're confirmed, but that code has expired. Enter the one showing now.'
	String get codeExpired => 'You\'re confirmed, but that code has expired. Enter the one showing now.';

	/// en: '1. Add Heuser to your authenticator app'
	String get step1 => '1. Add Heuser to your authenticator app';

	/// en: 'In Google Authenticator, Microsoft Authenticator or similar, add an account and enter this key, or open it straight in the app.'
	String get step1Body => 'In Google Authenticator, Microsoft Authenticator or similar, add an account and enter this key, or open it straight in the app.';

	/// en: 'SETUP KEY'
	String get setupKey => 'SETUP KEY';

	/// en: 'Copy key'
	String get copyKey => 'Copy key';

	/// en: 'Open in authenticator app'
	String get openApp => 'Open in authenticator app';

	/// en: 'No authenticator app on this phone. Copy the key instead.'
	String get noAuthenticator => 'No authenticator app on this phone. Copy the key instead.';

	/// en: '2. Enter the code it shows'
	String get step2 => '2. Enter the code it shows';

	/// en: 'The 6 digits change every 30 seconds.'
	String get step2Body => 'The 6 digits change every 30 seconds.';

	/// en: 'Two-step verification is on'
	String get turnedOn => 'Two-step verification is on';

	/// en: 'If you lose your phone, each of these codes signs you in once. Save them somewhere only you can reach.'
	String get codesBody => 'If you lose your phone, each of these codes signs you in once. Save them somewhere only you can reach.';

	/// en: 'You can see your recovery codes from Security.'
	String get codesLater => 'You can see your recovery codes from Security.';

	/// en: 'I've saved them'
	String get savedThem => 'I\'ve saved them';

	/// en: 'Copy codes'
	String get copyCodes => 'Copy codes';

	/// en: 'Copied.'
	String get copied => 'Copied.';

	/// en: 'Each code signs you in once if you can't use your authenticator app.'
	String get codesExplain => 'Each code signs you in once if you can\'t use your authenticator app.';

	/// en: '{n} of {total} unused'
	String get codesLeftOf => '{n} of {total} unused';

	/// en: 'No recovery codes yet'
	String get noCodes => 'No recovery codes yet';

	/// en: 'Couldn't load your codes'
	String get codesFailed => 'Couldn\'t load your codes';

	/// en: 'Get new codes'
	String get newCodes => 'Get new codes';

	/// en: 'Get new recovery codes?'
	String get newCodesTitle => 'Get new recovery codes?';

	/// en: 'Your current codes stop working straight away.'
	String get newCodesBody => 'Your current codes stop working straight away.';

	/// en: 'New codes ready. Save them now.'
	String get newCodesToast => 'New codes ready. Save them now.';
}

// Path: helpdesk
class Translations$helpdesk$en {
	Translations$helpdesk$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Helpdesk'
	String get title => 'Helpdesk';

	/// en: 'Ask the college office anything: fees, results, your ID card, the app.'
	String get intro => 'Ask the college office anything: fees, results, your ID card, the app.';

	/// en: 'Ask for help'
	String get ask => 'Ask for help';

	/// en: 'Open'
	String get openTitle => 'Open';

	/// en: 'Nothing open. Ask whenever you need to.'
	String get noOpen => 'Nothing open. Ask whenever you need to.';

	/// en: 'Resolved'
	String get doneTitle => 'Resolved';

	/// en: '(No subject)'
	String get noSubject => '(No subject)';

	/// en: 'Ticket {id}'
	String get reference => 'Ticket {id}';

	/// en: 'Sent. Your ticket is {id}; replies come by email and notification.'
	String get sent => 'Sent. Your ticket is {id}; replies come by email and notification.';

	/// en: 'Couldn't load your tickets'
	String get loadFailed => 'Couldn\'t load your tickets';

	/// en: 'Couldn't load this ticket'
	String get threadFailed => 'Couldn\'t load this ticket';

	/// en: 'Helpdesk is unavailable right now'
	String get unavailable => 'Helpdesk is unavailable right now';

	/// en: 'Please try again later, or speak to the college office.'
	String get unavailableBody => 'Please try again later, or speak to the college office.';

	/// en: 'Opened {date}'
	String get opened => 'Opened {date}';

	/// en: 'Resolved {date}'
	String get resolved => 'Resolved {date}';

	/// en: 'You'
	String get you => 'You';

	/// en: 'College office'
	String get college => 'College office';

	/// en: 'Replies come to you by email and notification. To ask something else, raise a new ticket.'
	String get readOnly => 'Replies come to you by email and notification. To ask something else, raise a new ticket.';

	/// en: 'Ask for help'
	String get formTitle => 'Ask for help';

	/// en: 'The college office reads every ticket. Replies come by email and notification.'
	String get formNote => 'The college office reads every ticket. Replies come by email and notification.';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'For example, my fee challan is wrong'
	String get subjectHint => 'For example, my fee challan is wrong';

	/// en: 'Your question'
	String get description => 'Your question';

	/// en: 'What happened, and what you need'
	String get descriptionHint => 'What happened, and what you need';

	/// en: 'How to reach you'
	String get contactTitle => 'How to reach you';

	/// en: 'The office may call or email if they need more.'
	String get contactBody => 'The office may call or email if they need more.';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Sent with your admission number {id}'
	String get admissionNo => 'Sent with your admission number {id}';

	/// en: 'Fill this in.'
	String get required => 'Fill this in.';

	/// en: 'That's too long.'
	String get tooLong => 'That\'s too long.';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Helpdesk queue'
	String get queueTitle => 'Helpdesk queue';

	/// en: 'Couldn't load the Helpdesk queue'
	String get queueFailed => 'Couldn\'t load the Helpdesk queue';

	/// en: 'Search tickets'
	String get queueSearch => 'Search tickets';

	/// en: 'Open'
	String get queueOpen => 'Open';

	/// en: 'All'
	String get queueAll => 'All';

	/// en: 'No tickets'
	String get queueEmpty => 'No tickets';

	/// en: 'No tickets match'
	String get queueNoMatch => 'No tickets match';

	/// en: 'New tickets from students, parents and staff appear here.'
	String get queueEmptyBody => 'New tickets from students, parents and staff appear here.';

	/// en: '(one) {1 ticket} (other) {{n} tickets}'
	String queueCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 ticket',
		other: '{n} tickets',
	);

	/// en: 'Unknown requester'
	String get unknownRequester => 'Unknown requester';

	/// en: 'Requester'
	String get requester => 'Requester';

	/// en: 'Showing the newest 200 tickets. Reply, change the status or assign a ticket in the Helpdesk itself.'
	String get queueFooter => 'Showing the newest 200 tickets. Reply, change the status or assign a ticket in the Helpdesk itself.';

	/// en: 'Replies, status changes and assignment are made in the Helpdesk itself. The requester is told by email and notification when it is resolved or closed.'
	String get queueReadOnly => 'Replies, status changes and assignment are made in the Helpdesk itself. The requester is told by email and notification when it is resolved or closed.';
}

// Path: parent
class Translations$parent$en {
	Translations$parent$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$parent$ward$en ward = Translations$parent$ward$en._(_root);

	/// en: 'academics@heusercollege.com'
	String get academicsEmail => 'academics@heusercollege.com';

	late final Translations$parent$today$en today = Translations$parent$today$en._(_root);
	late final Translations$parent$attendance$en attendance = Translations$parent$attendance$en._(_root);
	late final Translations$parent$leave$en leave = Translations$parent$leave$en._(_root);

	/// en: 'Couldn't refresh. Showing what we had.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what we had.';

	late final Translations$parent$records$en records = Translations$parent$records$en._(_root);
	late final Translations$parent$college$en college = Translations$parent$college$en._(_root);
	late final Translations$parent$me$en me = Translations$parent$me$en._(_root);
}

// Path: teacher
class Translations$teacher$en {
	Translations$teacher$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	late final Translations$teacher$today$en today = Translations$teacher$today$en._(_root);
	late final Translations$teacher$register$en register = Translations$teacher$register$en._(_root);
	late final Translations$teacher$classes$en classes = Translations$teacher$classes$en._(_root);
	late final Translations$teacher$homework$en homework = Translations$teacher$homework$en._(_root);
	late final Translations$teacher$queries$en queries = Translations$teacher$queries$en._(_root);
	late final Translations$teacher$students$en students = Translations$teacher$students$en._(_root);
	late final Translations$teacher$me$en me = Translations$teacher$me$en._(_root);
	late final Translations$teacher$sync$en sync = Translations$teacher$sync$en._(_root);
	late final Translations$teacher$marks$en marks = Translations$teacher$marks$en._(_root);
	late final Translations$teacher$quiz$en quiz = Translations$teacher$quiz$en._(_root);
	late final Translations$teacher$discipline$en discipline = Translations$teacher$discipline$en._(_root);
	late final Translations$teacher$changes$en changes = Translations$teacher$changes$en._(_root);
	late final Translations$teacher$meetings$en meetings = Translations$teacher$meetings$en._(_root);
	late final Translations$teacher$peer$en peer = Translations$teacher$peer$en._(_root);
	late final Translations$teacher$exemptions$en exemptions = Translations$teacher$exemptions$en._(_root);
}

// Path: counselling
class Translations$counselling$en {
	Translations$counselling$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Counselling'
	String get title => 'Counselling';

	/// en: 'Counselling'
	String get meSection => 'Counselling';

	/// en: 'My sessions'
	String get mySessions => 'My sessions';

	/// en: 'Couldn't load your students'
	String get loadFailed => 'Couldn\'t load your students';

	/// en: 'No students are allocated to you this year.'
	String get empty => 'No students are allocated to you this year.';

	/// en: 'No students match.'
	String get noMatch => 'No students match.';

	/// en: 'Find a student'
	String get searchLabel => 'Find a student';

	/// en: 'Name or student ID'
	String get searchHint => 'Name or student ID';

	/// en: '(one) {student} (other) {students}'
	String tallyStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'student',
		other: 'students',
	);

	/// en: 'need you'
	String get tallyAttention => 'need you';

	/// en: '(one) {portal frozen} (other) {portals frozen}'
	String tallyFrozen({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'portal frozen',
		other: 'portals frozen',
	);

	/// en: 'My sessions'
	String get sessionsRow => 'My sessions';

	/// en: 'Portal freezes'
	String get freezesRow => 'Portal freezes';

	/// en: 'Recommendations'
	String get recommendationsRow => 'Recommendations';

	/// en: 'Notes shared with me'
	String get sharedRow => 'Notes shared with me';

	/// en: '{label} · {n}'
	String get chip => '{label} · {n}';

	Map<String, String> get filter => {
		'all': 'All',
		'attention': 'Need you',
		'flagged': 'Flagged',
		'frozen': 'Frozen',
	};

	/// en: '(one) {1 student} (other) {{n} students}'
	String shown({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '{n} students',
	);

	/// en: '(one) {1 attendance flag} (other) {{n} attendance flags}'
	String thresholds({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 attendance flag',
		other: '{n} attendance flags',
	);

	/// en: '{wants} recommended'
	String get recommendedMark => '{wants} recommended';

	/// en: 'Frozen'
	String get frozenPill => 'Frozen';

	/// en: 'Flagged'
	String get flaggedPill => 'Flagged';

	/// en: 'Attendance {percent}%'
	String get attendance => 'Attendance {percent}%';

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String attendanceCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{attended} of 1 class',
		other: '{attended} of {n} classes',
	);

	/// en: 'Attendance flags'
	String get thresholdLabel => 'Attendance flags';

	/// en: 'Overall'
	String get overall => 'Overall';

	/// en: '{course}: {percent}% (below {level}%)'
	String get thresholdLine => '{course}: {percent}% (below {level}%)';

	/// en: 'Counselling flag'
	String get flagTitle => 'Counselling flag';

	/// en: 'Portal frozen'
	String get freezeTitle => 'Portal frozen';

	/// en: 'Since {date}'
	String get since => 'Since {date}';

	/// en: 'Review on {date}'
	String get reviewOn => 'Review on {date}';

	/// en: 'Clear the flag'
	String get clearFlag => 'Clear the flag';

	/// en: 'Lift the freeze'
	String get lift => 'Lift the freeze';

	/// en: '{wants} recommended'
	String get recommendationOpen => '{wants} recommended';

	/// en: 'With the Head of Academics. You are told when they decide.'
	String get recommendationWaiting => 'With the Head of Academics. You are told when they decide.';

	/// en: 'Couldn't load the sessions'
	String get historyFailed => 'Couldn\'t load the sessions';

	/// en: 'Counselling history'
	String get history => 'Counselling history';

	/// en: 'No counselling sessions yet.'
	String get noHistory => 'No counselling sessions yet.';

	/// en: 'Log a session'
	String get logSession => 'Log a session';

	/// en: 'Propose a session'
	String get proposeSession => 'Propose a session';

	/// en: 'Flag, freeze or recommend'
	String get moreActions => 'Flag, freeze or recommend';

	/// en: 'Flag for attendance'
	String get raiseFlag => 'Flag for attendance';

	/// en: 'Freeze the portal'
	String get freezePortal => 'Freeze the portal';

	/// en: 'Recommend to the Head of Academics'
	String get recommend => 'Recommend to the Head of Academics';

	/// en: 'Flag for attendance'
	String get raiseFlagTitle => 'Flag for attendance';

	/// en: 'Why you are flagging them'
	String get flagNote => 'Why you are flagging them';

	/// en: 'The Head of Academics is told and reads this.'
	String get flagHint => 'The Head of Academics is told and reads this.';

	/// en: 'Say why you are flagging them.'
	String get flagRequired => 'Say why you are flagging them.';

	/// en: 'Clear the flag'
	String get clearFlagTitle => 'Clear the flag';

	/// en: 'Why the flag is cleared'
	String get clearNote => 'Why the flag is cleared';

	/// en: 'Say why the flag is cleared.'
	String get clearRequired => 'Say why the flag is cleared.';

	/// en: 'Lift {name}'s freeze?'
	String get liftTitle => 'Lift {name}\'s freeze?';

	/// en: 'Note'
	String get liftNote => 'Note';

	/// en: 'Optional. Kept with the freeze; the student does not see it.'
	String get liftHint => 'Optional. Kept with the freeze; the student does not see it.';

	Map<String, String> get done => {
		'flagged': 'Flagged. The Head of Academics is told.',
		'cleared': 'Flag cleared',
		'frozen': 'Portal frozen. The Head of Academics is told.',
		'lifted': 'Freeze lifted. Their portal is open again.',
		'recommended': 'Sent to the Head of Academics',
	};
	Map<String, String> get kind => {
		'wellness': 'Wellness',
		'academic': 'Academic',
		'career': 'Career',
		'change': 'Subject change hearing',
	};
	Map<String, String> get status => {
		'proposed': 'Proposed',
		'held': 'Held',
		'missed': 'Missed',
		'cancelled': 'Cancelled',
	};

	/// en: '{kind} session'
	String get kindSession => '{kind} session';

	/// en: 'Private note not shared with you'
	String get privateHiddenShort => 'Private note not shared with you';

	/// en: 'Session'
	String get sessionTitle => 'Session';

	/// en: 'Couldn't load the session'
	String get sessionFailed => 'Couldn\'t load the session';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Mark held'
	String get markHeld => 'Mark held';

	/// en: 'Mark missed'
	String get markMissed => 'Mark missed';

	/// en: 'Cancel the session'
	String get cancelSession => 'Cancel the session';

	/// en: 'Mark this session missed?'
	String get missedTitle => 'Mark this session missed?';

	/// en: '{name} did not come. You can propose another time.'
	String get missedMessage => '{name} did not come. You can propose another time.';

	/// en: 'Cancel the session'
	String get cancelTitle => 'Cancel the session';

	/// en: 'Reason'
	String get cancelReason => 'Reason';

	/// en: 'Optional. The student is told the session is off.'
	String get cancelHint => 'Optional. The student is told the session is off.';

	/// en: 'History'
	String get historyLog => 'History';

	Map<String, String> get logAction => {
		'proposed': 'Proposed',
		'recorded': 'Recorded',
		'moved': 'Moved',
		'held': 'Held',
		'missed': 'Missed',
		'cancelled': 'Cancelled',
		'edited': 'Edited',
		'excused': 'Classes excused',
		'repeated': 'Repeated',
		'shared': 'Shared',
		'unshared': 'Sharing stopped',
		'commitment': 'Commitment added',
	};

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Held on'
	String get heldOn => 'Held on';

	/// en: 'When'
	String get when => 'When';

	/// en: 'Place'
	String get place => 'Place';

	/// en: 'Counsellor'
	String get counsellor => 'Counsellor';

	/// en: 'Follow up on'
	String get followUp => 'Follow up on';

	/// en: 'Classes excused'
	String get excused => 'Classes excused';

	/// en: 'You can change the notes until {date}.'
	String get editableUntil => 'You can change the notes until {date}.';

	/// en: '(one) {1 minute} (other) {{n} minutes}'
	String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 minute',
		other: '{n} minutes',
	);

	/// en: 'Student note'
	String get studentNote => 'Student note';

	/// en: 'The student reads this once the session is held.'
	String get studentNoteWho => 'The student reads this once the session is held.';

	/// en: 'The student will read this once the session is held.'
	String get studentNoteLater => 'The student will read this once the session is held.';

	/// en: 'No student note.'
	String get noStudentNote => 'No student note.';

	/// en: 'Private note'
	String get privateNote => 'Private note';

	/// en: 'Your private note'
	String get privateNoteField => 'Your private note';

	/// en: 'Only you, the student's counsellor, the Dean and anyone you share it with. Never shown to the student or their parents.'
	String get privateNoteWho => 'Only you, the student\'s counsellor, the Dean and anyone you share it with. Never shown to the student or their parents.';

	/// en: 'No private note.'
	String get noPrivateNote => 'No private note.';

	/// en: 'There is a private note; it has not been shared with you.'
	String get privateHidden => 'There is a private note; it has not been shared with you.';

	/// en: 'A Wellness session records only that it happened, so it keeps no notes.'
	String get wellnessNoNotes => 'A Wellness session records only that it happened, so it keeps no notes.';

	/// en: 'Commitments'
	String get commitments => 'Commitments';

	/// en: 'No commitments yet.'
	String get noCommitments => 'No commitments yet.';

	Map<String, String> get commitmentStatus => {
		'awaiting': 'Waiting for the student',
		'accepted': 'Accepted',
		'rejected': 'Rejected',
		'not_answered': 'Not answered',
		'kept': 'Kept',
		'broken': 'Broken',
		'dropped': 'Dropped',
	};

	/// en: 'Due {date}'
	String get dueBy => 'Due {date}';

	/// en: 'If not: {consequence}'
	String get ifNot => 'If not: {consequence}';

	/// en: 'Rejected: {reason}'
	String get rejectedBecause => 'Rejected: {reason}';

	/// en: 'Close'
	String get closeCommitment => 'Close';

	/// en: 'Kept'
	String get kept => 'Kept';

	/// en: 'Broken'
	String get broken => 'Broken';

	/// en: 'Drop it'
	String get dropped => 'Drop it';

	/// en: 'Close the commitment'
	String get closeTitle => 'Close the commitment';

	/// en: 'Note'
	String get closeNote => 'Note';

	/// en: 'Optional'
	String get optional => 'Optional';

	/// en: 'Add a commitment'
	String get addCommitment => 'Add a commitment';

	/// en: 'Add a commitment'
	String get commitTitle => 'Add a commitment';

	/// en: 'The student is told and has three days to accept or reject it.'
	String get commitLead => 'The student is told and has three days to accept or reject it.';

	/// en: 'What the student will do'
	String get commitWhat => 'What the student will do';

	/// en: 'Hand in both missing Chemistry practicals'
	String get commitWhatHint => 'Hand in both missing Chemistry practicals';

	/// en: 'Say what the student will do.'
	String get commitWhatRequired => 'Say what the student will do.';

	/// en: 'By'
	String get commitDue => 'By';

	/// en: 'Choose a day from today on.'
	String get commitDueRequired => 'Choose a day from today on.';

	/// en: 'If they don't'
	String get commitConsequence => 'If they don\'t';

	/// en: 'A meeting with the Head of Academics and parents'
	String get commitConsequenceHint => 'A meeting with the Head of Academics and parents';

	/// en: 'Say what happens if they don't.'
	String get commitConsequenceRequired => 'Say what happens if they don\'t.';

	/// en: 'Commitment added. The student is told.'
	String get committed => 'Commitment added. The student is told.';

	/// en: 'Private note shared with'
	String get sharedWith => 'Private note shared with';

	/// en: 'Each reader is told. Sharing can be stopped at any time.'
	String get shareExplainer => 'Each reader is told. Sharing can be stopped at any time.';

	/// en: 'Not shared.'
	String get notShared => 'Not shared.';

	/// en: 'Share the private note'
	String get share => 'Share the private note';

	/// en: 'Stop sharing'
	String get unshare => 'Stop sharing';

	/// en: 'Stop sharing with {target}?'
	String get unshareTitle => 'Stop sharing with {target}?';

	/// en: 'They no longer read this private note. The record keeps that it was shared.'
	String get unshareMessage => 'They no longer read this private note. The record keeps that it was shared.';

	/// en: 'Share the private note'
	String get shareTitle => 'Share the private note';

	/// en: 'Pick departments (everyone HR placed in them at the campus) or named staff.'
	String get shareLead => 'Pick departments (everyone HR placed in them at the campus) or named staff.';

	/// en: 'Pick a department or a member of staff.'
	String get shareRequired => 'Pick a department or a member of staff.';

	/// en: 'Loading who you can share with…'
	String get loadingOptions => 'Loading who you can share with…';

	/// en: 'Departments'
	String get departments => 'Departments';

	/// en: 'People'
	String get people => 'People';

	/// en: 'Find a member of staff'
	String get searchStaff => 'Find a member of staff';

	/// en: 'Shared. They are told.'
	String get sharedToast => 'Shared. They are told.';

	/// en: 'Log a session'
	String get logTitle => 'Log a session';

	/// en: 'Propose a session'
	String get proposeTitle => 'Propose a session';

	/// en: 'Mark held'
	String get holdTitle => 'Mark held';

	/// en: 'Log the session'
	String get logSubmit => 'Log the session';

	/// en: 'Propose'
	String get proposeSubmit => 'Propose';

	/// en: 'Session logged'
	String get logged => 'Session logged';

	/// en: 'Session proposed. The student is told.'
	String get proposed => 'Session proposed. The student is told.';

	/// en: 'Session marked held'
	String get held => 'Session marked held';

	/// en: 'Topic'
	String get topic => 'Topic';

	/// en: 'Monthly check-in'
	String get topicHint => 'Monthly check-in';

	/// en: 'Day'
	String get day => 'Day';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'Pick a day and a time still to come.'
	String get timeRequired => 'Pick a day and a time still to come.';

	/// en: 'Length in minutes'
	String get duration => 'Length in minutes';

	/// en: 'A session is 5 minutes to 4 hours long.'
	String get durationInvalid => 'A session is 5 minutes to 4 hours long.';

	/// en: 'Counselling room 2'
	String get placeHint => 'Counselling room 2';

	/// en: 'Up to 30 days back.'
	String get heldOnHelp => 'Up to 30 days back.';

	/// en: 'Pick a day from the last 30 days, not one still to come.'
	String get heldOnInvalid => 'Pick a day from the last 30 days, not one still to come.';

	/// en: 'Pick a day and a time to check them against the student's classes.'
	String get checkHint => 'Pick a day and a time to check them against the student\'s classes.';

	/// en: 'Checking the student's classes…'
	String get checking => 'Checking the student\'s classes…';

	/// en: 'No classes at that time.'
	String get noClash => 'No classes at that time.';

	/// en: '(one) {This is during a class} (other) {This is during {n} classes}'
	String clashTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'This is during a class',
		other: 'This is during {n} classes',
	);

	/// en: '{subject}, {from}–{to}'
	String get clashLine => '{subject}, {from}–{to}';

	/// en: 'an assessment'
	String get assessment => 'an assessment';

	/// en: 'Tick this to go ahead, or pick another time.'
	String get clashConfirm => 'Tick this to go ahead, or pick another time.';

	/// en: 'That is a Sunday.'
	String get sunday => 'That is a Sunday.';

	/// en: 'Go ahead: the class is excused (with a counsellor)'
	String get clashGoAhead => 'Go ahead: the class is excused (with a counsellor)';

	/// en: 'Flagged: {note}'
	String get flaggedNow => 'Flagged: {note}';

	/// en: 'Freeze the portal'
	String get freezeFormTitle => 'Freeze the portal';

	/// en: 'What {name} will see'
	String get freezeWhatTitle => 'What {name} will see';

	/// en: 'They can still sign in, but their student portal shows only "Please see your counsellor. Your portal opens again once they lift the freeze." Nothing else opens until you lift it.'
	String get freezeStudentSees => 'They can still sign in, but their student portal shows only "Please see your counsellor. Your portal opens again once they lift the freeze." Nothing else opens until you lift it.';

	/// en: 'Classes, the gate and the parent portal are not affected. It is not a suspension. The Head of Academics is told.'
	String get freezeNotAffected => 'Classes, the gate and the parent portal are not affected. It is not a suspension. The Head of Academics is told.';

	/// en: 'Reason'
	String get freezeReason => 'Reason';

	/// en: 'Read by counselling, the Head of Academics and the Dean. Never shown to the student.'
	String get freezeReasonWho => 'Read by counselling, the Head of Academics and the Dean. Never shown to the student.';

	/// en: 'Write the reason for the freeze.'
	String get freezeReasonRequired => 'Write the reason for the freeze.';

	/// en: 'Review on'
	String get reviewDate => 'Review on';

	/// en: 'Optional. You are reminded on the day; it never lifts the freeze by itself.'
	String get reviewHelp => 'Optional. You are reminded on the day; it never lifts the freeze by itself.';

	/// en: 'Pick a day still to come.'
	String get reviewInvalid => 'Pick a day still to come.';

	/// en: 'Freeze {name}'s portal?'
	String get freezeConfirmTitle => 'Freeze {name}\'s portal?';

	/// en: 'Their student portal closes now and shows only "Please see your counsellor" until you lift it.'
	String get freezeConfirmMessage => 'Their student portal closes now and shows only "Please see your counsellor" until you lift it.';

	/// en: 'Recommend to the Head of Academics'
	String get recommendTitle => 'Recommend to the Head of Academics';

	/// en: 'Send the recommendation'
	String get recommendSubmit => 'Send the recommendation';

	/// en: 'You recommend; the Head of Academics decides for {name} and you are told.'
	String get recommendLead => 'You recommend; the Head of Academics decides for {name} and you are told.';

	/// en: 'Recommend'
	String get recommendWants => 'Recommend';

	/// en: 'Why'
	String get recommendReason => 'Why';

	/// en: 'Write the reason for the recommendation.'
	String get recommendReasonRequired => 'Write the reason for the recommendation.';

	Map<String, String> get wants => {
		'probation': 'Probation',
		'suspension': 'Suspension',
	};

	/// en: 'Coming up'
	String get upcoming => 'Coming up';

	/// en: 'Nothing proposed.'
	String get noUpcoming => 'Nothing proposed.';

	/// en: 'Held, missed and cancelled'
	String get past => 'Held, missed and cancelled';

	/// en: 'No sessions yet.'
	String get noPast => 'No sessions yet.';

	/// en: 'Portal freezes'
	String get freezesTitle => 'Portal freezes';

	/// en: 'Couldn't load the freezes'
	String get freezesFailed => 'Couldn\'t load the freezes';

	/// en: 'Freezes at your campus. Open one to lift it from the student's page.'
	String get freezesScope => 'Freezes at your campus. Open one to lift it from the student\'s page.';

	/// en: 'In force'
	String get inForce => 'In force';

	/// en: 'No portal is frozen.'
	String get noneInForce => 'No portal is frozen.';

	/// en: 'Lifted'
	String get lifted => 'Lifted';

	/// en: 'None lifted yet.'
	String get noneLifted => 'None lifted yet.';

	/// en: 'Lifted {date}'
	String get liftedOn => 'Lifted {date}';

	/// en: 'Recommendations'
	String get recommendationsTitle => 'Recommendations';

	/// en: 'Couldn't load the recommendations'
	String get recommendationsFailed => 'Couldn\'t load the recommendations';

	/// en: 'With the Head of Academics'
	String get openRecommendations => 'With the Head of Academics';

	/// en: 'Nothing waiting.'
	String get noOpenRecommendations => 'Nothing waiting.';

	/// en: 'Decided'
	String get decided => 'Decided';

	/// en: 'Nothing decided yet.'
	String get noDecided => 'Nothing decided yet.';

	Map<String, String> get outcome => {
		'open': 'Open',
		'acted': 'Acted on',
		'declined': 'Declined',
	};

	/// en: '{name}, {date}'
	String get byOn => '{name}, {date}';

	/// en: 'Declined: {reason}'
	String get declinedBecause => 'Declined: {reason}';

	/// en: 'Decline'
	String get decline => 'Decline';

	/// en: 'Decline the recommendation for {name}'
	String get declineTitle => 'Decline the recommendation for {name}';

	/// en: 'Why'
	String get declineReason => 'Why';

	/// en: 'The counsellor reads this.'
	String get declineHint => 'The counsellor reads this.';

	/// en: 'Tell the counsellor why.'
	String get declineRequired => 'Tell the counsellor why.';

	/// en: 'Declined. The counsellor is told.'
	String get declined => 'Declined. The counsellor is told.';

	/// en: 'Notes shared with me'
	String get sharedTitle => 'Notes shared with me';

	/// en: 'Couldn't load the shared notes'
	String get sharedFailed => 'Couldn\'t load the shared notes';

	/// en: 'Private notes other counsellors shared with you or your department. Keep them to yourself.'
	String get sharedScope => 'Private notes other counsellors shared with you or your department. Keep them to yourself.';

	/// en: 'Nothing has been shared with you.'
	String get noShared => 'Nothing has been shared with you.';

	/// en: 'Student ID {id}'
	String get stdIdLine => 'Student ID {id}';

	/// en: 'attendance'
	String get attendanceShort => 'attendance';

	/// en: 'classes attended'
	String get classesAttended => 'classes attended';

	/// en: '(one) {attendance flag} (other) {attendance flags}'
	String openFlags({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'attendance flag',
		other: 'attendance flags',
	);
}

// Path: staff
class Translations$staff$en {
	Translations$staff$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$staff$me$en me = Translations$staff$me$en._(_root);
	late final Translations$staff$leave$en leave = Translations$staff$leave$en._(_root);
	late final Translations$staff$payslips$en payslips = Translations$staff$payslips$en._(_root);
	late final Translations$staff$attendance$en attendance = Translations$staff$attendance$en._(_root);
	late final Translations$staff$card$en card = Translations$staff$card$en._(_root);
	late final Translations$staff$hr$en hr = Translations$staff$hr$en._(_root);
	late final Translations$staff$complaints$en complaints = Translations$staff$complaints$en._(_root);
}

// Path: staffPortal
class Translations$staffPortal$en {
	Translations$staffPortal$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$staffPortal$today$en today = Translations$staffPortal$today$en._(_root);
	late final Translations$staffPortal$bucket$en bucket = Translations$staffPortal$bucket$en._(_root);
	late final Translations$staffPortal$waiting$en waiting = Translations$staffPortal$waiting$en._(_root);
	late final Translations$staffPortal$board$en board = Translations$staffPortal$board$en._(_root);
	late final Translations$staffPortal$approvals$en approvals = Translations$staffPortal$approvals$en._(_root);
	late final Translations$staffPortal$decide$en decide = Translations$staffPortal$decide$en._(_root);
	late final Translations$staffPortal$find$en find = Translations$staffPortal$find$en._(_root);
	late final Translations$staffPortal$student$en student = Translations$staffPortal$student$en._(_root);
	late final Translations$staffPortal$me$en me = Translations$staffPortal$me$en._(_root);
}

// Path: announcements
class Translations$announcements$en {
	Translations$announcements$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Announcements'
	String get title => 'Announcements';

	/// en: 'Write an announcement'
	String get write => 'Write an announcement';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Sent'
	String get filterSent => 'Sent';

	/// en: 'Drafts'
	String get filterDrafts => 'Drafts';

	/// en: 'Scheduled'
	String get filterScheduled => 'Scheduled';

	/// en: 'Draft'
	String get statusDraft => 'Draft';

	/// en: 'Scheduled'
	String get statusScheduled => 'Scheduled';

	/// en: 'Sent'
	String get statusSent => 'Sent';

	/// en: 'Expired'
	String get statusExpired => 'Expired';

	/// en: 'Archived'
	String get statusArchived => 'Archived';

	/// en: 'Normal'
	String get priorityNormal => 'Normal';

	/// en: 'High'
	String get priorityHigh => 'High';

	/// en: 'Urgent'
	String get priorityUrgent => 'Urgent';

	/// en: 'No one chosen yet'
	String get noAudience => 'No one chosen yet';

	/// en: 'To {who}'
	String get to => 'To {who}';

	/// en: 'Couldn't load announcements'
	String get loadFailed => 'Couldn\'t load announcements';

	/// en: 'No announcements here'
	String get empty => 'No announcements here';

	/// en: 'No drafts'
	String get noDrafts => 'No drafts';

	/// en: 'Announcements sent to you show up here.'
	String get emptyReader => 'Announcements sent to you show up here.';

	/// en: 'Write one with the pencil above, or start it on the web.'
	String get emptyWriter => 'Write one with the pencil above, or start it on the web.';

	/// en: '(one) {Show 1 more} (other) {Show {n} more}'
	String more({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Show 1 more',
		other: 'Show {n} more',
	);

	/// en: 'Announcement'
	String get readTitle => 'Announcement';

	/// en: 'Couldn't load this announcement'
	String get readFailed => 'Couldn\'t load this announcement';

	/// en: 'By {name}'
	String get by => 'By {name}';

	/// en: 'No message, just the title.'
	String get noMessage => 'No message, just the title.';

	/// en: '(one) {1 attachment} (other) {{n} attachments}'
	String attachments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 attachment',
		other: '{n} attachments',
	);

	/// en: 'Attachment'
	String get attachment => 'Attachment';

	/// en: 'New announcement'
	String get newTitle => 'New announcement';

	/// en: 'Finish draft'
	String get editTitle => 'Finish draft';

	/// en: 'Title'
	String get titleField => 'Title';

	/// en: 'Give it a title.'
	String get needTitle => 'Give it a title.';

	/// en: 'Keep the title under 255 characters.'
	String get titleTooLong => 'Keep the title under 255 characters.';

	/// en: 'Message'
	String get bodyField => 'Message';

	/// en: 'What do people need to know? Leave a blank line between paragraphs.'
	String get bodyHint => 'What do people need to know? Leave a blank line between paragraphs.';

	/// en: 'Write the message.'
	String get needBody => 'Write the message.';

	/// en: 'How important is it?'
	String get importance => 'How important is it?';

	/// en: 'Arrives in the app and as a phone notification.'
	String get normalHint => 'Arrives in the app and as a phone notification.';

	/// en: 'Marked high priority in the app and the notification.'
	String get highHint => 'Marked high priority in the app and the notification.';

	/// en: 'Goes out as an emergency notice. Keep this for real emergencies.'
	String get urgentHint => 'Goes out as an emergency notice. Keep this for real emergencies.';

	/// en: 'Who it reaches'
	String get whoTitle => 'Who it reaches';

	/// en: 'No one chosen yet.'
	String get nobodyYet => 'No one chosen yet.';

	/// en: 'Choose who it goes to.'
	String get needAudience => 'Choose who it goes to.';

	/// en: 'Everyone who is {role}'
	String get everyRole => 'Everyone who is {role}';

	/// en: 'Counting who that is…'
	String get counting => 'Counting who that is…';

	/// en: '(one) {Reaches 1 person} (other) {Reaches {n} people}'
	String reaches({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Reaches 1 person',
		other: 'Reaches {n} people',
	);

	/// en: 'Choose who it goes to'
	String get pick => 'Choose who it goes to';

	/// en: 'Change who'
	String get changeWho => 'Change who';

	/// en: 'Also send by email'
	String get alsoEmail => 'Also send by email';

	/// en: 'On top of the app and the phone notification.'
	String get alsoEmailHint => 'On top of the app and the phone notification.';

	/// en: 'Save draft'
	String get saveDraft => 'Save draft';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Draft saved. You can finish it here or on the web.'
	String get savedToast => 'Draft saved. You can finish it here or on the web.';

	/// en: 'Announcement sent.'
	String get sentToast => 'Announcement sent.';

	/// en: 'This reaches no one. Choose who it goes to first.'
	String get reachesNobody => 'This reaches no one. Choose who it goes to first.';

	/// en: 'Still counting who this reaches. Try again in a moment.'
	String get waitForCount => 'Still counting who this reaches. Try again in a moment.';

	/// en: 'Who it goes to'
	String get pickTitle => 'Who it goes to';

	/// en: 'People'
	String get tabPeople => 'People';

	/// en: 'Roles'
	String get tabRoles => 'Roles';

	/// en: 'Search by name or email'
	String get searchPeople => 'Search by name or email';

	/// en: 'Type at least two letters of a name.'
	String get searchHint => 'Type at least two letters of a name.';

	/// en: 'No one by that name.'
	String get nobodyFound => 'No one by that name.';

	/// en: 'Everyone who holds the role gets it, within the campuses you can send to.'
	String get rolesHint => 'Everyone who holds the role gets it, within the campuses you can send to.';

	/// en: '(one) {Done · 1 chosen} (other) {Done · {n} chosen}'
	String pickDone({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Done · 1 chosen',
		other: 'Done · {n} chosen',
	);

	/// en: 'Send this announcement?'
	String get confirmTitle => 'Send this announcement?';

	/// en: '(one) {It goes to 1 person now:} (other) {It goes to {n} people now, including:}'
	String confirmReach({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'It goes to 1 person now:',
		other: 'It goes to {n} people now, including:',
	);

	/// en: '(one) {and 1 more} (other) {and {n} more}'
	String andMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'and 1 more',
		other: 'and {n} more',
	);

	/// en: 'They get it in the app and as a phone notification.'
	String get confirmHow => 'They get it in the app and as a phone notification.';

	/// en: 'They get it in the app, as a phone notification and by email.'
	String get confirmHowEmail => 'They get it in the app, as a phone notification and by email.';

	/// en: 'It goes out as an emergency notice.'
	String get confirmUrgent => 'It goes out as an emergency notice.';

	/// en: 'Once sent it can't be taken back or edited.'
	String get confirmFinal => 'Once sent it can\'t be taken back or edited.';

	/// en: '(one) {Send to 1 person} (other) {Send to {n} people}'
	String confirmSend({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Send to 1 person',
		other: 'Send to {n} people',
	);

	/// en: 'Throw away your changes?'
	String get discardTitle => 'Throw away your changes?';

	/// en: 'What you've written since you opened it isn't saved. Save a draft to keep it.'
	String get discardBody => 'What you\'ve written since you opened it isn\'t saved. Save a draft to keep it.';

	/// en: 'Throw away'
	String get discard => 'Throw away';

	/// en: 'Keep writing'
	String get keepEditing => 'Keep writing';

	/// en: 'Someone on the draft'
	String get personOnDraft => 'Someone on the draft';
}

// Path: admissionsOffice
class Translations$admissionsOffice$en {
	Translations$admissionsOffice$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Admissions office'
	String get title => 'Admissions office';

	/// en: 'Couldn't load the admissions office'
	String get loadFailed => 'Couldn\'t load the admissions office';

	/// en: 'Applications'
	String get allApplications => 'Applications';

	/// en: 'Waiting for your decision'
	String get waitingTitle => 'Waiting for your decision';

	/// en: 'Rejection proposed'
	String get rejectionProposed => 'Rejection proposed';

	/// en: 'Decide'
	String get decide => 'Decide';

	/// en: 'Offer v{n}'
	String get offerVersion => 'Offer v{n}';

	/// en: 'Approve or return it on the web, where the figures are.'
	String get offerOnWeb => 'Approve or return it on the web, where the figures are.';

	/// en: 'On hold'
	String get offerHeld => 'On hold';

	/// en: 'To approve'
	String get offerWaiting => 'To approve';

	/// en: '(one) {Today · 1 session} (other) {Today · {n} sessions}'
	String todayTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Today · 1 session',
		other: 'Today · {n} sessions',
	);

	/// en: 'No interviews or trials today.'
	String get noSessions => 'No interviews or trials today.';

	/// en: 'Interview'
	String get interview => 'Interview';

	/// en: '{sport} trial'
	String get trial => '{sport} trial';

	/// en: 'With {name}'
	String get withWho => 'With {name}';

	/// en: 'No interviewer yet'
	String get noInterviewer => 'No interviewer yet';

	/// en: 'Reviewing documents, booking, offers, payments and enrolment are on the web.'
	String get webNote => 'Reviewing documents, booking, offers, payments and enrolment are on the web.';

	/// en: 'Booked'
	String get bucketUpcoming => 'Booked';

	/// en: 'No interviewer'
	String get bucketUnassigned => 'No interviewer';

	/// en: 'To write up'
	String get bucketEval => 'To write up';

	/// en: 'Done'
	String get bucketDone => 'Done';

	/// en: 'No-show'
	String get bucketNoShow => 'No-show';

	/// en: 'Cancelled'
	String get bucketCancelled => 'Cancelled';

	/// en: 'Booked'
	String get stateUpcoming => 'Booked';

	/// en: 'Running late'
	String get stateDelayed => 'Running late';

	/// en: 'Attended'
	String get stateHeld => 'Attended';

	/// en: 'No-show'
	String get stateNoShow => 'No-show';

	/// en: 'Cancelled'
	String get stateCancelled => 'Cancelled';

	/// en: 'Completed'
	String get stateCompleted => 'Completed';

	/// en: 'Recommended'
	String get outcomeRecommend => 'Recommended';

	/// en: 'Recommended with conditions'
	String get outcomeConditional => 'Recommended with conditions';

	/// en: 'Waiting list'
	String get outcomeWaitlist => 'Waiting list';

	/// en: 'Not recommended'
	String get outcomeNotRecommend => 'Not recommended';

	/// en: 'Approved'
	String get docApproved => 'Approved';

	/// en: 'To review'
	String get docPending => 'To review';

	/// en: 'Sent back'
	String get docRejected => 'Sent back';

	/// en: 'Later'
	String get docLater => 'Later';

	/// en: 'Not uploaded'
	String get docMissing => 'Not uploaded';

	/// en: 'Applications'
	String get applicationsTitle => 'Applications';

	/// en: 'Name, reference or email'
	String get searchHint => 'Name, reference or email';

	/// en: 'Every status'
	String get everyStatus => 'Every status';

	/// en: 'Couldn't load applications'
	String get listFailed => 'Couldn\'t load applications';

	/// en: 'No applications found'
	String get noneFound => 'No applications found';

	/// en: 'Try another name or status.'
	String get noneFoundBody => 'Try another name or status.';

	/// en: '(one) {1 application} (other) {{n} applications}'
	String count({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 application',
		other: '{n} applications',
	);

	/// en: 'Sent {date}'
	String get submitted => 'Sent {date}';

	/// en: 'Received'
	String get statusReceived => 'Received';

	/// en: 'Under review'
	String get statusUnderReview => 'Under review';

	/// en: 'Interview scheduled'
	String get statusInterviewScheduled => 'Interview scheduled';

	/// en: 'Interviewed'
	String get statusInterviewed => 'Interviewed';

	/// en: 'Sports trial'
	String get statusSportsTrial => 'Sports trial';

	/// en: 'Ready to offer'
	String get statusOfferInProgress => 'Ready to offer';

	/// en: 'Offered'
	String get statusOffered => 'Offered';

	/// en: 'Financial verification'
	String get statusFinancial => 'Financial verification';

	/// en: 'Ready to enrol'
	String get statusReadyToEnrol => 'Ready to enrol';

	/// en: 'Enrolled'
	String get statusEnrolled => 'Enrolled';

	/// en: 'Not offered'
	String get statusNotOffered => 'Not offered';

	/// en: 'Closed'
	String get statusClosed => 'Closed';

	/// en: 'Withdrawn'
	String get statusWithdrawn => 'Withdrawn';

	/// en: 'Couldn't load this application'
	String get applicationFailed => 'Couldn\'t load this application';

	/// en: 'Officer: {name}'
	String get officer => 'Officer: {name}';

	/// en: 'No officer yet'
	String get noOfficer => 'No officer yet';

	/// en: 'Done.'
	String get doneToast => 'Done.';

	/// en: 'Rejection proposed'
	String get rejectionTitle => 'Rejection proposed';

	/// en: 'The Admission Manager's reason: {reason}'
	String get rejectionReason => 'The Admission Manager\'s reason: {reason}';

	/// en: 'The Admission Manager proposed not offering a place.'
	String get rejectionNoReason => 'The Admission Manager proposed not offering a place.';

	/// en: 'The Head of Admissions or the Head of Academics decides this.'
	String get rejectionNotYours => 'The Head of Admissions or the Head of Academics decides this.';

	/// en: 'Confirm the rejection'
	String get confirmRejection => 'Confirm the rejection';

	/// en: 'Overturn it'
	String get overturnRejection => 'Overturn it';

	/// en: 'Not offer {name} a place?'
	String get confirmTitle => 'Not offer {name} a place?';

	/// en: 'The application becomes Not offered and any interview or trial booking is freed. The family is not told yet: the Admission Manager is asked to send them the Not offered message. This can't be undone on the phone.'
	String get confirmBody => 'The application becomes Not offered and any interview or trial booking is freed. The family is not told yet: the Admission Manager is asked to send them the Not offered message. This can\'t be undone on the phone.';

	/// en: 'Overturn the rejection for {name}?'
	String get overturnTitle => 'Overturn the rejection for {name}?';

	/// en: 'The application carries on where it was. Your note goes on its history for the Admission Manager. The family is not told.'
	String get overturnBody => 'The application carries on where it was. Your note goes on its history for the Admission Manager. The family is not told.';

	/// en: 'Note'
	String get noteLabel => 'Note';

	/// en: 'Optional. Seen by the admissions office, not the family.'
	String get noteHint => 'Optional. Seen by the admissions office, not the family.';

	/// en: 'Interview'
	String get interviewTitle => 'Interview';

	/// en: 'When'
	String get when => 'When';

	/// en: 'Not booked'
	String get notBooked => 'Not booked';

	/// en: 'Interviewer'
	String get interviewer => 'Interviewer';

	/// en: 'Recommendation'
	String get recommendation => 'Recommendation';

	/// en: 'Mark as attended'
	String get markHeld => 'Mark as attended';

	/// en: 'Mark as no-show'
	String get markNoShow => 'Mark as no-show';

	/// en: 'Put back to booked'
	String get markUndo => 'Put back to booked';

	/// en: '{name} came to the interview?'
	String get heldTitle => '{name} came to the interview?';

	/// en: 'It shows as attended and the interviewer writes it up as usual. No message goes to the family, though the step shows on their application.'
	String get heldBody => 'It shows as attended and the interviewer writes it up as usual. No message goes to the family, though the step shows on their application.';

	/// en: '{name} didn't come?'
	String get noShowTitle => '{name} didn\'t come?';

	/// en: 'It shows as a no-show and the office is reminded to call the family. No message goes to the family, though the step shows on their application. You can put it back.'
	String get noShowBody => 'It shows as a no-show and the office is reminded to call the family. No message goes to the family, though the step shows on their application. You can put it back.';

	/// en: 'Put {name}'s interview back to booked?'
	String get undoTitle => 'Put {name}\'s interview back to booked?';

	/// en: 'It shows as booked again. The earlier mark stays in the application's history.'
	String get undoBody => 'It shows as booked again. The earlier mark stays in the application\'s history.';

	/// en: 'Documents'
	String get documentsTitle => 'Documents';

	/// en: 'No documents uploaded yet.'
	String get noDocuments => 'No documents uploaded yet.';

	/// en: '(one) {1 approved} (other) {{n} approved}'
	String docsApproved({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 approved',
		other: '{n} approved',
	);

	/// en: '(one) {1 to review} (other) {{n} to review}'
	String docsPending({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 to review',
		other: '{n} to review',
	);

	/// en: '(one) {1 missing or sent back} (other) {{n} missing or sent back}'
	String docsMissing({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 missing or sent back',
		other: '{n} missing or sent back',
	);

	/// en: 'Cleared for interview'
	String get docsCleared => 'Cleared for interview';

	/// en: 'Applicant and family'
	String get familyTitle => 'Applicant and family';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Mobile'
	String get mobile => 'Mobile';

	/// en: 'School'
	String get school => 'School';

	/// en: 'Guardian ({relation})'
	String get guardian => 'Guardian ({relation})';

	/// en: 'parent'
	String get parent => 'parent';

	/// en: 'Offers and payments'
	String get offersTitle => 'Offers and payments';

	/// en: 'reply by {date}'
	String get deadline => 'reply by {date}';

	/// en: 'Payment {n}'
	String get instalment => 'Payment {n}';

	/// en: '{amount} paid'
	String get paid => '{amount} paid';

	/// en: '{amount} due {date}'
	String get due => '{amount} due {date}';
}

// Path: shell.portal
class Translations$shell$portal$en {
	Translations$shell$portal$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Applications'
	String get apply => 'Applications';

	/// en: 'Student portal'
	String get student => 'Student portal';

	/// en: 'Parent portal'
	String get parent => 'Parent portal';

	/// en: 'No portal'
	String get none => 'No portal';

	/// en: 'Switch portal'
	String get switchTitle => 'Switch portal';

	/// en: 'Your account has more than one role. Each portal shows what that role needs.'
	String get switchMessage => 'Your account has more than one role. Each portal shows what that role needs.';

	/// en: 'Switch portal'
	String get switchHint => 'Switch portal';

	/// en: 'Also on this account: {portals}'
	String get alsoHave => 'Also on this account: {portals}';

	/// en: 'Portal'
	String get section => 'Portal';

	/// en: 'Teacher portal'
	String get teacher => 'Teacher portal';

	/// en: 'Staff portal'
	String get staff => 'Staff portal';
}

// Path: notifications.prefs
class Translations$notifications$prefs$en {
	Translations$notifications$prefs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'Notifications'
	String get row => 'Notifications';

	/// en: 'Choose how the college reaches you. A few messages are required and always arrive.'
	String get intro => 'Choose how the college reaches you. A few messages are required and always arrive.';

	/// en: 'Couldn't load your notification settings'
	String get loadFailed => 'Couldn\'t load your notification settings';

	/// en: 'From the college'
	String get sectionCollege => 'From the college';

	/// en: 'Classes and coursework'
	String get sectionClasses => 'Classes and coursework';

	/// en: 'Attendance and wellbeing'
	String get sectionWellbeing => 'Attendance and wellbeing';

	/// en: 'Library'
	String get sectionLibrary => 'Library';

	/// en: 'Helpdesk'
	String get sectionHelpdesk => 'Helpdesk';

	/// en: 'In the app'
	String get inApp => 'In the app';

	/// en: 'Push'
	String get push => 'Push';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'The college doesn't send this one this way'
	String get notOffered => 'The college doesn\'t send this one this way';

	/// en: 'Required by the college'
	String get required => 'Required by the college';

	/// en: 'When'
	String get whenTitle => 'When';

	/// en: 'Quiet hours'
	String get quietHours => 'Quiet hours';

	/// en: 'No push alerts in these hours. Everything still lands in your inbox.'
	String get quietHoursBody => 'No push alerts in these hours. Everything still lands in your inbox.';

	/// en: 'From'
	String get from => 'From';

	/// en: 'Until'
	String get until => 'Until';

	/// en: 'Summary'
	String get summary => 'Summary';

	/// en: 'Get one roundup instead of every email.'
	String get summaryBody => 'Get one roundup instead of every email.';

	/// en: 'Off'
	String get summaryOff => 'Off';

	/// en: 'Daily'
	String get summaryDaily => 'Daily';

	/// en: 'Weekly'
	String get summaryWeekly => 'Weekly';

	/// en: 'About your child'
	String get sectionWard => 'About your child';

	/// en: 'Fees'
	String get sectionMoney => 'Fees';

	/// en: 'Required by college policy'
	String get requiredPolicy => 'Required by college policy';

	/// en: 'Your classes'
	String get sectionTeaching => 'Your classes';

	/// en: 'Your students'
	String get sectionStudents => 'Your students';

	/// en: 'You as staff'
	String get sectionStaff => 'You as staff';
}

// Path: form.steps
class Translations$form$steps$en {
	Translations$form$steps$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You and your family'
	String get family => 'You and your family';

	/// en: 'Your studies'
	String get studies => 'Your studies';

	/// en: 'Check and send'
	String get review => 'Check and send';
}

// Path: form.meta
class Translations$form$meta$en {
	Translations$form$meta$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About 5 min'
	String get family => 'About 5 min';

	/// en: 'About 6 min'
	String get studies => 'About 6 min';

	/// en: 'About 4 min'
	String get review => 'About 4 min';
}

// Path: form.lede
class Translations$form$lede$en {
	Translations$form$lede$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Who you are, where you live, and who we should contact.'
	String get family => 'Who you are, where you live, and who we should contact.';

	/// en: 'Where you study now, how it's going, and what you'd like to take here.'
	String get studies => 'Where you study now, how it\'s going, and what you\'d like to take here.';

	/// en: 'Write a few lines, add what you have now, check your details, and send. Anything marked "later" won't hold you up.'
	String get review => 'Write a few lines, add what you have now, check your details, and send. Anything marked "later" won\'t hold you up.';
}

// Path: form.about
class Translations$form$about$en {
	Translations$form$about$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About you'
	String get title => 'About you';

	/// en: 'Applying for'
	String get level => 'Applying for';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Date of birth'
	String get dob => 'Date of birth';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'Male'
	String get male => 'Male';

	/// en: 'Female'
	String get female => 'Female';

	/// en: 'B-Form or CNIC number'
	String get cnic => 'B-Form or CNIC number';

	/// en: '42101-1234567-8'
	String get cnicHint => '42101-1234567-8';

	/// en: 'Religion'
	String get religion => 'Religion';

	/// en: 'Prefer not to say'
	String get religionNone => 'Prefer not to say';

	/// en: 'Your mobile'
	String get mobile => 'Your mobile';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'I hold dual nationality'
	String get dual => 'I hold dual nationality';

	/// en: 'Only if you're a citizen of another country as well as Pakistan.'
	String get dualSub => 'Only if you\'re a citizen of another country as well as Pakistan.';

	/// en: 'Other nationality'
	String get otherNationality => 'Other nationality';

	/// en: 'Your picture'
	String get photo => 'Your picture';

	/// en: 'Passport-style. A phone photo against a plain wall works.'
	String get photoHint => 'Passport-style. A phone photo against a plain wall works.';

	/// en: 'B-Form or CNIC copy'
	String get bform => 'B-Form or CNIC copy';

	/// en: 'A photo of the front is enough.'
	String get bformHint => 'A photo of the front is enough.';
}

// Path: form.address
class Translations$form$address$en {
	Translations$form$address$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Where you live'
	String get title => 'Where you live';

	/// en: 'Home address'
	String get address => 'Home address';

	/// en: 'House, street, area'
	String get addressHint => 'House, street, area';

	/// en: 'Country'
	String get country => 'Country';

	/// en: 'City'
	String get city => 'City';
}

// Path: form.parents
class Translations$form$parents$en {
	Translations$form$parents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Parents'
	String get title => 'Parents';

	/// en: 'One parent is enough to apply. Add the other now or later.'
	String get note => 'One parent is enough to apply. Add the other now or later.';

	/// en: 'Parent or guardian'
	String get first => 'Parent or guardian';

	/// en: 'Second parent'
	String get second => 'Second parent';

	/// en: 'Add second parent'
	String get addSecond => 'Add second parent';

	/// en: 'They are your'
	String get relation => 'They are your';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'CNIC number'
	String get cnic => 'CNIC number';

	/// en: 'Mobile'
	String get mobile => 'Mobile';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Marital status'
	String get marital => 'Marital status';

	/// en: 'Work'
	String get work => 'Work';

	/// en: 'Organisation'
	String get organisation => 'Organisation';

	/// en: 'Designation'
	String get designation => 'Designation';
}

// Path: form.emergency
class Translations$form$emergency$en {
	Translations$form$emergency$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Emergency contact'
	String get title => 'Emergency contact';

	/// en: 'Who we call if we can't reach you during the day.'
	String get note => 'Who we call if we can\'t reach you during the day.';

	/// en: 'Same as my {relation}'
	String get sameAs => 'Same as my {relation}';

	/// en: 'Same as my first parent'
	String get sameAsFirst => 'Same as my first parent';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Relation to you'
	String get relation => 'Relation to you';

	/// en: 'e.g. Uncle'
	String get relationHint => 'e.g. Uncle';

	/// en: 'Mobile'
	String get mobile => 'Mobile';

	/// en: 'CNIC'
	String get cnic => 'CNIC';

	/// en: 'Email'
	String get email => 'Email';
}

// Path: form.siblings
class Translations$form$siblings$en {
	Translations$form$siblings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A brother or sister studies or studied at {name}'
	String get toggle => 'A brother or sister studies or studied at {name}';

	/// en: 'Optional. It helps us link your family's records.'
	String get sub => 'Optional. It helps us link your family\'s records.';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Year or class at {name}'
	String get year => 'Year or class at {name}';

	/// en: 'e.g. A2, 2025'
	String get yearHint => 'e.g. A2, 2025';

	/// en: 'Add another'
	String get addAnother => 'Add another';
}

// Path: form.school
class Translations$form$school$en {
	Translations$form$school$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Current school'
	String get title => 'Current school';

	/// en: 'School name'
	String get name => 'School name';

	/// en: 'Start typing'
	String get nameHint => 'Start typing';

	/// en: 'Type your school's full name'
	String get manualHint => 'Type your school\'s full name';

	/// en: 'My school isn't listed'
	String get notListed => 'My school isn\'t listed';

	/// en: 'Campus / branch'
	String get campus => 'Campus / branch';

	/// en: 'e.g. Gulshan Campus, or the address'
	String get campusHint => 'e.g. Gulshan Campus, or the address';

	/// en: 'Studied there from'
	String get from => 'Studied there from';

	/// en: 'Until'
	String get until => 'Until';

	/// en: 'Year'
	String get year => 'Year';

	/// en: 'I'm a private candidate, not at a school'
	String get private => 'I\'m a private candidate, not at a school';

	/// en: 'Qualification'
	String get qualification => 'Qualification';

	/// en: 'Cambridge O-Level'
	String get oLevel => 'Cambridge O-Level';

	/// en: 'Matric'
	String get matric => 'Matric';

	/// en: 'IGCSE'
	String get igcse => 'IGCSE';

	/// en: 'AKU-EB'
	String get akuEb => 'AKU-EB';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Which qualification?'
	String get whichQualification => 'Which qualification?';

	/// en: 'e.g. American High School Diploma'
	String get whichHint => 'e.g. American High School Diploma';

	/// en: 'Overall percentage'
	String get percentage => 'Overall percentage';
}

// Path: form.grades
class Translations$form$grades$en {
	Translations$form$grades$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your grades'
	String get title => 'Your grades';

	/// en: 'Two lists: papers whose results are out, then papers still to sit or whose results aren't out yet. A subject goes in one list only.'
	String get note => 'Two lists: papers whose results are out, then papers still to sit or whose results aren\'t out yet. A subject goes in one list only.';

	/// en: 'Results out'
	String get outTitle => 'Results out';

	/// en: 'Papers you've already sat whose results are out: pick the grade you got.'
	String get outNote => 'Papers you\'ve already sat whose results are out: pick the grade you got.';

	/// en: 'No results yet. Tap a subject below to add one.'
	String get outEmpty => 'No results yet. Tap a subject below to add one.';

	/// en: 'Still to sit, or results not out yet'
	String get awaitedTitle => 'Still to sit, or results not out yet';

	/// en: 'Papers you haven't sat yet, or whose results aren't out: add the sitting and, if you have one, your expected grade.'
	String get awaitedNote => 'Papers you haven\'t sat yet, or whose results aren\'t out: add the sitting and, if you have one, your expected grade.';

	/// en: 'Nothing here yet. Add the subjects you're still waiting on.'
	String get awaitedEmpty => 'Nothing here yet. Add the subjects you\'re still waiting on.';

	/// en: 'added by you'
	String get addedByYou => 'added by you';

	/// en: 'Month'
	String get month => 'Month';

	/// en: 'Year'
	String get year => 'Year';

	/// en: 'Expected'
	String get expected => 'Expected';

	/// en: 'Quick add:'
	String get quickAdd => 'Quick add:';

	/// en: 'Add another subject'
	String get addAnother => 'Add another subject';

	/// en: 'My subject isn't listed…'
	String get customOption => 'My subject isn\'t listed…';

	/// en: 'Type the subject, e.g. Marine Science'
	String get customHint => 'Type the subject, e.g. Marine Science';

	/// en: 'Type the subject name.'
	String get typeSubject => 'Type the subject name.';

	/// en: '{name} is already in this list.'
	String get alreadyListed => '{name} is already in this list.';

	/// en: '{name} added. Now tap its grade.'
	String get addedGrade => '{name} added. Now tap its grade.';

	/// en: '{name} added. Now add its sitting.'
	String get addedSitting => '{name} added. Now add its sitting.';

	/// en: 'Remove {name}'
	String get removeSubject => 'Remove {name}';

	/// en: 'Or later'
	String get orLater => 'Or later';

	/// en: 'Not out yet? Leave this, or attach a statement if you have one. We'll remind you when results are announced.'
	String get resultPredicted => 'Not out yet? Leave this, or attach a statement if you have one. We\'ll remind you when results are announced.';

	/// en: 'Attach your results as combined statements (you can add more than one, for different sittings) or one file per subject — whichever you have. You can add more at any time.'
	String get resultAttachHint => 'Attach your results as combined statements (you can add more than one, for different sittings) or one file per subject — whichever you have. You can add more at any time.';

	/// en: 'Combined statement'
	String get combined => 'Combined statement';

	/// en: 'Combined statements'
	String get combinedPlural => 'Combined statements';

	/// en: 'Attach combined result'
	String get attachCombined => 'Attach combined result';

	/// en: 'Add another combined statement'
	String get addCombined => 'Add another combined statement';

	/// en: 'OR'
	String get or => 'OR';

	/// en: 'One file per subject'
	String get perSubject => 'One file per subject';

	/// en: 'Subjects still awaiting results'
	String get awaitingSubjects => 'Subjects still awaiting results';

	/// en: 'Attach result'
	String get attachResult => 'Attach result';

	/// en: 'Mid-term report'
	String get midTerm => 'Mid-term report';

	/// en: 'Helps if your results aren't out yet.'
	String get midTermHint => 'Helps if your results aren\'t out yet.';

	/// en: 'Attach report'
	String get attachReport => 'Attach report';
}

// Path: form.subjects
class Translations$form$subjects$en {
	Translations$form$subjects$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A-Level subjects you'd like'
	String get title => 'A-Level subjects you\'d like';

	/// en: 'Pick 3 to 5. You can change them after your counselling session.'
	String get note => 'Pick 3 to 5. You can change them after your counselling session.';

	/// en: '{n} of {min}–{max}'
	String get counter => '{n} of {min}–{max}';

	/// en: '{n} of {max} · the maximum'
	String get counterMax => '{n} of {max} · the maximum';

	/// en: '{n} teachers'
	String get teachers => '{n} teachers';

	/// en: 'No subjects are open for this level yet.'
	String get noneOpen => 'No subjects are open for this level yet.';

	/// en: 'Where a subject has more than one teacher, pick the one you'd prefer. We'll place you with them if their class has a seat. You can switch later in the add/drop window.'
	String get teacherNote => 'Where a subject has more than one teacher, pick the one you\'d prefer. We\'ll place you with them if their class has a seat. You can switch later in the add/drop window.';

	/// en: 'Teacher for {subject}'
	String get teacherFor => 'Teacher for {subject}';

	/// en: 'Taught by {name}'
	String get taughtBy => 'Taught by {name}';

	/// en: 'Teacher assigned by the college'
	String get assigned => 'Teacher assigned by the college';

	/// en: 'What might you study after?'
	String get future => 'What might you study after?';

	/// en: 'Helps our counsellors check your subjects fit the university route you want.'
	String get futureHint => 'Helps our counsellors check your subjects fit the university route you want.';

	/// en: 'Choose or type, e.g. Medicine, Computer Science, Law'
	String get futurePlaceholder => 'Choose or type, e.g. Medicine, Computer Science, Law';
}

// Path: form.referee
class Translations$form$referee$en {
	Translations$form$referee$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Referee'
	String get title => 'Referee';

	/// en: 'A teacher who can recommend you. We'll only contact them if we need to.'
	String get note => 'A teacher who can recommend you. We\'ll only contact them if we need to.';

	/// en: 'I'd like to add a referee'
	String get toggle => 'I\'d like to add a referee';

	/// en: 'Optional. Leave it off if you don't have one.'
	String get sub => 'Optional. Leave it off if you don\'t have one.';

	/// en: 'Their name'
	String get name => 'Their name';

	/// en: 'e.g. Ms. Sana Ali'
	String get nameHint => 'e.g. Ms. Sana Ali';

	/// en: 'Their email'
	String get email => 'Their email';

	/// en: 'Their organisation email is preferred.'
	String get emailHint => 'Their organisation email is preferred.';

	/// en: 'Organisation'
	String get organisation => 'Organisation';

	/// en: 'e.g. Beaconhouse School System'
	String get organisationHint => 'e.g. Beaconhouse School System';

	/// en: 'Designation'
	String get designation => 'Designation';

	/// en: 'e.g. Head of Physics'
	String get designationHint => 'e.g. Head of Physics';

	/// en: 'Recommendation letter'
	String get letter => 'Recommendation letter';

	/// en: 'If your referee has already written one. Otherwise we'll ask them.'
	String get letterHint => 'If your referee has already written one. Otherwise we\'ll ask them.';

	/// en: 'Attach letter'
	String get attachLetter => 'Attach letter';
}

// Path: form.beyond
class Translations$form$beyond$en {
	Translations$form$beyond$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Beyond the classroom'
	String get title => 'Beyond the classroom';

	/// en: 'Tap anything you do, add a line about it, and attach a certificate or letter if you have one.'
	String get note => 'Tap anything you do, add a line about it, and attach a certificate or letter if you have one.';

	/// en: 'Sports'
	String get sports => 'Sports';

	/// en: 'Name the sport, e.g. Horse riding'
	String get otherSport => 'Name the sport, e.g. Horse riding';

	/// en: '{name} level'
	String get level => '{name} level';

	/// en: 'e.g. School team captain, 2 years'
	String get sportDetailsHint => 'e.g. School team captain, 2 years';

	/// en: 'Other activities'
	String get activities => 'Other activities';

	/// en: 'What else have you done? e.g. Hifz, Volunteer tutoring'
	String get otherActivity => 'What else have you done? e.g. Hifz, Volunteer tutoring';

	/// en: 'What did you do? e.g. Beach clean-up, 3 drives'
	String get activityDetailsHint => 'What did you do? e.g. Beach clean-up, 3 drives';

	/// en: '+ Other'
	String get other => '+ Other';

	/// en: 'Added by you. Tap to remove.'
	String get addedByYou => 'Added by you. Tap to remove.';

	/// en: 'Type the sport name.'
	String get typeSport => 'Type the sport name.';

	/// en: 'Type the activity name.'
	String get typeActivity => 'Type the activity name.';

	/// en: '{name} is already on the list, so we selected it.'
	String get alreadyListed => '{name} is already on the list, so we selected it.';

	/// en: '{name} added. Add a line about it below.'
	String get added => '{name} added. Add a line about it below.';

	/// en: 'Certificate (optional)'
	String get certificate => 'Certificate (optional)';

	/// en: 'Add more'
	String get addMore => 'Add more';

	/// en: 'Certificate'
	String get certificateLabel => 'Certificate';

	/// en: 'I'd like a sports trial'
	String get trial => 'I\'d like a sports trial';

	/// en: 'For a sports scholarship. You'll book a trial after you apply.'
	String get trialSub => 'For a sports scholarship. You\'ll book a trial after you apply.';

	/// en: 'Anything else we should know?'
	String get more => 'Anything else we should know?';

	/// en: 'Special circumstances, extra qualifications, or anything the form doesn't cover.'
	String get moreSub => 'Special circumstances, extra qualifications, or anything the form doesn\'t cover.';

	/// en: 'Additional information'
	String get moreLabel => 'Additional information';
}

// Path: form.statement
class Translations$form$statement$en {
	Translations$form$statement$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your statement'
	String get title => 'Your statement';

	/// en: 'Why {name}, and what you want from your A-Levels. Your interviewer reads this first.'
	String get note => 'Why {name}, and what you want from your A-Levels. Your interviewer reads this first.';

	/// en: '{n} words · 80–300'
	String get words => '{n} words · 80–300';

	/// en: '1 word · 80–300'
	String get word => '1 word · 80–300';

	/// en: 'I want to study at {name} because…'
	String get prompt1 => 'I want to study at {name} because…';

	/// en: 'The subject I enjoy most is…'
	String get prompt2 => 'The subject I enjoy most is…';

	/// en: 'After A-Levels, I hope to…'
	String get prompt3 => 'After A-Levels, I hope to…';
}

// Path: form.documentsBlock
class Translations$form$documentsBlock$en {
	Translations$form$documentsBlock$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: '{n} marked "Before interview" are needed before your interview. Everything else can follow.'
	String get needed => '{n} marked "Before interview" are needed before your interview. Everything else can follow.';

	/// en: 'One, marked "Before interview", is needed before your interview. Everything else can follow.'
	String get neededOne => 'One, marked "Before interview", is needed before your interview. Everything else can follow.';

	/// en: 'You can book your interview without these. Add them when you can.'
	String get none => 'You can book your interview without these. Add them when you can.';
}

// Path: form.review
class Translations$form$review$en {
	Translations$form$review$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your details'
	String get title => 'Your details';

	/// en: 'You'
	String get you => 'You';

	/// en: 'Applying for'
	String get applyingFor => 'Applying for';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Date of birth'
	String get dob => 'Date of birth';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'B-Form / CNIC'
	String get cnic => 'B-Form / CNIC';

	/// en: 'Religion'
	String get religion => 'Religion';

	/// en: 'Mobile'
	String get mobile => 'Mobile';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Dual nationality'
	String get dual => 'Dual nationality';

	/// en: 'Home address'
	String get home => 'Home address';

	/// en: 'Parent or guardian'
	String get parent => 'Parent or guardian';

	/// en: 'Second parent'
	String get secondParent => 'Second parent';

	/// en: 'Relation'
	String get relation => 'Relation';

	/// en: 'Marital status'
	String get maritalStatus => 'Marital status';

	/// en: 'Work'
	String get work => 'Work';

	/// en: 'Emergency contact'
	String get emergency => 'Emergency contact';

	/// en: 'Contact'
	String get contact => 'Contact';

	/// en: 'Same as {relation}'
	String get sameAs => 'Same as {relation}';

	/// en: 'Siblings at {name}'
	String get siblings => 'Siblings at {name}';

	/// en: 'Studies'
	String get studies => 'Studies';

	/// en: 'School'
	String get school => 'School';

	/// en: 'Private candidate'
	String get privateCandidate => 'Private candidate';

	/// en: 'Years'
	String get years => 'Years';

	/// en: 'Qualification'
	String get qualification => 'Qualification';

	/// en: 'Overall percentage'
	String get percentage => 'Overall percentage';

	/// en: 'Results'
	String get results => 'Results';

	/// en: 'awaited'
	String get awaited => 'awaited';

	/// en: 'expected {grade}'
	String get expected => 'expected {grade}';

	/// en: 'A-Level choices'
	String get choices => 'A-Level choices';

	/// en: '{subject} with {teacher}'
	String get kWith => '{subject} with {teacher}';

	/// en: 'Future study'
	String get future => 'Future study';

	/// en: 'Referee'
	String get referee => 'Referee';

	/// en: 'Beyond the classroom'
	String get beyond => 'Beyond the classroom';

	/// en: 'Sports'
	String get sports => 'Sports';

	/// en: 'Other activities'
	String get activities => 'Other activities';

	/// en: 'Sports trial'
	String get trial => 'Sports trial';

	/// en: 'Yes, requested'
	String get trialYes => 'Yes, requested';

	/// en: 'Anything else'
	String get anythingElse => 'Anything else';

	/// en: 'Statement'
	String get statement => 'Statement';

	/// en: 'Own business'
	String get ownBusiness => 'Own business';

	/// en: 'Not working'
	String get notWorking => 'Not working';
}

// Path: form.declaration
class Translations$form$declaration$en {
	Translations$form$declaration$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'I confirm the details are correct. I understand {name} may ask for original documents at enrollment, and that expected grades will be checked against final results.'
	String get text => 'I confirm the details are correct. I understand {name} may ask for original documents at enrollment, and that expected grades will be checked against final results.';

	/// en: 'Please confirm before sending.'
	String get missing => 'Please confirm before sending.';

	/// en: 'Tick the declaration first'
	String get tickFirst => 'Tick the declaration first';
}

// Path: form.errors
class Translations$form$errors$en {
	Translations$form$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$form$errors$req$en req = Translations$form$errors$req$en._(_root);
	late final Translations$form$errors$format$en format = Translations$form$errors$format$en._(_root);

	/// en: 'Pick a teacher for {subject}.'
	String get teacher => 'Pick a teacher for {subject}.';

	/// en: 'Pick a teacher for this subject.'
	String get teacherGeneric => 'Pick a teacher for this subject.';

	/// en: 'Write at least 80 words. A few honest lines are better than a polished essay.'
	String get statementShort => 'Write at least 80 words. A few honest lines are better than a polished essay.';

	/// en: 'That's over 300 words. Trim it to the parts that matter most.'
	String get statementLong => 'That\'s over 300 words. Trim it to the parts that matter most.';
}

// Path: documents.groups
class Translations$documents$groups$en {
	Translations$documents$groups$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Needed before your interview'
	String get beforeInterview => 'Needed before your interview';

	/// en: 'Add when you have them'
	String get later => 'Add when you have them';

	/// en: 'Certificates'
	String get certificates => 'Certificates';

	/// en: 'Needed at enrollment'
	String get enrolment => 'Needed at enrollment';
}

// Path: documents.pills
class Translations$documents$pills$en {
	Translations$documents$pills$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Before interview'
	String get beforeInterview => 'Before interview';

	/// en: 'Add when you can'
	String get early => 'Add when you can';

	/// en: 'After results'
	String get afterResults => 'After results';

	/// en: 'At enrollment'
	String get atEnrolment => 'At enrollment';

	/// en: 'Optional'
	String get optional => 'Optional';

	/// en: 'Added'
	String get added => 'Added';

	/// en: 'Being checked'
	String get checking => 'Being checked';

	/// en: 'Received'
	String get received => 'Received';

	/// en: 'Replacement requested'
	String get replace => 'Replacement requested';

	/// en: 'Later'
	String get later => 'Later';
}

// Path: documents.resultTitle
class Translations$documents$resultTitle$en {
	Translations$documents$resultTitle$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Matric result card'
	String get matric => 'Matric result card';

	/// en: 'IGCSE result'
	String get igcse => 'IGCSE result';

	/// en: 'AKU-EB result'
	String get akuEb => 'AKU-EB result';

	/// en: 'CAIE result'
	String get caie => 'CAIE result';
}

// Path: tracker.tabs
class Translations$tracker$tabs$en {
	Translations$tracker$tabs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To do'
	String get todo => 'To do';

	/// en: 'Documents'
	String get docs => 'Documents';

	/// en: 'Application'
	String get form => 'Application';

	/// en: 'History'
	String get history => 'History';
}

// Path: tracker.status
class Translations$tracker$status$en {
	Translations$tracker$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Application withdrawn'
	String get withdrawnTitle => 'Application withdrawn';

	/// en: 'You withdrew this application on {date}. The admissions office has been told. To apply again, start a new application.'
	String get withdrawnBody => 'You withdrew this application on {date}. The admissions office has been told. To apply again, start a new application.';

	/// en: 'an earlier date'
	String get anEarlierDate => 'an earlier date';

	/// en: 'We couldn't offer you a place'
	String get notOfferedTitle => 'We couldn\'t offer you a place';

	/// en: 'We're unable to offer you a place this time. Thank you for applying.'
	String get notOfferedBody => 'We\'re unable to offer you a place this time. Thank you for applying.';

	/// en: 'Application closed'
	String get closedTitle => 'Application closed';

	/// en: 'This application is closed. Contact the admissions office if you have questions.'
	String get closedBody => 'This application is closed. Contact the admissions office if you have questions.';

	/// en: 'Welcome to {name}'
	String get enrolledTitle => 'Welcome to {name}';

	/// en: 'You're enrolled. The college's Registration office will send your college login.'
	String get enrolledBody => 'You\'re enrolled. The college\'s Registration office will send your college login.';

	/// en: 'You're registered. Your college login is {collegeEmail}; the link to set its password went to {personalEmail}.'
	String get registeredBody => 'You\'re registered. Your college login is {collegeEmail}; the link to set its password went to {personalEmail}.';

	/// en: 'You're enrolled for {intake}. The college will register you when that year starts.'
	String get deferredBody => 'You\'re enrolled for {intake}. The college will register you when that year starts.';

	/// en: 'Sign in as a student'
	String get studentSignIn => 'Sign in as a student';

	/// en: 'Your student account is separate from this application account.'
	String get studentSignInHint => 'Your student account is separate from this application account.';

	/// en: 'Place confirmed'
	String get readyTitle => 'Place confirmed';

	/// en: 'Paid and verified. The office is completing your enrollment.'
	String get readyBody => 'Paid and verified. The office is completing your enrollment.';

	/// en: 'We're checking your payment'
	String get checkingTitle => 'We\'re checking your payment';

	/// en: 'Finance is verifying your proof of payment. This page updates once it's done.'
	String get checkingBody => 'Finance is verifying your proof of payment. This page updates once it\'s done.';

	/// en: 'Pay your fee voucher'
	String get payTitle => 'Pay your fee voucher';

	/// en: 'Your last proof couldn't be verified. See the reason below and upload a new one.'
	String get payRejectedBody => 'Your last proof couldn\'t be verified. See the reason below and upload a new one.';

	/// en: 'Pay the voucher online or at the bank, then upload the screenshot or the bank's copy.'
	String get payBody => 'Pay the voucher online or at the bank, then upload the screenshot or the bank\'s copy.';

	/// en: 'Your offer has expired'
	String get offerExpiredTitle => 'Your offer has expired';

	/// en: 'Contact the admissions office if you'd like it reconsidered.'
	String get offerExpiredBody => 'Contact the admissions office if you\'d like it reconsidered.';

	/// en: 'You declined the offer'
	String get offerDeclinedTitle => 'You declined the offer';

	/// en: 'The admissions office has been told. If you change your mind, contact them; they can make a new offer.'
	String get offerDeclinedBody => 'The admissions office has been told. If you change your mind, contact them; they can make a new offer.';

	/// en: 'You have an offer'
	String get offeredTitle => 'You have an offer';

	/// en: 'Read your offer and accept it to get your fee voucher.'
	String get offeredBody => 'Read your offer and accept it to get your fee voucher.';

	/// en: 'Your sports trial'
	String get trialTitle => 'Your sports trial';

	/// en: 'Book or attend your trial below. Each sport has its own trial calendar, separate from your interview.'
	String get trialBody => 'Book or attend your trial below. Each sport has its own trial calendar, separate from your interview.';

	/// en: 'Your interview is done'
	String get interviewDoneTitle => 'Your interview is done';

	/// en: 'The admissions office is making a decision. This usually takes about a week.'
	String get interviewDoneBody => 'The admissions office is making a decision. This usually takes about a week.';

	/// en: 'Interview booked'
	String get bookedTitle => 'Interview booked';

	/// en: 'See you on {when}. A reminder goes to you and your parent the day before.'
	String get bookedBody => 'See you on {when}. A reminder goes to you and your parent the day before.';

	/// en: 'Book your interview'
	String get bookTitle => 'Book your interview';

	/// en: 'Pick a time that suits you and a parent.'
	String get bookBody => 'Pick a time that suits you and a parent.';

	/// en: 'We're reviewing your application'
	String get reviewingTitle => 'We\'re reviewing your application';

	/// en: 'Add your {docs} so the office can check them before your interview.'
	String get reviewingMissing => 'Add your {docs} so the office can check them before your interview.';

	/// en: 'The admissions office is checking your details and documents. You can book your interview once they're cleared.'
	String get reviewingBody => 'The admissions office is checking your details and documents. You can book your interview once they\'re cleared.';

	/// en: ' and '
	String get and => ' and ';
}

// Path: tracker.docsTask
class Translations$tracker$docsTask$en {
	Translations$tracker$docsTask$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: 'The office asked for a clearer copy of one document'
	String get replace => 'The office asked for a clearer copy of one document';

	/// en: '{n} needed before your interview'
	String get blocking => '{n} needed before your interview';

	/// en: 'Still to send: {names}'
	String get toSend => 'Still to send: {names}';

	/// en: '{names} and {n} more'
	String get andMore => '{names} and {n} more';

	/// en: 'Everything needed for now is in. Results-dependent ones can follow.'
	String get allIn => 'Everything needed for now is in. Results-dependent ones can follow.';

	/// en: 'Upload'
	String get upload => 'Upload';

	/// en: 'View'
	String get view => 'View';
}

// Path: tracker.interview
class Translations$tracker$interview$en {
	Translations$tracker$interview$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interview'
	String get title => 'Interview';

	/// en: 'In progress, {when}'
	String get inProgress => 'In progress, {when}';

	/// en: 'Done, {when}'
	String get done => 'Done, {when}';

	/// en: 'Missed. Contact the admissions office to arrange another time.'
	String get missed => 'Missed. Contact the admissions office to arrange another time.';

	/// en: 'Your documents are checked. We'll email you when interview times open.'
	String get waitingTimes => 'Your documents are checked. We\'ll email you when interview times open.';

	/// en: 'You'll be able to book once your documents are checked'
	String get waitingDocs => 'You\'ll be able to book once your documents are checked';

	/// en: 'Booked: {when}'
	String get booked => 'Booked: {when}';

	/// en: 'Choose a time. A parent should come with you.'
	String get choose => 'Choose a time. A parent should come with you.';

	/// en: 'You've already moved it once. Contact the office to change it again.'
	String get movedOnce => 'You\'ve already moved it once. Contact the office to change it again.';

	/// en: 'Not happy with this time? You can move it once.'
	String get notHappy => 'Not happy with this time? You can move it once.';

	/// en: 'Change it'
	String get changeIt => 'Change it';

	/// en: 'Pick a new time. You can move your interview once.'
	String get pickNew => 'Pick a new time. You can move your interview once.';

	/// en: 'Keep {time}'
	String get keep => 'Keep {time}';

	/// en: 'No times are open right now. Check back soon.'
	String get noTimes => 'No times are open right now. Check back soon.';

	/// en: 'Book this interview time?'
	String get confirmBookTitle => 'Book this interview time?';

	/// en: 'Move your interview?'
	String get confirmMoveTitle => 'Move your interview?';

	/// en: 'Book it'
	String get confirmBook => 'Book it';

	/// en: 'Move it'
	String get confirmMove => 'Move it';

	/// en: '{when}. A parent should come with you. You can move it once later if you need to.'
	String get confirmBookBody => '{when}. A parent should come with you. You can move it once later if you need to.';

	/// en: '{when} instead of {old}. This uses your one change. After this, the office moves it for you.'
	String get confirmMoveBody => '{when} instead of {old}. This uses your one change. After this, the office moves it for you.';

	/// en: 'Booked. See you then.'
	String get bookedToast => 'Booked. See you then.';

	/// en: 'Interview moved.'
	String get movedToast => 'Interview moved.';
}

// Path: tracker.slots
class Translations$tracker$slots$en {
	Translations$tracker$slots$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today · {date}'
	String get today => 'Today · {date}';

	/// en: 'Tomorrow · {date}'
	String get tomorrow => 'Tomorrow · {date}';

	/// en: '{n} slots available'
	String get available => '{n} slots available';

	/// en: '1 slot available'
	String get availableOne => '1 slot available';

	/// en: 'Fully booked'
	String get full => 'Fully booked';

	/// en: '{booked} of {total} booked · {left} left'
	String get places => '{booked} of {total} booked · {left} left';

	/// en: '{n} left'
	String get left => '{n} left';

	/// en: 'Last selected'
	String get lastSelected => 'Last selected';
}

// Path: tracker.trials
class Translations$tracker$trials$en {
	Translations$tracker$trials$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sports trial'
	String get title => 'Sports trial';

	/// en: 'For the sports scholarship'
	String get forScholarship => 'For the sports scholarship';

	/// en: 'Trial skipped by the admissions office'
	String get skipped => 'Trial skipped by the admissions office';

	/// en: 'Booked: {list}'
	String get booked => 'Booked: {list}';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Skipped'
	String get skippedPill => 'Skipped';

	/// en: 'We'll email you when trial timeslots open, then you can book one here.'
	String get notReleased => 'We\'ll email you when trial timeslots open, then you can book one here.';

	/// en: 'No trial times yet.'
	String get noTimes => 'No trial times yet.';

	/// en: 'Bring your sports kit. Each sport has its own trial calendar, separate from your interview.'
	String get kit => 'Bring your sports kit. Each sport has its own trial calendar, separate from your interview.';

	/// en: 'Each sport has its own trial calendar, separate from your interview.'
	String get calendar => 'Each sport has its own trial calendar, separate from your interview.';

	/// en: 'Book the {sport} trial?'
	String get confirmTitle => 'Book the {sport} trial?';

	/// en: '{when}. Bring your sports kit.'
	String get confirmBody => '{when}. Bring your sports kit.';

	/// en: 'Trial booked.'
	String get bookedToast => 'Trial booked.';
}

// Path: tracker.aid
class Translations$tracker$aid$en {
	Translations$tracker$aid$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Financial aid form'
	String get title => 'Financial aid form';

	/// en: 'Sent. The admissions office will review it.'
	String get sent => 'Sent. The admissions office will review it.';

	/// en: 'Your interviewer has given you the financial aid form.'
	String get given => 'Your interviewer has given you the financial aid form.';

	/// en: 'The form's questions are being finalised by the college; you'll be able to fill it in here.'
	String get pending => 'The form\'s questions are being finalised by the college; you\'ll be able to fill it in here.';
}

// Path: tracker.enrolled
class Translations$tracker$enrolled$en {
	Translations$tracker$enrolled$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enrolled'
	String get title => 'Enrolled';

	/// en: 'The college will be in touch about orientation'
	String get sub => 'The college will be in touch about orientation';

	/// en: 'Still to add before classes start: {docs}.'
	String get left => 'Still to add before classes start: {docs}.';

	/// en: 'Nothing left to add. You're all set.'
	String get none => 'Nothing left to add. You\'re all set.';
}

// Path: tracker.results
class Translations$tracker$results$en {
	Translations$tracker$results$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Results still to come'
	String get waitingTitle => 'Results still to come';

	/// en: 'Your results'
	String get title => 'Your results';

	/// en: 'When a result is out, tap the grade you got, then upload the result below. If a grade you sent is wrong, change it; the office checks it again and keeps the old one on record.'
	String get hint => 'When a result is out, tap the grade you got, then upload the result below. If a grade you sent is wrong, change it; the office checks it again and keeps the old one on record.';

	/// en: 'expected {grade}'
	String get expected => 'expected {grade}';

	/// en: 'Result out'
	String get resultOut => 'Result out';

	/// en: 'Change grade'
	String get changeGrade => 'Change grade';

	/// en: 'Save grade'
	String get saveGrade => 'Save grade';

	/// en: 'Result is out'
	String get isOut => 'Result is out';

	/// en: 'Result saved. Upload its slip below.'
	String get savedToast => 'Result saved. Upload its slip below.';
}

// Path: tracker.offer
class Translations$tracker$offer$en {
	Translations$tracker$offer$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Offer'
	String get waitingTitle => 'Offer';

	/// en: 'Usually within a week of your interview'
	String get waitingSub => 'Usually within a week of your interview';

	/// en: 'Your offer'
	String get title => 'Your offer';

	/// en: 'Accepted'
	String get accepted => 'Accepted';

	/// en: 'You declined this offer'
	String get declined => 'You declined this offer';

	/// en: 'This offer has expired'
	String get expired => 'This offer has expired';

	/// en: '{level}, {cycle}'
	String get summary => '{level}, {cycle}';

	/// en: '{summary}, with {list}'
	String get withScholarships => '{summary}, with {list}';

	/// en: '{summary} · conditional'
	String get conditional => '{summary} · conditional';

	/// en: 'Respond and pay by {date}'
	String get respondBy => 'Respond and pay by {date}';

	/// en: 'Deadline passed'
	String get deadlinePassed => 'Deadline passed';

	/// en: '{label} (monthly)'
	String get monthly => '{label} (monthly)';

	/// en: 'Scholarship on {label}'
	String get scholarshipOn => 'Scholarship on {label}';

	/// en: 'Due now'
	String get dueNow => 'Due now';

	/// en: 'Monthly'
	String get monthlyTotal => 'Monthly';

	/// en: 'Accept offer'
	String get accept => 'Accept offer';

	/// en: 'Accept this offer?'
	String get acceptTitle => 'Accept this offer?';

	/// en: 'You'll then pay {amount} and upload proof of payment to secure your place.'
	String get acceptBody => 'You\'ll then pay {amount} and upload proof of payment to secure your place.';

	/// en: 'Not yet'
	String get notYet => 'Not yet';

	/// en: 'Offer accepted. Your fee voucher is ready.'
	String get acceptedToast => 'Offer accepted. Your fee voucher is ready.';

	/// en: 'Download letter'
	String get letter => 'Download letter';

	/// en: 'Offer details'
	String get details => 'Offer details';

	/// en: 'Terms and conditions'
	String get terms => 'Terms and conditions';

	/// en: '{course} with {teacher}'
	String get kWith => '{course} with {teacher}';

	/// en: 'Could not open the file.'
	String get downloadFailed => 'Could not open the file.';

	/// en: 'Accepted'
	String get pillAccepted => 'Accepted';

	/// en: 'Declined'
	String get pillDeclined => 'Declined';

	/// en: 'Expired'
	String get pillExpired => 'Expired';

	/// en: 'AS Level'
	String get levelAS => 'AS Level';

	/// en: 'A2 Level'
	String get levelA2 => 'A2 Level';
}

// Path: tracker.payment
class Translations$tracker$payment$en {
	Translations$tracker$payment$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fee payment'
	String get title => 'Fee payment';

	/// en: 'Your voucher appears when you accept the offer'
	String get locked => 'Your voucher appears when you accept the offer';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Pay online or at the bank, then upload the screenshot or the bank's copy'
	String get due => 'Pay online or at the bank, then upload the screenshot or the bank\'s copy';

	/// en: 'Tuition voucher'
	String get tuition => 'Tuition voucher';

	/// en: 'Tuition voucher · {period}'
	String get tuitionPeriod => 'Tuition voucher · {period}';

	/// en: 'Instalment {n}'
	String get instalment => 'Instalment {n}';

	/// en: 'Admission fee voucher'
	String get admission => 'Admission fee voucher';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Pay by'
	String get payBy => 'Pay by';

	/// en: 'We've received {paid}. {left} is still due: pay it and upload the proof.'
	String get partly => 'We\'ve received {paid}. {left} is still due: pay it and upload the proof.';

	/// en: 'Please upload it again.'
	String get uploadAgain => 'Please upload it again.';

	/// en: 'Paid · approved by finance'
	String get paidPill => 'Paid · approved by finance';

	/// en: 'Proof sent · being checked'
	String get checkingPill => 'Proof sent · being checked';

	/// en: 'Download voucher'
	String get voucher => 'Download voucher';

	/// en: 'Download balance voucher'
	String get balanceVoucher => 'Download balance voucher';

	/// en: 'Paid online (screenshot)'
	String get online => 'Paid online (screenshot)';

	/// en: 'Paid at the bank (bank copy)'
	String get bank => 'Paid at the bank (bank copy)';

	/// en: 'Upload proof'
	String get upload => 'Upload proof';

	/// en: 'Upload again'
	String get again => 'Upload again';

	/// en: 'Send another copy'
	String get another => 'Send another copy';

	/// en: 'Proof sent. Finance will verify it.'
	String get sentToast => 'Proof sent. Finance will verify it.';

	/// en: 'Uploading file'
	String get uploading => 'Uploading file';
}

// Path: tracker.taskState
class Translations$tracker$taskState$en {
	Translations$tracker$taskState$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'To do'
	String get todo => 'To do';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Not yet available'
	String get locked => 'Not yet available';
}

// Path: student.restriction
class Translations$student$restriction$en {
	Translations$student$restriction$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You've been called to an office'
	String get calledToOffice => 'You\'ve been called to an office';

	/// en: 'You are suspended'
	String get suspended => 'You are suspended';

	/// en: 'Your portal is paused'
	String get portalFrozen => 'Your portal is paused';

	/// en: 'See the CRP Head'
	String get crpBlocked => 'See the CRP Head';

	/// en: 'Your portal is restricted'
	String get unknown => 'Your portal is restricted';

	/// en: 'Office'
	String get office => 'Office';

	/// en: 'Reason'
	String get reason => 'Reason';

	/// en: 'Since'
	String get since => 'Since';

	/// en: 'Pull down to check again once it has been sorted.'
	String get pullToCheck => 'Pull down to check again once it has been sorted.';
}

// Path: student.timetable
class Translations$student$timetable$en {
	Translations$student$timetable$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Timetable'
	String get title => 'Timetable';

	/// en: 'Previous week'
	String get previousWeek => 'Previous week';

	/// en: 'Next week'
	String get nextWeek => 'Next week';

	/// en: '{from} – {to}'
	String get weekRange => '{from} – {to}';

	/// en: '{day}'
	String get daySemantics => '{day}';

	/// en: '{day}, has classes'
	String get daySemanticsClasses => '{day}, has classes';

	/// en: 'No classes on {day}'
	String get noClasses => 'No classes on {day}';

	/// en: 'Next classes: {day}'
	String get nextDay => 'Next classes: {day}';

	/// en: 'No more classes this week.'
	String get noMoreThisWeek => 'No more classes this week.';

	/// en: '{room} · {teacher}'
	String get roomTeacher => '{room} · {teacher}';

	/// en: 'until {time}'
	String get ends => 'until {time}';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Changed'
	String get changed => 'Changed';

	/// en: 'Extra'
	String get extra => 'Extra';

	/// en: 'Online'
	String get online => 'Online';

	/// en: 'CRP'
	String get crp => 'CRP';

	/// en: 'Peer Learning'
	String get peerLearning => 'Peer Learning';

	/// en: 'Guided Study'
	String get guidedStudy => 'Guided Study';

	/// en: 'Couldn't load the timetable'
	String get loadFailedTitle => 'Couldn\'t load the timetable';
}

// Path: student.results
class Translations$student$results$en {
	Translations$student$results$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Results'
	String get title => 'Results';

	/// en: 'Coming up'
	String get comingUp => 'Coming up';

	/// en: 'Marks'
	String get marks => 'Marks';

	/// en: 'Reports'
	String get reports => 'Reports';

	/// en: 'Transcript'
	String get transcript => 'Transcript';

	/// en: 'Every year so far'
	String get transcriptDetail => 'Every year so far';

	/// en: 'Nothing scheduled yet.'
	String get noUpcoming => 'Nothing scheduled yet.';

	/// en: 'No marks yet.'
	String get noMarks => 'No marks yet.';

	/// en: 'No reports issued yet.'
	String get noReports => 'No reports issued yet.';

	/// en: '{room} · Seat {seat}'
	String get seat => '{room} · Seat {seat}';

	/// en: '{from}–{to}'
	String get time => '{from}–{to}';

	/// en: '{marks} / {max}'
	String get outOf => '{marks} / {max}';

	/// en: '{percent}%'
	String get percent => '{percent}%';

	/// en: 'Re-marked'
	String get remarked => 'Re-marked';

	/// en: 'Excused'
	String get excused => 'Excused';

	/// en: 'Zero'
	String get zero => 'Zero';

	/// en: 'Not marked'
	String get notMarked => 'Not marked';

	/// en: '{period} · issued {date}'
	String get issued => '{period} · issued {date}';

	/// en: 'Open PDF'
	String get openPdf => 'Open PDF';

	/// en: 'Couldn't load results'
	String get loadFailedTitle => 'Couldn\'t load results';
}

// Path: student.fees
class Translations$student$fees$en {
	Translations$student$fees$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fees'
	String get title => 'Fees';

	/// en: 'Fees'
	String get row => 'Fees';

	/// en: 'All paid'
	String get rowClear => 'All paid';

	/// en: 'Outstanding'
	String get outstanding => 'Outstanding';

	/// en: 'Overdue {amount}'
	String get overdue => 'Overdue {amount}';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Billed'
	String get billed => 'Billed';

	/// en: 'Issued {date}'
	String get issued => 'Issued {date}';

	/// en: 'Due {date}'
	String get due => 'Due {date}';

	/// en: 'Overdue'
	String get overdueLabel => 'Overdue';

	/// en: 'Net'
	String get net => 'Net';

	/// en: 'Concession'
	String get concession => 'Concession';

	/// en: 'Paid'
	String get paidLine => 'Paid';

	/// en: 'Outstanding'
	String get outstandingLine => 'Outstanding';

	/// en: 'Payments'
	String get payments => 'Payments';

	/// en: '{date} · {method}'
	String get paymentLine => '{date} · {method}';

	/// en: 'Receipt {number}'
	String get receipt => 'Receipt {number}';

	/// en: 'Bank challan (PDF)'
	String get challan => 'Bank challan (PDF)';

	/// en: 'No bills yet.'
	String get empty => 'No bills yet.';

	/// en: 'Fee details aren't available in the app'
	String get unavailableTitle => 'Fee details aren\'t available in the app';

	/// en: 'Please contact the accounts office for your fee details.'
	String get unavailableBody => 'Please contact the accounts office for your fee details.';

	/// en: 'Couldn't load your fees'
	String get loadFailedTitle => 'Couldn\'t load your fees';

	/// en: 'Account {number}'
	String get account => 'Account {number}';
}

// Path: student.idCard
class Translations$student$idCard$en {
	Translations$student$idCard$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student ID'
	String get title => 'Student ID';

	/// en: 'Show at the gate'
	String get showAtGate => 'Show at the gate';

	/// en: 'Open the ID card full screen'
	String get open => 'Open the ID card full screen';

	/// en: 'ID {id}'
	String get stdId => 'ID {id}';

	/// en: 'The barcode will show once you are online.'
	String get barcodeMissing => 'The barcode will show once you are online.';

	/// en: 'No barcode yet. Ask the ID card office.'
	String get noCardYet => 'No barcode yet. Ask the ID card office.';

	/// en: 'Your ID card couldn't be loaded. Pull down to try again.'
	String get loadFailed => 'Your ID card couldn\'t be loaded. Pull down to try again.';

	/// en: 'Close'
	String get close => 'Close';
}

// Path: student.leave
class Translations$student$leave$en {
	Translations$student$leave$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave'
	String get title => 'Leave';

	/// en: 'Leave'
	String get row => 'Leave';

	/// en: 'Ask for leave'
	String get ask => 'Ask for leave';

	/// en: 'Requests'
	String get requests => 'Requests';

	/// en: 'No leave requests yet.'
	String get noRequests => 'No leave requests yet.';

	/// en: 'Uninformed absences'
	String get absences => 'Uninformed absences';

	/// en: 'No uninformed absences.'
	String get noAbsences => 'No uninformed absences.';

	/// en: '(one) {1 day} (other) {{n} days}'
	String days({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 day',
		other: '{n} days',
	);

	/// en: 'Pending'
	String get pending => 'Pending';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Declined'
	String get declined => 'Declined';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Covers an assessment · the Head of Academics decides'
	String get coversAssessment => 'Covers an assessment · the Head of Academics decides';

	/// en: 'From a parent's email'
	String get viaParent => 'From a parent\'s email';

	/// en: 'Granted on documents after an absence'
	String get afterAbsence => 'Granted on documents after an absence';

	/// en: 'Document attached'
	String get hasDocument => 'Document attached';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Withdraw this request?'
	String get withdrawTitle => 'Withdraw this request?';

	/// en: 'The request is cancelled. You can ask again if you still need the leave.'
	String get withdrawBody => 'The request is cancelled. You can ask again if you still need the leave.';

	/// en: 'Request withdrawn.'
	String get withdrawnToast => 'Request withdrawn.';

	/// en: 'Open: the Academics Office is in touch'
	String get absenceOpen => 'Open: the Academics Office is in touch';

	/// en: 'No contact yet'
	String get absenceNoContact => 'No contact yet';

	/// en: 'Closed'
	String get absenceClosed => 'Closed';

	/// en: 'Documents received {date}'
	String get documentsOn => 'Documents received {date}';

	/// en: 'Couldn't load your leave'
	String get loadFailedTitle => 'Couldn\'t load your leave';

	/// en: 'Ask for leave'
	String get formTitle => 'Ask for leave';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: 'Reason'
	String get reason => 'Reason';

	/// en: 'Why you need the leave'
	String get reasonHint => 'Why you need the leave';

	/// en: 'Supporting document (optional)'
	String get document => 'Supporting document (optional)';

	/// en: 'Add a document'
	String get addDocument => 'Add a document';

	/// en: 'Remove'
	String get removeDocument => 'Remove';

	/// en: 'Send request'
	String get send => 'Send request';

	/// en: 'Request sent. The Dean or the Head of Academics decides.'
	String get sent => 'Request sent. The Dean or the Head of Academics decides.';

	/// en: 'Leave is asked for before the day, so it can start tomorrow at the earliest.'
	String get formNote => 'Leave is asked for before the day, so it can start tomorrow at the earliest.';

	/// en: 'Pick the dates.'
	String get pickDates => 'Pick the dates.';

	/// en: 'Leave can start tomorrow at the earliest.'
	String get tooSoon => 'Leave can start tomorrow at the earliest.';

	/// en: 'The leave has to end on or after the day it starts.'
	String get endBeforeStart => 'The leave has to end on or after the day it starts.';

	/// en: 'Say why the leave is needed.'
	String get reasonRequired => 'Say why the leave is needed.';

	/// en: 'Keep the reason under 255 characters.'
	String get reasonTooLong => 'Keep the reason under 255 characters.';

	/// en: 'The document must be under 5 MB.'
	String get documentTooLarge => 'The document must be under 5 MB.';

	/// en: 'Uninformed absence no. {n} this year'
	String get runningCount => 'Uninformed absence no. {n} this year';

	/// en: 'Sent {name} · {date}'
	String get documentSent => 'Sent {name} · {date}';

	/// en: 'Documents by {date}'
	String get documentsDue => 'Documents by {date}';

	/// en: 'Send documents'
	String get sendDocuments => 'Send documents';

	/// en: 'Asked by: {who}'
	String get askedBy => 'Asked by: {who}';
}

// Path: student.counselling
class Translations$student$counselling$en {
	Translations$student$counselling$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Counselling'
	String get title => 'Counselling';

	/// en: 'Counselling'
	String get row => 'Counselling';

	/// en: 'Your counsellor'
	String get yourCounsellor => 'Your counsellor';

	/// en: 'No counsellor assigned yet.'
	String get noCounsellor => 'No counsellor assigned yet.';

	/// en: 'Waiting for your answer'
	String get waiting => 'Waiting for your answer';

	/// en: 'If not: {consequence}'
	String get ifNot => 'If not: {consequence}';

	/// en: 'From your {type} session · {date}'
	String get fromSession => 'From your {type} session · {date}';

	/// en: 'From your {type} session on {topic} · {date}'
	String get fromSessionTopic => 'From your {type} session on {topic} · {date}';

	/// en: 'Due {date}'
	String get due => 'Due {date}';

	/// en: 'The time to answer has passed. Your counsellor will be in touch.'
	String get answerPassed => 'The time to answer has passed. Your counsellor will be in touch.';

	/// en: 'Answer by {date}'
	String get answerBy => 'Answer by {date}';

	/// en: 'Accept'
	String get accept => 'Accept';

	/// en: 'Reject'
	String get reject => 'Reject';

	/// en: 'Reject this commitment'
	String get rejectTitle => 'Reject this commitment';

	/// en: 'Reason (optional)'
	String get rejectLabel => 'Reason (optional)';

	/// en: 'Tell your counsellor why, if you like'
	String get rejectHint => 'Tell your counsellor why, if you like';

	/// en: 'Send'
	String get rejectSend => 'Send';

	/// en: 'Commitment accepted.'
	String get acceptedToast => 'Commitment accepted.';

	/// en: 'Commitment rejected. Your counsellor will be in touch.'
	String get rejectedToast => 'Commitment rejected. Your counsellor will be in touch.';

	/// en: 'Coming up'
	String get comingUp => 'Coming up';

	/// en: 'No sessions planned.'
	String get noUpcoming => 'No sessions planned.';

	/// en: 'Past sessions'
	String get past => 'Past sessions';

	/// en: 'No sessions yet.'
	String get noPast => 'No sessions yet.';

	/// en: 'Your commitments'
	String get commitments => 'Your commitments';

	/// en: 'You said: {reason}'
	String get rejectedBecause => 'You said: {reason}';

	/// en: '{type} · {topic}'
	String get sessionLine => '{type} · {topic}';

	/// en: '{time} · {place}'
	String get place => '{time} · {place}';

	/// en: 'Held {date}'
	String get heldOn => 'Held {date}';

	/// en: 'Couldn't load counselling'
	String get loadFailedTitle => 'Couldn\'t load counselling';
}

// Path: student.crp
class Translations$student$crp$en {
	Translations$student$crp$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Career Readiness'
	String get title => 'Career Readiness';

	/// en: 'Career Readiness Program'
	String get row => 'Career Readiness Program';

	/// en: 'My places'
	String get myPlaces => 'My places';

	/// en: 'You haven't joined a CRP yet.'
	String get noPlaces => 'You haven\'t joined a CRP yet.';

	/// en: 'CRP attendance is kept apart from your class attendance.'
	String get apart => 'CRP attendance is kept apart from your class attendance.';

	/// en: 'CRP attendance'
	String get crpPercent => 'CRP attendance';

	/// en: '(one) {Counts after 1 more class} (other) {Counts after {n} more classes}'
	String countsAfter({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Counts after 1 more class',
		other: 'Counts after {n} more classes',
	);

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String attendedOf({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{attended} of 1 class',
		other: '{attended} of {n} classes',
	);

	/// en: 'Fee {amount}'
	String get feeDue => 'Fee {amount}';

	/// en: 'Pay the challan by {date} to keep the seat'
	String get payBy => 'Pay the challan by {date} to keep the seat';

	/// en: 'Leave'
	String get leave => 'Leave';

	/// en: 'Only a CRP Head can take you off now: two classes have been held.'
	String get leaveClosed => 'Only a CRP Head can take you off now: two classes have been held.';

	/// en: 'Leave {crp}?'
	String get leaveTitle => 'Leave {crp}?';

	/// en: 'You can leave before the group's second class. Refunds follow the CRP's rules.'
	String get leaveBody => 'You can leave before the group\'s second class. Refunds follow the CRP\'s rules.';

	/// en: 'You left {crp}.'
	String get leftToast => 'You left {crp}.';

	/// en: 'Withdrawn by the CRP Head'
	String get withdrawn => 'Withdrawn by the CRP Head';

	/// en: 'Appeal by {date}'
	String get appealBy => 'Appeal by {date}';

	/// en: 'Appeal'
	String get appeal => 'Appeal';

	/// en: 'Appeal to the Head of Academics'
	String get appealTitle => 'Appeal to the Head of Academics';

	/// en: 'Why the withdrawal should be lifted'
	String get appealLabel => 'Why the withdrawal should be lifted';

	/// en: 'Explain what happened. Missed classes stay missed.'
	String get appealHint => 'Explain what happened. Missed classes stay missed.';

	/// en: 'Send appeal'
	String get appealSend => 'Send appeal';

	/// en: 'Write the grounds for the appeal.'
	String get appealRequired => 'Write the grounds for the appeal.';

	/// en: 'Appeal sent.'
	String get appealSent => 'Appeal sent.';

	/// en: 'Appeal with the Head of Academics'
	String get appealPending => 'Appeal with the Head of Academics';

	/// en: 'Appeal upheld'
	String get appealUpheld => 'Appeal upheld';

	/// en: 'Appeal not upheld'
	String get appealDismissed => 'Appeal not upheld';

	/// en: 'Open for sign-up'
	String get open => 'Open for sign-up';

	/// en: 'No CRPs open for sign-up.'
	String get noOpen => 'No CRPs open for sign-up.';

	/// en: 'Suits your subjects'
	String get suits => 'Suits your subjects';

	/// en: 'Starts {date}'
	String get startsOn => 'Starts {date}';

	/// en: 'Sign-up closes {date}'
	String get closesOn => 'Sign-up closes {date}';

	/// en: '(zero) {Full} (one) {1 seat left} (other) {{n} seats left}'
	String seatsLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'Full',
		one: '1 seat left',
		other: '{n} seats left',
	);

	/// en: 'Sign-up isn't open'
	String get notOpenYet => 'Sign-up isn\'t open';

	/// en: 'Checking your timetable…'
	String get checking => 'Checking your timetable…';

	/// en: 'No clash with your classes.'
	String get allowed => 'No clash with your classes.';

	/// en: 'The fee is {amount}. Your seat is held until you pay the challan.'
	String get joinFee => 'The fee is {amount}. Your seat is held until you pay the challan.';

	/// en: 'Join {group}'
	String get join => 'Join {group}';

	/// en: 'You joined {crp}. Pay the challan to keep your seat.'
	String get joinedToast => 'You joined {crp}. Pay the challan to keep your seat.';

	/// en: 'Try another group'
	String get tryAnother => 'Try another group';

	/// en: 'Couldn't load Career Readiness'
	String get loadFailedTitle => 'Couldn\'t load Career Readiness';
}

// Path: student.peer
class Translations$student$peer$en {
	Translations$student$peer$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Peer Learning'
	String get title => 'Peer Learning';

	/// en: 'Peer Learning'
	String get row => 'Peer Learning';

	/// en: 'Join a class'
	String get learnTab => 'Join a class';

	/// en: 'Tutor'
	String get tutorTab => 'Tutor';

	/// en: 'Classes run by other students in your subjects. They add to your lessons, never replace them.'
	String get learnIntro => 'Classes run by other students in your subjects. They add to your lessons, never replace them.';

	/// en: 'No Peer Learning classes in your subjects right now.'
	String get noClasses => 'No Peer Learning classes in your subjects right now.';

	/// en: '{subject} · with {tutor}'
	String get byTutor => '{subject} · with {tutor}';

	/// en: '{day}s, {time} · {from} – {to}'
	String get weekly => '{day}s, {time} · {from} – {to}';

	/// en: '{day} {from}, {time}'
	String get once => '{day} {from}, {time}';

	/// en: '{joined} of {capacity} joined'
	String get places => '{joined} of {capacity} joined';

	/// en: 'You joined'
	String get youJoined => 'You joined';

	/// en: 'Leave'
	String get leave => 'Leave';

	/// en: 'You left the class.'
	String get leftToast => 'You left the class.';

	/// en: 'Checking your timetable…'
	String get checking => 'Checking your timetable…';

	/// en: 'Nothing you must attend is at this time.'
	String get noClash => 'Nothing you must attend is at this time.';

	/// en: 'Join {title}'
	String get join => 'Join {title}';

	/// en: 'You joined {title}. It's in your timetable.'
	String get joinedToast => 'You joined {title}. It\'s in your timetable.';

	/// en: 'You can't tutor right now'
	String get blocked => 'You can\'t tutor right now';

	/// en: 'Help others in a subject you're strong in. Your subject teacher, the Academic Manager or the Head of Academics decides.'
	String get tutorIntro => 'Help others in a subject you\'re strong in. Your subject teacher, the Academic Manager or the Head of Academics decides.';

	/// en: 'Your tutor posts'
	String get yourPosts => 'Your tutor posts';

	/// en: 'No tutor posts yet.'
	String get noPosts => 'No tutor posts yet.';

	/// en: 'Accept'
	String get accept => 'Accept';

	/// en: 'Decline'
	String get decline => 'Decline';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Apply to tutor'
	String get apply => 'Apply to tutor';

	/// en: 'Apply to be a Peer Learning tutor'
	String get applyTitle => 'Apply to be a Peer Learning tutor';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Why you'd like to tutor it'
	String get note => 'Why you\'d like to tutor it';

	/// en: 'A line or two'
	String get noteHint => 'A line or two';

	/// en: 'Say in a line or two why you'd like to tutor this subject.'
	String get noteRequired => 'Say in a line or two why you\'d like to tutor this subject.';

	/// en: 'Send application'
	String get send => 'Send application';

	/// en: 'Application sent.'
	String get appliedToast => 'Application sent.';

	/// en: 'You're a tutor now. Set up your first class.'
	String get acceptedToast => 'You\'re a tutor now. Set up your first class.';

	/// en: 'Offer declined.'
	String get declinedToast => 'Offer declined.';

	/// en: 'Withdrawn.'
	String get withdrawnToast => 'Withdrawn.';

	/// en: 'Classes you run'
	String get yourClasses => 'Classes you run';

	/// en: 'No classes yet.'
	String get noYourClasses => 'No classes yet.';

	/// en: 'New class'
	String get newClass => 'New class';

	/// en: 'Who joined'
	String get rosterTitle => 'Who joined';

	/// en: 'Nobody has joined yet.'
	String get nobody => 'Nobody has joined yet.';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Cancel class'
	String get cancelClass => 'Cancel class';

	/// en: 'Cancel'
	String get cancelSession => 'Cancel';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Cancelled: {reason}'
	String get cancelledBecause => 'Cancelled: {reason}';

	/// en: 'Why is it cancelled?'
	String get reasonTitle => 'Why is it cancelled?';

	/// en: 'Reason'
	String get reasonLabel => 'Reason';

	/// en: 'Everyone who joined is told straight away.'
	String get reasonHint => 'Everyone who joined is told straight away.';

	/// en: 'Give a short reason.'
	String get reasonRequired => 'Give a short reason.';

	/// en: 'Cancel it'
	String get reasonSend => 'Cancel it';

	/// en: 'Edit {title}'
	String get editTitle => 'Edit {title}';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Class updated.'
	String get editedToast => 'Class updated.';

	/// en: 'Class cancelled; everyone who joined is told.'
	String get classCancelledToast => 'Class cancelled; everyone who joined is told.';

	/// en: 'Session cancelled; attendees told.'
	String get sessionCancelledToast => 'Session cancelled; attendees told.';

	/// en: 'New Peer Learning class'
	String get formTitle => 'New Peer Learning class';

	/// en: 'One teaching period, once or weekly. It can't clash with your own classes or assessments, and the room must be free.'
	String get formNote => 'One teaching period, once or weekly. It can\'t clash with your own classes or assessments, and the room must be free.';

	/// en: 'Title'
	String get classTitle => 'Title';

	/// en: 'What the class covers, e.g. Mechanics past papers'
	String get classTitleHint => 'What the class covers, e.g. Mechanics past papers';

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'Room'
	String get room => 'Room';

	/// en: '{room} · seats {n}'
	String get roomSeats => '{room} · seats {n}';

	/// en: 'First class'
	String get firstDate => 'First class';

	/// en: 'Weekly until (optional)'
	String get until => 'Weekly until (optional)';

	/// en: 'Places'
	String get capacity => 'Places';

	/// en: 'Create class'
	String get create => 'Create class';

	/// en: 'Class created.'
	String get createdToast => 'Class created.';

	/// en: 'Choose the subject.'
	String get pickSubject => 'Choose the subject.';

	/// en: 'Give the class a title.'
	String get needsTitle => 'Give the class a title.';

	/// en: 'Choose a period.'
	String get pickPeriod => 'Choose a period.';

	/// en: 'Choose a room.'
	String get pickRoom => 'Choose a room.';

	/// en: 'Pick a date from today on.'
	String get pickDate => 'Pick a date from today on.';

	/// en: 'The series ends on or after its first class.'
	String get endBeforeStart => 'The series ends on or after its first class.';

	/// en: 'Allow at least one student.'
	String get badCapacity => 'Allow at least one student.';

	/// en: 'More places than the room seats.'
	String get overRoom => 'More places than the room seats.';

	/// en: 'Couldn't load Peer Learning'
	String get loadFailedTitle => 'Couldn\'t load Peer Learning';
}

// Path: student.attendance
class Translations$student$attendance$en {
	Translations$student$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: 'Back'
	String get back => 'Back';

	/// en: '{requirement}% needed in every subject'
	String get required => '{requirement}% needed in every subject';

	/// en: '(one) {You can miss 1 class and stay at {threshold}% overall.} (other) {You can miss {n} classes in a row and stay at {threshold}% overall.}'
	String canMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 class and stay at {threshold}% overall.',
		other: 'You can miss {n} classes in a row and stay at {threshold}% overall.',
	);

	/// en: 'One more absence takes you below {threshold}% overall.'
	String get canMissNone => 'One more absence takes you below {threshold}% overall.';

	/// en: '(one) {{subject}: attend the next class to get back to {requirement}%.} (other) {{subject}: attend the next {n} classes to get back to {requirement}%.}'
	String recover({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{subject}: attend the next class to get back to {requirement}%.',
		other: '{subject}: attend the next {n} classes to get back to {requirement}%.',
	);

	/// en: '{subject} can no longer reach {requirement}% this year.'
	String get outOfReach => '{subject} can no longer reach {requirement}% this year.';

	/// en: '(one) {You can miss 1 more class and stay at {threshold}%.} (other) {You can miss {n} more classes in a row and stay at {threshold}%.}'
	String subjectCanMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 more class and stay at {threshold}%.',
		other: 'You can miss {n} more classes in a row and stay at {threshold}%.',
	);

	/// en: 'Don't miss the next class: one more absence takes it below {threshold}%.'
	String get subjectCanMissNone => 'Don\'t miss the next class: one more absence takes it below {threshold}%.';

	/// en: '(one) {Attend the next class to get back to {requirement}%.} (other) {Attend the next {n} classes to get back to {requirement}%.}'
	String subjectRecover({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Attend the next class to get back to {requirement}%.',
		other: 'Attend the next {n} classes to get back to {requirement}%.',
	);

	/// en: '{requirement}% can no longer be reached this year.'
	String get subjectOutOfReach => '{requirement}% can no longer be reached this year.';

	/// en: 'Best still possible: {percent}%'
	String get bestPossible => 'Best still possible: {percent}%';

	/// en: '(one) {1 class left this year} (other) {{n} classes left this year}'
	String remaining({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 class left this year',
		other: '{n} classes left this year',
	);

	/// en: '{attended} of {delivered}'
	String get attendedOf => '{attended} of {delivered}';

	/// en: 'can miss {n}'
	String get rowCanMiss => 'can miss {n}';

	/// en: 'attend the next {n}'
	String get rowRecover => 'attend the next {n}';

	/// en: 'Your subjects'
	String get subjectsTitle => 'Your subjects';

	/// en: '{subject}, {percent} percent'
	String get openSubject => '{subject}, {percent} percent';

	/// en: '{subject}, not counting yet'
	String get openSubjectPending => '{subject}, not counting yet';

	/// en: 'Support classes: {attended} of {delivered}'
	String get support => 'Support classes: {attended} of {delivered}';

	/// en: 'Peer Learning: {attended} of {delivered}'
	String get peer => 'Peer Learning: {attended} of {delivered}';

	/// en: 'At the gate today'
	String get gateTitle => 'At the gate today';

	/// en: 'In'
	String get gateIn => 'In';

	/// en: 'Out'
	String get gateOut => 'Out';

	/// en: 'No gate entry yet today.'
	String get gateNone => 'No gate entry yet today.';

	/// en: 'Not yet'
	String get gateNotOut => 'Not yet';

	/// en: 'Career Readiness'
	String get crpTitle => 'Career Readiness';

	/// en: 'Counted on its own, never in a subject's %. Below 85% you get an early warning; below 75% the CRP Head steps in.'
	String get crpNote => 'Counted on its own, never in a subject\'s %. Below 85% you get an early warning; below 75% the CRP Head steps in.';

	/// en: '(one) {Counts after 1 more class} (other) {Counts after {n} more classes}'
	String crpCounts({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Counts after 1 more class',
		other: 'Counts after {n} more classes',
	);

	/// en: 'Calendar'
	String get calendarTitle => 'Calendar';

	/// en: 'Previous month'
	String get previousMonth => 'Previous month';

	/// en: 'Next month'
	String get nextMonth => 'Next month';

	/// en: 'Holiday'
	String get dayHoliday => 'Holiday';

	/// en: 'No college'
	String get dayOff => 'No college';

	/// en: 'No classes marked.'
	String get dayNone => 'No classes marked.';

	/// en: 'Register still open: marks may change until the day is closed.'
	String get dayOpen => 'Register still open: marks may change until the day is closed.';

	/// en: '{day}, {state}'
	String get daySemantics => '{day}, {state}';

	/// en: '{day}'
	String get dayEmptySemantics => '{day}';

	/// en: 'Couldn't load this month.'
	String get loadMonthFailed => 'Couldn\'t load this month.';

	late final Translations$student$attendance$marks$en marks = Translations$student$attendance$marks$en._(_root);

	/// en: 'Leave · {dates}'
	String get excusedLeave => 'Leave · {dates}';

	/// en: 'Approved leave'
	String get excusedLeaveUnknown => 'Approved leave';

	/// en: '{department} — {reason}'
	String get excusedExemption => '{department} — {reason}';

	/// en: 'off campus'
	String get offCampus => 'off campus';

	/// en: 'See the request'
	String get viewLeave => 'See the request';

	/// en: 'Lates and bunks'
	String get latesTitle => 'Lates and bunks';

	/// en: 'Lates count together across your subjects; bunks count per subject. Lates don't lower your %.'
	String get latesNote => 'Lates count together across your subjects; bunks count per subject. Lates don\'t lower your %.';

	/// en: 'Lates, all subjects'
	String get latesAll => 'Lates, all subjects';

	/// en: 'Lates'
	String get colLates => 'Lates';

	/// en: 'Bunks'
	String get colBunks => 'Bunks';

	/// en: 'Step {level} on {date}: {action}'
	String get step => 'Step {level} on {date}: {action}';

	/// en: 'Uninformed absences: step {level} · {action}'
	String get absenceStep => 'Uninformed absences: step {level} · {action}';

	/// en: 'No step reached for uninformed absences.'
	String get noAbsences => 'No step reached for uninformed absences.';

	/// en: 'Suspension and probation'
	String get conductTitle => 'Suspension and probation';

	/// en: 'In force'
	String get inForce => 'In force';

	/// en: 'Lifted {date}'
	String get lifted => 'Lifted {date}';

	/// en: 'Since {date}'
	String get since => 'Since {date}';

	/// en: 'Leave'
	String get leaveTitle => 'Leave';

	/// en: 'Leave requests'
	String get leaveRow => 'Leave requests';

	/// en: 'Ask for leave before the day, or see what was decided.'
	String get leaveHint => 'Ask for leave before the day, or see what was decided.';

	/// en: 'Couldn't load your attendance'
	String get loadFailedTitle => 'Couldn\'t load your attendance';

	/// en: 'Week by week'
	String get trendTitle => 'Week by week';

	/// en: '{first}% in the week of {from}, {last}% in the week of {to}'
	String get trendSemantics => '{first}% in the week of {from}, {last}% in the week of {to}';

	/// en: 'Every class'
	String get everyClass => 'Every class';

	late final Translations$student$attendance$filter$en filter = Translations$student$attendance$filter$en._(_root);

	/// en: '{label} {n}'
	String get filterCount => '{label} {n}';

	/// en: 'Nothing here.'
	String get noMarks => 'Nothing here.';

	/// en: 'Not counted'
	String get notCounted => 'Not counted';

	/// en: 'Show all {n}'
	String get showAll => 'Show all {n}';

	/// en: 'Steps reached'
	String get stepsTitle => 'Steps reached';

	/// en: 'Couldn't load this subject'
	String get subjectLoadFailed => 'Couldn\'t load this subject';

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	/// en: 'Bunks in {subject}'
	String get bunksIn => 'Bunks in {subject}';

	/// en: 'Probation'
	String get probation => 'Probation';

	/// en: 'Probation in {subject}'
	String get probationIn => 'Probation in {subject}';

	/// en: '(one) {1 week} (other) {{n} weeks}'
	String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 week',
		other: '{n} weeks',
	);

	late final Translations$student$attendance$probationStatus$en probationStatus = Translations$student$attendance$probationStatus$en._(_root);

	/// en: 'Conditions'
	String get conditions => 'Conditions';

	/// en: 'Exit requirements'
	String get exitRequirements => 'Exit requirements';

	/// en: 'Letter'
	String get letter => 'Letter';

	/// en: 'probation-letter.pdf'
	String get letterFile => 'probation-letter.pdf';

	/// en: 'Suspended since {date}'
	String get suspendedSince => 'Suspended since {date}';

	/// en: 'Not admitted to classes or activities while in force; only the Academics Office may be visited. Lifted by: {who}.'
	String get suspensionInForce => 'Not admitted to classes or activities while in force; only the Academics Office may be visited. Lifted by: {who}.';

	/// en: 'Suspension {dates}'
	String get pastSuspension => 'Suspension {dates}';

	/// en: 'Appeals'
	String get appealsLink => 'Appeals';

	/// en: 'Notices sent'
	String get notices => 'Notices sent';

	/// en: 'Email to {who}'
	String get noticeTo => 'Email to {who}';

	/// en: 'you'
	String get noticeToStudent => 'you';

	/// en: 'parent ({name})'
	String get noticeToParent => 'parent ({name})';

	/// en: 'sent {date}'
	String get noticeSent => 'sent {date}';

	/// en: 'waiting to send'
	String get noticeQueued => 'waiting to send';

	/// en: 'no email address on file'
	String get noticeNoAddress => 'no email address on file';

	/// en: 'not delivered'
	String get noticeFailed => 'not delivered';

	/// en: 'Under {rule}'
	String get stepRule => 'Under {rule}';
}

// Path: student.homework
class Translations$student$homework$en {
	Translations$student$homework$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Homework'
	String get title => 'Homework';

	/// en: 'Homework'
	String get row => 'Homework';

	/// en: 'Back'
	String get back => 'Back';

	/// en: '(one) {piece to hand in} (other) {pieces to hand in}'
	String toHandIn({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'piece to hand in',
		other: 'pieces to hand in',
	);

	/// en: 'All handed in'
	String get allDone => 'All handed in';

	/// en: '(one) {1 overdue} (other) {{n} overdue}'
	String overdue({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 overdue',
		other: '{n} overdue',
	);

	/// en: 'Next: {title}'
	String get nextDue => 'Next: {title}';

	/// en: '{subject} · {when}'
	String get nextDueWhen => '{subject} · {when}';

	/// en: 'Nothing due ahead. New homework shows up here.'
	String get nothingNext => 'Nothing due ahead. New homework shows up here.';

	/// en: 'To do'
	String get tabToDo => 'To do';

	/// en: 'Handed in'
	String get tabHandedIn => 'Handed in';

	/// en: 'Marked'
	String get tabMarked => 'Marked';

	/// en: 'All subjects'
	String get allSubjects => 'All subjects';

	/// en: '{name} · {n}'
	String get subjectCount => '{name} · {n}';

	/// en: 'Overdue'
	String get groupOverdue => 'Overdue';

	/// en: 'Due this week'
	String get groupThisWeek => 'Due this week';

	/// en: 'Later'
	String get groupLater => 'Later';

	/// en: 'No deadline'
	String get groupNoDeadline => 'No deadline';

	/// en: 'Due {when}'
	String get dueOn => 'Due {when}';

	/// en: 'Was due {when}'
	String get wasDue => 'Was due {when}';

	/// en: 'No deadline'
	String get noDeadline => 'No deadline';

	/// en: 'today, {time}'
	String get today => 'today, {time}';

	/// en: 'tomorrow, {time}'
	String get tomorrow => 'tomorrow, {time}';

	/// en: '{day}, {time}'
	String get dayTime => '{day}, {time}';

	/// en: 'Handed in {when}'
	String get handedInOn => 'Handed in {when}';

	/// en: 'Handed in late · {when}'
	String get handedInLateOn => 'Handed in late · {when}';

	/// en: 'Marked {when}'
	String get markedOn => 'Marked {when}';

	/// en: 'Marked'
	String get marked => 'Marked';

	/// en: '{got}/{max}'
	String get score => '{got}/{max}';

	/// en: '{got} out of {max}'
	String get scoreSemantics => '{got} out of {max}';

	/// en: 'No homework yet'
	String get emptyTitle => 'No homework yet';

	/// en: 'Homework your teachers set for your subjects shows up here.'
	String get emptyBody => 'Homework your teachers set for your subjects shows up here.';

	/// en: 'Nothing here'
	String get emptyTab => 'Nothing here';

	/// en: 'Try another subject or tab.'
	String get emptyTabBody => 'Try another subject or tab.';

	/// en: 'Couldn't load homework'
	String get loadFailedTitle => 'Couldn\'t load homework';

	/// en: 'Couldn't refresh homework. Showing what was saved.'
	String get refreshFailed => 'Couldn\'t refresh homework. Showing what was saved.';

	/// en: 'To do'
	String get statusPending => 'To do';

	/// en: 'Handed in'
	String get statusSubmitted => 'Handed in';

	/// en: 'Handed in late'
	String get statusLate => 'Handed in late';

	/// en: 'Marked'
	String get statusGraded => 'Marked';

	/// en: 'Overdue'
	String get statusOverdue => 'Overdue';

	/// en: '{subject} · {teacher}'
	String get byTeacher => '{subject} · {teacher}';

	/// en: 'Set {date}'
	String get setOn => 'Set {date}';

	/// en: 'Due'
	String get dueLabel => 'Due';

	/// en: 'Marks'
	String get marksLabel => 'Marks';

	/// en: 'Out of {max}'
	String get outOf => 'Out of {max}';

	/// en: 'Not marked'
	String get notMarked => 'Not marked';

	/// en: 'Handed in'
	String get handedInLabel => 'Handed in';

	/// en: 'Instructions'
	String get instructions => 'Instructions';

	/// en: 'No instructions written.'
	String get noInstructions => 'No instructions written.';

	/// en: 'From your teacher'
	String get teacherFiles => 'From your teacher';

	/// en: 'Feedback from {teacher}'
	String get feedback => 'Feedback from {teacher}';

	/// en: 'Feedback from your teacher'
	String get feedbackNoTeacher => 'Feedback from your teacher';

	/// en: 'Your work'
	String get yourWork => 'Your work';

	/// en: 'Hand it in'
	String get handInTitle => 'Hand it in';

	/// en: 'Handing in again replaces the files you sent before.'
	String get replaceNote => 'Handing in again replaces the files you sent before.';

	/// en: 'Your answer'
	String get answerLabel => 'Your answer';

	/// en: 'Write your answer, or attach your work below.'
	String get answerHint => 'Write your answer, or attach your work below.';

	/// en: 'Sent'
	String get handedInFiles => 'Sent';

	/// en: 'Add a photo or file'
	String get addFile => 'Add a photo or file';

	/// en: 'Hand in'
	String get handIn => 'Hand in';

	/// en: 'Hand in again'
	String get handInAgain => 'Hand in again';

	/// en: 'Handed in.'
	String get handedInToast => 'Handed in.';

	/// en: 'Handed in late.'
	String get handedInLateToast => 'Handed in late.';

	/// en: 'Nothing handed in.'
	String get nothingHandedIn => 'Nothing handed in.';

	/// en: 'Marked work can't be handed in again.'
	String get markedNote => 'Marked work can\'t be handed in again.';

	/// en: 'Write an answer or attach a file.'
	String get problemEmpty => 'Write an answer or attach a file.';

	/// en: 'Up to 10 files at a time.'
	String get problemTooManyFiles => 'Up to 10 files at a time.';

	/// en: 'Each file must be under 10 MB.'
	String get problemFileTooLarge => 'Each file must be under 10 MB.';

	/// en: 'Couldn't open the file.'
	String get openFailed => 'Couldn\'t open the file.';

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'No questions yet. If something isn't clear, ask {teacher}. Classmates see the answer too.'
	String get questionsEmpty => 'No questions yet. If something isn\'t clear, ask {teacher}. Classmates see the answer too.';

	/// en: 'No questions yet. If something isn't clear, ask your teacher. Classmates see the answer too.'
	String get questionsEmptyNoTeacher => 'No questions yet. If something isn\'t clear, ask your teacher. Classmates see the answer too.';

	/// en: 'Ask a question'
	String get ask => 'Ask a question';

	/// en: 'Couldn't load the questions.'
	String get questionsFailed => 'Couldn\'t load the questions.';

	/// en: '(zero) {No replies yet} (one) {1 reply} (other) {{n} replies}'
	String replies({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'No replies yet',
		one: '1 reply',
		other: '{n} replies',
	);

	/// en: 'Yours'
	String get yours => 'Yours';

	/// en: 'Private'
	String get private => 'Private';

	/// en: 'New reply'
	String get unread => 'New reply';

	/// en: 'Waiting for teacher'
	String get qOpen => 'Waiting for teacher';

	/// en: 'Teacher replied'
	String get qAnswered => 'Teacher replied';

	/// en: 'Resolved'
	String get qResolved => 'Resolved';

	/// en: 'Closed'
	String get qClosed => 'Closed';

	/// en: '(one) {1 student has the same question} (other) {{n} students have the same question}'
	String sameQuestion({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student has the same question',
		other: '{n} students have the same question',
	);

	/// en: 'Guided Study and Distinction Track'
	String get guidedLink => 'Guided Study and Distinction Track';

	/// en: 'Homework'
	String get todayTitle => 'Homework';

	/// en: 'Nothing waiting to hand in.'
	String get todayNothing => 'Nothing waiting to hand in.';

	/// en: 'All homework'
	String get todayAll => 'All homework';

	/// en: '(one) {1 more to hand in} (other) {{n} more to hand in}'
	String todayMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 more to hand in',
		other: '{n} more to hand in',
	);

	/// en: '{n} KB'
	String get sizeKb => '{n} KB';

	/// en: '{n} MB'
	String get sizeMb => '{n} MB';

	/// en: 'Choose a file'
	String get pickDocument => 'Choose a file';
}

// Path: student.question
class Translations$student$question$en {
	Translations$student$question$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question'
	String get title => 'Question';

	/// en: 'Asked to {teacher}'
	String get askedTo => 'Asked to {teacher}';

	/// en: 'A student'
	String get aStudent => 'A student';

	/// en: 'You'
	String get you => 'You';

	/// en: 'Reply to your teacher'
	String get replyHint => 'Reply to your teacher';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'This is resolved'
	String get resolve => 'This is resolved';

	/// en: 'I'm still stuck: reopen'
	String get reopen => 'I\'m still stuck: reopen';

	/// en: 'I have the same question'
	String get follow => 'I have the same question';

	/// en: 'You have the same question'
	String get following => 'You have the same question';

	/// en: 'Only the student who asked can reply. Tap “I have the same question” to hear when the teacher answers.'
	String get peerNote => 'Only the student who asked can reply. Tap “I have the same question” to hear when the teacher answers.';

	/// en: 'The college closed this question. Ask a new one if you still need help.'
	String get closedNote => 'The college closed this question. Ask a new one if you still need help.';

	/// en: 'Marked resolved.'
	String get resolvedToast => 'Marked resolved.';

	/// en: 'Reopened. Your teacher will see it again.'
	String get reopenedToast => 'Reopened. Your teacher will see it again.';

	/// en: 'Couldn't load this question.'
	String get failedTitle => 'Couldn\'t load this question.';

	/// en: 'Ask about this homework'
	String get askTitle => 'Ask about this homework';

	/// en: 'Your question goes to {teacher}.'
	String get askTo => 'Your question goes to {teacher}.';

	/// en: 'Your question goes to the teacher who set it.'
	String get askToTeacher => 'Your question goes to the teacher who set it.';

	/// en: 'What's the problem?'
	String get whatsWrong => 'What\'s the problem?';

	/// en: 'I don't understand the instructions'
	String get catUnclear => 'I don\'t understand the instructions';

	/// en: 'It's too hard'
	String get catTooHard => 'It\'s too hard';

	/// en: 'I need more time'
	String get catMoreTime => 'I need more time';

	/// en: 'I don't have what's needed'
	String get catResource => 'I don\'t have what\'s needed';

	/// en: 'Something isn't working'
	String get catTechnical => 'Something isn\'t working';

	/// en: 'I was absent'
	String get catAbsent => 'I was absent';

	/// en: 'Something else'
	String get catOther => 'Something else';

	/// en: 'In one line'
	String get subjectLabel => 'In one line';

	/// en: 'Do we include question 10?'
	String get subjectHint => 'Do we include question 10?';

	/// en: 'Your question'
	String get messageLabel => 'Your question';

	/// en: 'Say what you tried and where you got stuck.'
	String get messageHint => 'Say what you tried and where you got stuck.';

	/// en: 'Only my teacher sees this'
	String get privateLabel => 'Only my teacher sees this';

	/// en: 'Otherwise classmates can read it and the answer, never with your name.'
	String get privateHint => 'Otherwise classmates can read it and the answer, never with your name.';

	/// en: 'Send question'
	String get sendQuestion => 'Send question';

	/// en: 'Question sent.'
	String get askedToast => 'Question sent.';

	/// en: 'Write the question in one line.'
	String get subjectRequired => 'Write the question in one line.';

	/// en: 'Use at least 10 characters.'
	String get subjectTooShort => 'Use at least 10 characters.';

	/// en: 'Say what you need help with.'
	String get messageRequired => 'Say what you need help with.';

	/// en: 'Use at least 10 characters.'
	String get messageTooShort => 'Use at least 10 characters.';
}

// Path: student.guided
class Translations$student$guided$en {
	Translations$student$guided$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Guided Study'
	String get title => 'Guided Study';

	/// en: 'Guided Study'
	String get row => 'Guided Study';

	/// en: 'Extra support in a subject whose running average is below 70% at a monthly review. It's on top of your regular classes, never instead of them, and ends at the review where your average is back at 70% or above.'
	String get intro => 'Extra support in a subject whose running average is below 70% at a monthly review. It\'s on top of your regular classes, never instead of them, and ends at the review where your average is back at 70% or above.';

	/// en: 'Your Guided Study'
	String get yours => 'Your Guided Study';

	/// en: 'You're not in Guided Study in any subject.'
	String get none => 'You\'re not in Guided Study in any subject.';

	/// en: 'Since {date}'
	String get since => 'Since {date}';

	/// en: 'Class'
	String get classLabel => 'Class';

	/// en: 'Every week'
	String get everyWeek => 'Every week';

	/// en: '{weekday}, {start}–{end}'
	String get slot => '{weekday}, {start}–{end}';

	/// en: 'Room'
	String get room => 'Room';

	/// en: 'Teacher Associate'
	String get ta => 'Teacher Associate';

	/// en: 'Peer tutor'
	String get peerTutor => 'Peer tutor';

	/// en: 'The Academics Office will tell you which class and when.'
	String get notAssigned => 'The Academics Office will tell you which class and when.';

	/// en: 'Guided Study classes are on your register like any other class.'
	String get registerNote => 'Guided Study classes are on your register like any other class.';

	/// en: 'Distinction Track'
	String get distinction => 'Distinction Track';

	/// en: 'Subjects at 90% or above at a monthly review.'
	String get distinctionIntro => 'Subjects at 90% or above at a monthly review.';

	/// en: 'No subject on the Distinction Track yet.'
	String get noDistinction => 'No subject on the Distinction Track yet.';

	/// en: 'Extension work'
	String get extensionWork => 'Extension work';

	/// en: 'Extension work will be set by the Head of Academics.'
	String get extensionPending => 'Extension work will be set by the Head of Academics.';

	/// en: 'Couldn't load Guided Study'
	String get loadFailedTitle => 'Couldn\'t load Guided Study';
}

// Path: student.records
class Translations$student$records$en {
	Translations$student$records$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your record'
	String get section => 'Your record';

	/// en: 'Overview'
	String get overviewRow => 'Overview';

	/// en: 'Programme, subjects, contact'
	String get overviewRowHint => 'Programme, subjects, contact';

	/// en: 'Subject changes'
	String get changesRow => 'Subject changes';

	/// en: 'Appeals'
	String get appealsRow => 'Appeals';

	/// en: '(one) {1 to appeal} (other) {{n} to appeal}'
	String toAppeal({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 to appeal',
		other: '{n} to appeal',
	);
}

// Path: student.overview
class Translations$student$overview$en {
	Translations$student$overview$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get title => 'Overview';

	/// en: 'Couldn't load your overview'
	String get loadFailedTitle => 'Couldn\'t load your overview';

	/// en: 'Student ID {id}'
	String get studentId => 'Student ID {id}';

	/// en: 'Your subjects'
	String get subjectsTitle => 'Your subjects';

	/// en: '(one) {1 subject} (other) {{n} subjects}'
	String subjectCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 subject',
		other: '{n} subjects',
	);

	/// en: 'You are not enrolled in any subject this year.'
	String get noSubjects => 'You are not enrolled in any subject this year.';

	/// en: 'Teacher: {name}'
	String get teacher => 'Teacher: {name}';

	/// en: 'Section: {name}'
	String get section => 'Section: {name}';

	/// en: 'Not placed in a section yet'
	String get noSection => 'Not placed in a section yet';

	/// en: 'Lab group: {name}'
	String get labGroup => 'Lab group: {name}';

	/// en: 'You carry between three and five subjects (Section 19). To add, drop or change one, or move to another teacher's section, ask during the window.'
	String get subjectsNote => 'You carry between three and five subjects (Section 19). To add, drop or change one, or move to another teacher\'s section, ask during the window.';

	/// en: 'Ask to change a subject or teacher'
	String get askChange => 'Ask to change a subject or teacher';

	/// en: 'Contact details'
	String get contactTitle => 'Contact details';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Mobile'
	String get phone => 'Mobile';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Emergency contact'
	String get emergency => 'Emergency contact';

	/// en: '{phone} ({relation})'
	String get emergencyWith => '{phone} ({relation})';

	/// en: 'Not given'
	String get notGiven => 'Not given';

	/// en: 'The rest of the portal is closed while this is in force; your overview stays here.'
	String get restrictedNote => 'The rest of the portal is closed while this is in force; your overview stays here.';

	/// en: 'Appeals'
	String get openAppeals => 'Appeals';

	/// en: 'Your overview'
	String get seeOverview => 'Your overview';

	/// en: 'Edit your details'
	String get editDetails => 'Edit your details';
}

// Path: student.appeals
class Translations$student$appeals$en {
	Translations$student$appeals$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appeals'
	String get title => 'Appeals';

	/// en: 'You may appeal a formal attendance flag, a probation or a suspension within three working days of being told of it. The Dean (or the Chief Executive Officer where the Dean made the decision) decides within five working days. The decision stays in force while the appeal is heard (Section 49.2).'
	String get intro => 'You may appeal a formal attendance flag, a probation or a suspension within three working days of being told of it. The Dean (or the Chief Executive Officer where the Dean made the decision) decides within five working days. The decision stays in force while the appeal is heard (Section 49.2).';

	/// en: 'A single late or bunk mark is not appealed. If you think a mark is wrong, tell the academic office: it is checked against the manual register (Section 15.5).'
	String get markNote => 'A single late or bunk mark is not appealed. If you think a mark is wrong, tell the academic office: it is checked against the manual register (Section 15.5).';

	/// en: 'Couldn't load your appeals'
	String get loadFailedTitle => 'Couldn\'t load your appeals';

	/// en: 'What you can appeal'
	String get canAppealTitle => 'What you can appeal';

	/// en: 'Nothing to appeal.'
	String get nothingToAppeal => 'Nothing to appeal.';

	/// en: 'To the {authority} by {date}'
	String get appealBy => 'To the {authority} by {date}';

	/// en: 'The three working days have passed. An appeal now is recorded but not heard.'
	String get outOfTime => 'The three working days have passed. An appeal now is recorded but not heard.';

	/// en: 'Appeal this'
	String get appealThis => 'Appeal this';

	/// en: 'Your appeals'
	String get yoursTitle => 'Your appeals';

	/// en: 'You have not appealed anything.'
	String get noAppeals => 'You have not appealed anything.';

	/// en: 'Filed {date}'
	String get filed => 'Filed {date}';

	/// en: 'Filed {date}, received by the academic office'
	String get filedByOffice => 'Filed {date}, received by the academic office';

	/// en: 'To the {authority}'
	String get toAuthority => 'To the {authority}';

	/// en: 'Decision by {date}'
	String get decisionBy => 'Decision by {date}';

	/// en: 'Decided {date}'
	String get decided => 'Decided {date}';

	/// en: 'The outcome has been emailed to you and your parents.'
	String get outcomeSent => 'The outcome has been emailed to you and your parents.';

	/// en: 'Your appeal'
	String get yourGrounds => 'Your appeal';

	/// en: 'Appeal'
	String get sheetTitle => 'Appeal';

	/// en: 'Your appeal, in writing'
	String get sheetLabel => 'Your appeal, in writing';

	/// en: 'Say which decision you are appealing and why. It is decided on the record.'
	String get sheetHint => 'Say which decision you are appealing and why. It is decided on the record.';

	/// en: 'File the appeal'
	String get send => 'File the appeal';

	/// en: 'Write the appeal: what is appealed and why.'
	String get groundsRequired => 'Write the appeal: what is appealed and why.';

	/// en: 'Filed. The {authority} decides by {date}.'
	String get filedToast => 'Filed. The {authority} decides by {date}.';

	/// en: 'Recorded. It was filed after the deadline, so it will not be heard.'
	String get recordedLate => 'Recorded. It was filed after the deadline, so it will not be heard.';

	late final Translations$student$appeals$status$en status = Translations$student$appeals$status$en._(_root);
}

// Path: student.changes
class Translations$student$changes$en {
	Translations$student$changes$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Subject changes'
	String get title => 'Subject changes';

	/// en: 'Ask to add, drop or change a subject, or to move to another teacher's section, during the window. Counselling meets you first; every decision is issued on the same date, to you and your parents (Sections 16–29).'
	String get intro => 'Ask to add, drop or change a subject, or to move to another teacher\'s section, during the window. Counselling meets you first; every decision is issued on the same date, to you and your parents (Sections 16–29).';

	/// en: 'Couldn't load your requests'
	String get loadFailedTitle => 'Couldn\'t load your requests';

	/// en: 'You are not enrolled this year.'
	String get notEnrolled => 'You are not enrolled this year.';

	/// en: 'The dates for this year's requests have not been announced yet.'
	String get noWindow => 'The dates for this year\'s requests have not been announced yet.';

	/// en: 'Window: {opens} to {closes}. Decisions on {decision}; you move on {effective}. Appeals to the Dean by {appealBy}.'
	String get window => 'Window: {opens} to {closes}. Decisions on {decision}; you move on {effective}. Appeals to the Dean by {appealBy}.';

	/// en: 'The window has closed: a change now needs an appointment with the Dean (Section 27).'
	String get late => 'The window has closed: a change now needs an appointment with the Dean (Section 27).';

	/// en: 'No request is accepted after the backstop date.'
	String get closed => 'No request is accepted after the backstop date.';

	/// en: 'You have a request in progress. Withdraw it to ask for something else: a request is decided as one (Section 19).'
	String get openRequest => 'You have a request in progress. Withdraw it to ask for something else: a request is decided as one (Section 19).';

	/// en: 'Make a request'
	String get newRequest => 'Make a request';

	/// en: 'Your requests'
	String get yoursTitle => 'Your requests';

	/// en: 'You have not made a request.'
	String get noRequests => 'You have not made a request.';

	/// en: 'Sent {date}'
	String get sent => 'Sent {date}';

	/// en: 'Raised by {who}'
	String get raisedBy => 'Raised by {who}';

	/// en: 'From {date}'
	String get effective => 'From {date}';

	/// en: 'From {date} in {group}'
	String get effectiveIn => 'From {date} in {group}';

	/// en: 'Issued under {rule}.'
	String get issuedUnder => 'Issued under {rule}.';

	/// en: 'Issued under {rule}. You stay on your current timetable.'
	String get refusedStay => 'Issued under {rule}. You stay on your current timetable.';

	/// en: 'Appeal filed {date}: {outcome}'
	String get appealFiled => 'Appeal filed {date}: {outcome}';

	/// en: 'with the Dean'
	String get appealWithDean => 'with the Dean';

	/// en: '{outcome}, placed'
	String get appealPlaced => '{outcome}, placed';

	/// en: '{outcome}, no place was free'
	String get appealNoPlace => '{outcome}, no place was free';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Withdraw this request?'
	String get withdrawTitle => 'Withdraw this request?';

	/// en: 'It stops here. You can make a new request while the window is open.'
	String get withdrawBody => 'It stops here. You can make a new request while the window is open.';

	/// en: 'Withdrawn.'
	String get withdrawnToast => 'Withdrawn.';

	/// en: 'Appeal to the Dean'
	String get appeal => 'Appeal to the Dean';

	/// en: 'Appeal to the Dean'
	String get appealTitle => 'Appeal to the Dean';

	/// en: 'Your appeal'
	String get appealLabel => 'Your appeal';

	/// en: 'Why the decision should be changed.'
	String get appealHint => 'Why the decision should be changed.';

	/// en: 'Write your appeal.'
	String get appealRequired => 'Write your appeal.';

	/// en: 'Appeal filed with the Dean.'
	String get appealSent => 'Appeal filed with the Dean.';

	/// en: 'Sent. Counselling will ask to see you.'
	String get sentToast => 'Sent. Counselling will ask to see you.';

	late final Translations$student$changes$form$en form = Translations$student$changes$form$en._(_root);
	late final Translations$student$changes$state$en state = Translations$student$changes$state$en._(_root);
}

// Path: student.profileEdit
class Translations$student$profileEdit$en {
	Translations$student$profileEdit$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your details'
	String get title => 'Your details';

	/// en: 'Keep your name and contact details up to date. The college uses your mobile and emergency contact to reach you and your family.'
	String get intro => 'Keep your name and contact details up to date. The college uses your mobile and emergency contact to reach you and your family.';

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Display name'
	String get fullName => 'Display name';

	/// en: 'Login email'
	String get email => 'Login email';

	/// en: 'Mobile'
	String get phone => 'Mobile';

	/// en: '03XX XXXXXXX'
	String get phoneHint => '03XX XXXXXXX';

	/// en: 'Emergency contact'
	String get emergencyContact => 'Emergency contact';

	/// en: 'Emergency contact relation'
	String get emergencyRelation => 'Emergency contact relation';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Save changes'
	String get save => 'Save changes';

	/// en: 'Your details are saved.'
	String get saved => 'Your details are saved.';

	/// en: 'Required.'
	String get required => 'Required.';

	/// en: 'Enter a valid Pakistan mobile number (03XX XXXXXXX).'
	String get phoneInvalid => 'Enter a valid Pakistan mobile number (03XX XXXXXXX).';

	/// en: 'Enter the full mobile number (03XX XXXXXXX).'
	String get phoneIncomplete => 'Enter the full mobile number (03XX XXXXXXX).';
}

// Path: student.appealReminder
class Translations$student$appealReminder$en {
	Translations$student$appealReminder$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You can still appeal until {date}'
	String get title => 'You can still appeal until {date}';

	/// en: '(one) {And 1 more decision.} (other) {And {n} more decisions.}'
	String more({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'And 1 more decision.',
		other: 'And {n} more decisions.',
	);

	/// en: 'Open Appeals'
	String get open => 'Open Appeals';
}

// Path: student.discipline
class Translations$student$discipline$en {
	Translations$student$discipline$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Discipline'
	String get row => 'Discipline';

	/// en: 'Discipline'
	String get title => 'Discipline';

	/// en: 'The records on your file that the college shares with you and your parents. They are read-only.'
	String get intro => 'The records on your file that the college shares with you and your parents. They are read-only.';

	/// en: 'Couldn't load your discipline records'
	String get loadFailedTitle => 'Couldn\'t load your discipline records';

	/// en: 'Discipline isn't available'
	String get offTitle => 'Discipline isn\'t available';

	/// en: 'The college has switched this part of the portal off for now.'
	String get offMessage => 'The college has switched this part of the portal off for now.';

	/// en: 'Nothing on your file'
	String get emptyTitle => 'Nothing on your file';

	/// en: 'You have no discipline records. Keep it that way.'
	String get emptyMessage => 'You have no discipline records. Keep it that way.';

	/// en: 'Records'
	String get recordsTitle => 'Records';

	/// en: '(one) {record} (other) {records}'
	String recordsLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'record',
		other: 'records',
	);

	/// en: 'open'
	String get openLabel => 'open';

	/// en: '(one) {demerit point} (other) {demerit points}'
	String pointsLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'demerit point',
		other: 'demerit points',
	);

	/// en: 'Demerit points are advisory; on their own they lead to nothing automatically.'
	String get pointsNote => 'Demerit points are advisory; on their own they lead to nothing automatically.';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Resolved'
	String get resolved => 'Resolved';

	/// en: 'Minor'
	String get sevMinor => 'Minor';

	/// en: 'Moderate'
	String get sevModerate => 'Moderate';

	/// en: 'Major'
	String get sevMajor => 'Major';

	/// en: 'Severe'
	String get sevSevere => 'Severe';

	/// en: 'Behaviour'
	String get catBehavior => 'Behaviour';

	/// en: 'Academic dishonesty'
	String get catDishonesty => 'Academic dishonesty';

	/// en: 'Bullying or harassment'
	String get catBullying => 'Bullying or harassment';

	/// en: 'Property damage'
	String get catProperty => 'Property damage';

	/// en: 'Attendance or punctuality'
	String get catAttendance => 'Attendance or punctuality';

	/// en: 'Dress code'
	String get catDressCode => 'Dress code';

	/// en: 'Other'
	String get catOther => 'Other';

	/// en: 'What happened'
	String get whatHappened => 'What happened';

	/// en: 'No description was written.'
	String get noDescription => 'No description was written.';

	/// en: 'Action taken'
	String get actionTaken => 'Action taken';

	/// en: 'Nothing yet: this record is still open.'
	String get noAction => 'Nothing yet: this record is still open.';

	/// en: 'Details'
	String get detailsTitle => 'Details';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Demerit points'
	String get points => 'Demerit points';

	/// en: '(zero) {None} (one) {1 point} (other) {{n} points}'
	String pointsValue({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'None',
		one: '1 point',
		other: '{n} points',
	);

	/// en: 'Reported by'
	String get reportedBy => 'Reported by';

	/// en: 'Resolved by'
	String get resolvedBy => 'Resolved by';

	/// en: '{name}, {date}'
	String get resolvedByOn => '{name}, {date}';

	/// en: 'If you think a record is wrong, speak to your Head of Year or the Academics Office.'
	String get questionsNote => 'If you think a record is wrong, speak to your Head of Year or the Academics Office.';
}

// Path: student.library
class Translations$student$library$en {
	Translations$student$library$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Library'
	String get row => 'Library';

	/// en: 'Library'
	String get title => 'Library';

	/// en: 'My loans'
	String get loansTab => 'My loans';

	/// en: 'Catalogue'
	String get catalogTab => 'Catalogue';

	/// en: 'Couldn't load your loans'
	String get loadFailedTitle => 'Couldn\'t load your loans';

	/// en: 'The library isn't available'
	String get offTitle => 'The library isn\'t available';

	/// en: 'The college has switched the library off for now.'
	String get offMessage => 'The college has switched the library off for now.';

	/// en: 'On loan'
	String get onLoanTitle => 'On loan';

	/// en: 'You have no books out.'
	String get noLoans => 'You have no books out.';

	/// en: '(one) {1 book} (other) {{n} books}'
	String onLoanCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 book',
		other: '{n} books',
	);

	/// en: '(one) {1 book is overdue} (other) {{n} books are overdue}'
	String overdueTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 book is overdue',
		other: '{n} books are overdue',
	);

	/// en: '(one) {Return it to the library desk as soon as you can; a late fine may apply.} (other) {Return them to the library desk as soon as you can; late fines may apply.}'
	String overdueHint({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Return it to the library desk as soon as you can; a late fine may apply.',
		other: 'Return them to the library desk as soon as you can; late fines may apply.',
	);

	/// en: 'Library fines owed'
	String get finesOwed => 'Library fines owed';

	/// en: 'Due today'
	String get dueToday => 'Due today';

	/// en: 'Due tomorrow'
	String get dueTomorrow => 'Due tomorrow';

	/// en: '(one) {Due in 1 day} (other) {Due in {n} days}'
	String dueIn({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Due in 1 day',
		other: 'Due in {n} days',
	);

	/// en: '(one) {Overdue by 1 day} (other) {Overdue by {n} days}'
	String overdueBy({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overdue by 1 day',
		other: 'Overdue by {n} days',
	);

	/// en: 'Due {date}'
	String get dueOn => 'Due {date}';

	/// en: 'Fine {amount}, unpaid'
	String get fine => 'Fine {amount}, unpaid';

	/// en: 'Fine {amount}, paid'
	String get finePaid => 'Fine {amount}, paid';

	/// en: 'Returned'
	String get returnedTitle => 'Returned';

	/// en: 'Returned {date}'
	String get returnedOn => 'Returned {date}';

	/// en: 'Returned late, {date}'
	String get returnedLate => 'Returned late, {date}';

	/// en: 'Loans are renewed and returned at the library desk.'
	String get loansNote => 'Loans are renewed and returned at the library desk.';

	/// en: 'Search title, author or shelf mark'
	String get searchHint => 'Search title, author or shelf mark';

	/// en: 'The catalogue'
	String get catalogTitle => 'The catalogue';

	/// en: 'Results for “{query}”'
	String get resultsFor => 'Results for “{query}”';

	/// en: 'The catalogue is empty.'
	String get catalogEmpty => 'The catalogue is empty.';

	/// en: 'No books match your search.'
	String get noMatches => 'No books match your search.';

	/// en: '(one) {1 title} (other) {{n} titles}'
	String titles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 title',
		other: '{n} titles',
	);

	/// en: '{n} of {total} on the shelf'
	String get available => '{n} of {total} on the shelf';

	/// en: 'All copies out'
	String get allOut => 'All copies out';

	/// en: '(one) {Show 1 more} (other) {Show {n} more}'
	String showMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Show 1 more',
		other: 'Show {n} more',
	);

	/// en: 'Couldn't load the catalogue'
	String get catalogFailed => 'Couldn\'t load the catalogue';
}

// Path: parent.ward
class Translations$parent$ward$en {
	Translations$parent$ward$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Switch child'
	String get switchHint => 'Switch child';

	/// en: 'Show a child'
	String get chooseTitle => 'Show a child';

	/// en: 'Every screen follows the child you pick.'
	String get chooseMessage => 'Every screen follows the child you pick.';

	/// en: '{program} · {year}'
	String get caption => '{program} · {year}';

	/// en: 'Left college · read only'
	String get leftCaption => 'Left college · read only';

	/// en: '{name} (left college)'
	String get leftOption => '{name} (left college)';

	/// en: 'No children to show'
	String get noneTitle => 'No children to show';

	/// en: 'Your account isn't linked to a student you have custody of, or their records have closed. If that's wrong, write to the Academics Office at {email}.'
	String get noneBody => 'Your account isn\'t linked to a student you have custody of, or their records have closed. If that\'s wrong, write to the Academics Office at {email}.';

	/// en: 'Couldn't load your children'
	String get loadFailedTitle => 'Couldn\'t load your children';

	/// en: 'These records have closed'
	String get closedTitle => 'These records have closed';

	/// en: 'A child's records stay open for 90 days after they leave college. Pull down to refresh your children.'
	String get closedBody => 'A child\'s records stay open for 90 days after they leave college. Pull down to refresh your children.';

	/// en: '{name} has left the college'
	String get readOnlyTitle => '{name} has left the college';

	/// en: 'Their records stay readable for 90 days after leaving. Leave, documents and appeals can no longer be sent.'
	String get readOnlyBody => 'Their records stay readable for 90 days after leaving. Leave, documents and appeals can no longer be sent.';
}

// Path: parent.today
class Translations$parent$today$en {
	Translations$parent$today$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get title => 'Today';

	/// en: 'Couldn't load today'
	String get loadFailedTitle => 'Couldn\'t load today';

	/// en: 'Couldn't refresh. Showing what we had.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what we had.';

	/// en: 'Attendance shows once this year's classes begin.'
	String get noStanding => 'Attendance shows once this year\'s classes begin.';

	/// en: 'Suspended'
	String get suspended => 'Suspended';

	/// en: 'On probation'
	String get onProbation => 'On probation';

	/// en: 'Rule'
	String get ruleLabel => 'Rule';

	/// en: 'Since'
	String get sinceLabel => 'Since';

	/// en: 'Until'
	String get untilLabel => 'Until';

	/// en: 'Lifted when'
	String get liftLabel => 'Lifted when';

	/// en: 'To come off probation'
	String get exitLabel => 'To come off probation';

	/// en: 'Conditions'
	String get conditionsLabel => 'Conditions';

	/// en: 'Referred to the Dean'
	String get referred => 'Referred to the Dean';

	/// en: 'Needs you'
	String get needsYou => 'Needs you';

	/// en: 'Absent on {date}'
	String get docsDueTitle => 'Absent on {date}';

	/// en: 'Send a medical note or other documents by {due}, or it stays an uninformed absence.'
	String get docsDueBody => 'Send a medical note or other documents by {due}, or it stays an uninformed absence.';

	/// en: 'Send a medical note or other documents within 2 working days, or it stays an uninformed absence.'
	String get docsDueNoDate => 'Send a medical note or other documents within 2 working days, or it stays an uninformed absence.';

	/// en: '{kind}'
	String get meetingTitle => '{kind}';

	/// en: '{when} · {purpose}'
	String get meetingWhen => '{when} · {purpose}';

	/// en: 'To be arranged · {purpose}'
	String get meetingToSchedule => 'To be arranged · {purpose}';

	/// en: 'A signed undertaking is needed at this meeting.'
	String get undertaking => 'A signed undertaking is needed at this meeting.';

	/// en: 'Leave for {dates}'
	String get leaveWaitingTitle => 'Leave for {dates}';

	/// en: 'Waiting for the college's decision.'
	String get leaveWaitingBody => 'Waiting for the college\'s decision.';

	/// en: 'The day'
	String get dayTitle => 'The day';

	/// en: 'In'
	String get gateIn => 'In';

	/// en: 'Out'
	String get gateOut => 'Out';

	/// en: 'Not at the gate yet today'
	String get gateNone => 'Not at the gate yet today';

	/// en: 'Still in college'
	String get gateNoneOut => 'Still in college';

	/// en: 'Came in at {inAt}. {out}'
	String get gateSemantics => 'Came in at {inAt}. {out}';

	/// en: 'Went out at {time}.'
	String get wentOut => 'Went out at {time}.';

	/// en: 'Not out yet.'
	String get notOut => 'Not out yet.';

	/// en: 'On a college trip'
	String get onTrip => 'On a college trip';

	/// en: '{department} · {category}'
	String get tripLine => '{department} · {category}';

	/// en: '{from}–{to}'
	String get tripTimes => '{from}–{to}';

	/// en: 'Back at {time}'
	String get tripReleased => 'Back at {time}';

	/// en: 'College trips coming up'
	String get tripsComing => 'College trips coming up';

	/// en: 'This week's timetable'
	String get weekLink => 'This week\'s timetable';

	/// en: 'Steps the college has taken'
	String get stepsTitle => 'Steps the college has taken';

	/// en: 'No steps this year. The college writes to you at each one.'
	String get stepsEmpty => 'No steps this year. The college writes to you at each one.';

	/// en: 'All steps'
	String get stepsAll => 'All steps';

	/// en: 'Overall attendance'
	String get stepOverall => 'Overall attendance';

	/// en: 'Lifted'
	String get stepLifted => 'Lifted';

	/// en: 'Recovering'
	String get stepRecovering => 'Recovering';

	/// en: '{subject} is below {requirement}%. {name} needs every class from now on to recover.'
	String get belowHint => '{subject} is below {requirement}%. {name} needs every class from now on to recover.';

	/// en: 'One more {subject} absence takes {name} below {threshold}%.'
	String get canMissNone => 'One more {subject} absence takes {name} below {threshold}%.';

	/// en: '(one) {{name} can miss 1 more {subject} class and stay at {threshold}% or above.} (other) {{name} can miss {n} more {subject} classes and stay at {threshold}% or above.}'
	String canMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{name} can miss 1 more {subject} class and stay at {threshold}% or above.',
		other: '{name} can miss {n} more {subject} classes and stay at {threshold}% or above.',
	);
}

// Path: parent.attendance
class Translations$parent$attendance$en {
	Translations$parent$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: 'Overall attendance'
	String get overall => 'Overall attendance';

	/// en: 'Couldn't load attendance'
	String get loadFailedTitle => 'Couldn\'t load attendance';

	/// en: 'Couldn't refresh attendance. Showing what we had.'
	String get refreshFailed => 'Couldn\'t refresh attendance. Showing what we had.';

	/// en: '(one) {{name} can miss 1 class and stay at {threshold}% overall.} (other) {{name} can miss {n} classes in a row and stay at {threshold}% overall.}'
	String canMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{name} can miss 1 class and stay at {threshold}% overall.',
		other: '{name} can miss {n} classes in a row and stay at {threshold}% overall.',
	);

	/// en: 'One more absence takes {name} below {threshold}% overall.'
	String get canMissNone => 'One more absence takes {name} below {threshold}% overall.';

	/// en: '(one) {{name} can miss 1 more class and stay at {threshold}%.} (other) {{name} can miss {n} more classes in a row and stay at {threshold}%.}'
	String subjectCanMiss({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{name} can miss 1 more class and stay at {threshold}%.',
		other: '{name} can miss {n} more classes in a row and stay at {threshold}%.',
	);

	/// en: 'One more absence takes {name} below {threshold}% in this subject.'
	String get subjectCanMissNone => 'One more absence takes {name} below {threshold}% in this subject.';

	/// en: 'Subjects'
	String get subjectsTitle => 'Subjects';

	/// en: 'Leave & absences'
	String get leaveTitle => 'Leave & absences';

	/// en: 'Ask for leave for {name}, or send documents for an absence.'
	String get leaveHint => 'Ask for leave for {name}, or send documents for an absence.';

	/// en: 'See past leave and absences.'
	String get leaveHintReadOnly => 'See past leave and absences.';
}

// Path: parent.leave
class Translations$parent$leave$en {
	Translations$parent$leave$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave & absences'
	String get title => 'Leave & absences';

	/// en: 'Why {name} needs the leave'
	String get reasonHint => 'Why {name} needs the leave';

	/// en: 'Documents sent. The Academics Office will decide.'
	String get docsSent => 'Documents sent. The Academics Office will decide.';

	/// en: 'Couldn't send the document.'
	String get docsFailed => 'Couldn\'t send the document.';
}

// Path: parent.records
class Translations$parent$records$en {
	Translations$parent$records$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Meetings'
	String get meetingsTitle => 'Meetings';

	/// en: 'Couldn't load meetings'
	String get meetingsFailed => 'Couldn\'t load meetings';

	/// en: 'Coming up'
	String get meetingsComing => 'Coming up';

	/// en: 'Earlier'
	String get meetingsPast => 'Earlier';

	/// en: 'No meetings with the family this year.'
	String get meetingsNone => 'No meetings with the family this year.';

	/// en: 'Nothing arranged.'
	String get meetingsNoneComing => 'Nothing arranged.';

	/// en: 'The Academics Office will be in touch with a time.'
	String get toArrange => 'The Academics Office will be in touch with a time.';

	/// en: 'Held {date}'
	String get heldOn => 'Held {date}';

	/// en: 'Undertaking signed'
	String get undertakingSigned => 'Undertaking signed';

	/// en: 'Undertaking to sign at the meeting'
	String get undertakingNeeded => 'Undertaking to sign at the meeting';

	/// en: 'Steps taken'
	String get stepsTitle => 'Steps taken';

	/// en: 'Couldn't load the steps'
	String get stepsFailed => 'Couldn\'t load the steps';

	/// en: 'Appeals'
	String get appealsTitle => 'Appeals';

	/// en: 'Couldn't load appeals'
	String get appealsFailed => 'Couldn\'t load appeals';

	/// en: 'No appeals filed.'
	String get appealsNone => 'No appeals filed.';

	/// en: 'Appeals are filed by the student. You see where each one stands and its outcome.'
	String get appealsNote => 'Appeals are filed by the student. You see where each one stands and its outcome.';

	/// en: 'Filed {date} · to the {authority}'
	String get filedOn => 'Filed {date} · to the {authority}';

	/// en: 'Decision due {date}'
	String get decisionBy => 'Decision due {date}';

	/// en: 'Decided {date}'
	String get decidedOn => 'Decided {date}';

	/// en: 'Subject changes'
	String get changesTitle => 'Subject changes';

	/// en: 'Couldn't load subject changes'
	String get changesFailed => 'Couldn\'t load subject changes';

	/// en: 'No subject or teacher change requests.'
	String get changesNone => 'No subject or teacher change requests.';

	/// en: 'Requests are made by the student. You see where each stands and the outcome with its rule; the college copies you on every decision.'
	String get changesNote => 'Requests are made by the student. You see where each stands and the outcome with its rule; the college copies you on every decision.';

	/// en: 'Asked {date}'
	String get submittedOn => 'Asked {date}';

	/// en: 'From {date}'
	String get effectiveOn => 'From {date}';

	/// en: 'Withdrawn {date}'
	String get withdrawnOn => 'Withdrawn {date}';

	/// en: 'Appeal: {outcome}'
	String get appealOutcome => 'Appeal: {outcome}';

	/// en: 'In progress'
	String get inProgress => 'In progress';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Refused'
	String get refused => 'Refused';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';

	/// en: 'Homework'
	String get homeworkTitle => 'Homework';

	/// en: 'Couldn't load homework'
	String get homeworkFailed => 'Couldn\'t load homework';

	/// en: 'No homework set.'
	String get homeworkNone => 'No homework set.';

	/// en: 'Due {date}'
	String get homeworkDue => 'Due {date}';

	/// en: 'No deadline'
	String get homeworkNoDue => 'No deadline';

	/// en: '{got} / {max}'
	String get homeworkMarks => '{got} / {max}';

	/// en: 'To hand in'
	String get homeworkPending => 'To hand in';

	/// en: 'Handed in'
	String get homeworkSubmitted => 'Handed in';

	/// en: 'Late'
	String get homeworkLate => 'Late';

	/// en: 'Marked'
	String get homeworkGraded => 'Marked';

	/// en: 'Returned'
	String get homeworkReturned => 'Returned';

	/// en: 'Overdue'
	String get homeworkOverdue => 'Overdue';

	/// en: 'Still to hand in'
	String get homeworkComing => 'Still to hand in';

	/// en: 'Handed in and marked'
	String get homeworkDone => 'Handed in and marked';

	/// en: 'Exam timetable'
	String get examsTitle => 'Exam timetable';

	/// en: 'Couldn't load the exam timetable'
	String get examsFailed => 'Couldn\'t load the exam timetable';

	/// en: 'No exam timetable published yet.'
	String get examsNone => 'No exam timetable published yet.';

	/// en: '{from}–{to}'
	String get examTime => '{from}–{to}';

	/// en: 'Room {room}'
	String get examRoom => 'Room {room}';

	/// en: 'In the usual lesson'
	String get examInLesson => 'In the usual lesson';

	/// en: '{n} min'
	String get examMinutes => '{n} min';

	/// en: 'More about studies'
	String get studiesSection => 'More about studies';

	/// en: 'Homework'
	String get homeworkRow => 'Homework';

	/// en: 'Exam timetable'
	String get examsRow => 'Exam timetable';

	/// en: 'Appeals'
	String get appealsRow => 'Appeals';

	/// en: 'Subject changes'
	String get changesRow => 'Subject changes';

	/// en: 'Meetings'
	String get meetingsRow => 'Meetings';

	/// en: 'Steps taken'
	String get stepsRow => 'Steps taken';

	/// en: 'Timetable'
	String get timetableRow => 'Timetable';

	/// en: 'Results'
	String get resultsTitle => 'Results';

	/// en: '{name}'s week'
	String get weekTitle => '{name}\'s week';

	/// en: 'Back'
	String get back => 'Back';
}

// Path: parent.college
class Translations$parent$college$en {
	Translations$parent$college$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Career Readiness'
	String get crpTitle => 'Career Readiness';

	/// en: 'Couldn't load Career Readiness'
	String get crpFailed => 'Couldn\'t load Career Readiness';

	/// en: '{name} isn't in a Career Readiness programme.'
	String get crpNone => '{name} isn\'t in a Career Readiness programme.';

	/// en: 'The CRP Head has blocked {name} from joining a programme for now.'
	String get crpBlocked => 'The CRP Head has blocked {name} from joining a programme for now.';

	/// en: 'Why the withdrawal should be reconsidered'
	String get crpAppealHint => 'Why the withdrawal should be reconsidered';

	/// en: 'Appeal sent to the CRP Head.'
	String get crpAppealSent => 'Appeal sent to the CRP Head.';

	/// en: 'Fee challans'
	String get challansTitle => 'Fee challans';

	/// en: 'Couldn't load the challans'
	String get challansFailed => 'Couldn\'t load the challans';

	/// en: 'No printed challans for {name}.'
	String get challansNone => 'No printed challans for {name}.';

	/// en: 'Due {date}'
	String get challanDue => 'Due {date}';

	/// en: 'PKR {amount}'
	String get challanAmount => 'PKR {amount}';

	/// en: 'Not printed yet'
	String get challanNoPdf => 'Not printed yet';

	/// en: 'Open the challan for {voucher}'
	String get challanOpen => 'Open the challan for {voucher}';

	/// en: 'challan-{voucher}.pdf'
	String get challanFile => 'challan-{voucher}.pdf';

	/// en: 'Notice board'
	String get noticesTitle => 'Notice board';

	/// en: 'Couldn't load the notice board'
	String get noticesFailed => 'Couldn\'t load the notice board';

	/// en: 'No notices.'
	String get noticesNone => 'No notices.';

	/// en: 'Urgent'
	String get noticeUrgent => 'Urgent';

	/// en: 'Important'
	String get noticeHigh => 'Important';

	/// en: 'Show more'
	String get noticeMore => 'Show more';

	/// en: 'Contact the college'
	String get contactTitle => 'Contact the college';

	/// en: 'Everything for the family goes to the Office of the Head of Academics: questions, meetings, a change of contact details, or anything about {name}.'
	String get contactLead => 'Everything for the family goes to the Office of the Head of Academics: questions, meetings, a change of contact details, or anything about {name}.';

	/// en: 'Email the Academics Office'
	String get contactEmail => 'Email the Academics Office';

	/// en: 'Leave or an absence'
	String get contactLeave => 'Leave or an absence';

	/// en: 'Ask for leave or send documents here in the app.'
	String get contactLeaveHint => 'Ask for leave or send documents here in the app.';

	/// en: 'Meetings'
	String get contactMeetings => 'Meetings';

	/// en: 'The office arranges parent meetings and tells you the time.'
	String get contactMeetingsHint => 'The office arranges parent meetings and tells you the time.';

	/// en: 'Fees'
	String get contactFees => 'Fees';

	/// en: 'Bills and bank challans; pay at the bank.'
	String get contactFeesHint => 'Bills and bank challans; pay at the bank.';

	/// en: 'Help with the app'
	String get contactHelp => 'Help with the app';

	/// en: 'Sign-in or technical trouble: the helpdesk.'
	String get contactHelpHint => 'Sign-in or technical trouble: the helpdesk.';

	/// en: 'Parents don't message teachers directly; the Academics Office passes things on.'
	String get contactTeachers => 'Parents don\'t message teachers directly; the Academics Office passes things on.';

	/// en: 'About {name}'
	String get childTitle => 'About {name}';

	/// en: 'Couldn't load {name}'s details'
	String get childFailed => 'Couldn\'t load {name}\'s details';

	/// en: 'Student ID'
	String get studentId => 'Student ID';

	/// en: 'Programme'
	String get programme => 'Programme';

	/// en: 'Year'
	String get year => 'Year';

	/// en: 'Campus'
	String get campus => 'Campus';

	/// en: 'Subjects this year'
	String get subjects => 'Subjects this year';

	/// en: '{section}'
	String get teacherGroup => '{section}';

	/// en: 'Places'
	String get crpPlaces => 'Places';
}

// Path: parent.me
class Translations$parent$me$en {
	Translations$parent$me$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About {name}'
	String get about => 'About {name}';

	/// en: '{name}'
	String get wardSection => '{name}';

	/// en: 'Career Readiness'
	String get crpRow => 'Career Readiness';

	/// en: 'Fee challans'
	String get challansRow => 'Fee challans';

	/// en: 'Fees'
	String get moneySection => 'Fees';

	/// en: 'Fees and bills'
	String get feesRow => 'Fees and bills';

	/// en: 'Every child's bills in one ledger'
	String get feesHint => 'Every child\'s bills in one ledger';

	/// en: 'College'
	String get collegeSection => 'College';

	/// en: 'Notice board'
	String get noticesRow => 'Notice board';

	/// en: 'Gallery'
	String get galleryRow => 'Gallery';

	/// en: 'Contact the college'
	String get contactRow => 'Contact the college';

	/// en: 'Help & account'
	String get helpSection => 'Help & account';

	/// en: 'Portal help'
	String get helpdeskRow => 'Portal help';

	/// en: 'Notifications'
	String get notificationsRow => 'Notifications';

	/// en: 'Password & security'
	String get securityRow => 'Password & security';
}

// Path: teacher.today
class Translations$teacher$today$en {
	Translations$teacher$today$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get title => 'Today';

	/// en: '{date} · {campus}'
	String get dateLine => '{date} · {campus}';

	/// en: '(one) {of 1 class left} (other) {of {n} classes left}'
	String classesLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'of 1 class left',
		other: 'of {n} classes left',
	);

	/// en: 'No classes today'
	String get noClassesToday => 'No classes today';

	/// en: '(one) {{left} of 1 class left today} (other) {{left} of {n} classes left today}'
	String figureLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{left} of 1 class left today',
		other: '{left} of {n} classes left today',
	);

	/// en: '(one) {class done today} (other) {classes done today}'
	String classesDone({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'class done today',
		other: 'classes done today',
	);

	/// en: '(one) {1 class done today} (other) {{n} classes done today}'
	String doneLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 class done today',
		other: '{n} classes done today',
	);

	/// en: 'Needs you'
	String get needsYou => 'Needs you';

	/// en: 'Nothing is waiting for you.'
	String get nothingNeeded => 'Nothing is waiting for you.';

	/// en: 'Registers to take'
	String get registersToTake => 'Registers to take';

	/// en: 'Marks not sent yet'
	String get notSent => 'Marks not sent yet';

	/// en: '{classes} · sent when you're back online'
	String get notSentLine => '{classes} · sent when you\'re back online';

	/// en: 'Homework to mark'
	String get toMark => 'Homework to mark';

	/// en: 'Questions about homework'
	String get questions => 'Questions about homework';

	/// en: 'Today's classes'
	String get classesTitle => 'Today\'s classes';

	/// en: 'Classes on {day}'
	String get classesOn => 'Classes on {day}';

	/// en: 'Covering'
	String get substitute => 'Covering';

	/// en: 'Taken'
	String get registerTaken => 'Taken';

	/// en: 'Part marked'
	String get registerPartly => 'Part marked';

	/// en: 'To take'
	String get registerToTake => 'To take';

	/// en: 'Cancelled'
	String get registerCancelled => 'Cancelled';

	/// en: 'Couldn't load today'
	String get loadFailed => 'Couldn\'t load today';

	/// en: 'Find a student'
	String get findStudent => 'Find a student';

	/// en: '(one) {1 of today's classes still to mark} (other) {{n} of today's classes still to mark}'
	String registersToTakeLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 of today\'s classes still to mark',
		other: '{n} of today\'s classes still to mark',
	);

	/// en: '(one) {1 hand-in waiting} (other) {{n} hand-ins waiting}'
	String toMarkLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 hand-in waiting',
		other: '{n} hand-ins waiting',
	);

	/// en: '(one) {1 waiting for your answer} (other) {{n} waiting for your answer}'
	String questionsLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 waiting for your answer',
		other: '{n} waiting for your answer',
	);

	/// en: '(one) {1 student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '{n} students',
	);

	/// en: 'Marks to enter'
	String get marksToEnter => 'Marks to enter';

	/// en: '(one) {1 assessment still needs marks} (other) {{n} assessments still need marks}'
	String marksToEnterLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 assessment still needs marks',
		other: '{n} assessments still need marks',
	);

	/// en: 'Marks returned'
	String get marksReturned => 'Marks returned';

	/// en: '(one) {1 section came back for correction} (other) {{n} sections came back for correction}'
	String marksReturnedLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 section came back for correction',
		other: '{n} sections came back for correction',
	);

	/// en: 'Marks not sent yet'
	String get marksNotSent => 'Marks not sent yet';

	/// en: '{sittings} · sent when you're back online'
	String get marksNotSentLine => '{sittings} · sent when you\'re back online';

	/// en: 'Meeting requests'
	String get meetings => 'Meeting requests';

	/// en: '(one) {1 waiting for your answer} (other) {{n} waiting for your answer}'
	String meetingsLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 waiting for your answer',
		other: '{n} waiting for your answer',
	);

	/// en: '{what} · open it to see why it wasn't taken'
	String get refusedLine => '{what} · open it to see why it wasn\'t taken';
}

// Path: teacher.register
class Translations$teacher$register$en {
	Translations$teacher$register$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Register'
	String get title => 'Register';

	/// en: 'Today'
	String get back => 'Today';

	/// en: '{date} · {time}'
	String get caption => '{date} · {time}';

	/// en: 'Room {room}'
	String get room => 'Room {room}';

	/// en: 'present'
	String get present => 'present';

	/// en: 'of {n} on the list'
	String get ofStudents => 'of {n} on the list';

	/// en: '{n} of {total} present'
	String get figureLabel => '{n} of {total} present';

	/// en: '{n} late'
	String get tallyLate => '{n} late';

	/// en: '{n} bunk'
	String get tallyBunk => '{n} bunk';

	/// en: '{n} not in college'
	String get tallyAbsent => '{n} not in college';

	/// en: '{n} excused'
	String get tallyExcused => '{n} excused';

	/// en: '{n} with staff or suspended'
	String get tallyOther => '{n} with staff or suspended';

	/// en: '{n} still to mark'
	String get tallyToMark => '{n} still to mark';

	/// en: '{n} in college, not marked present'
	String get tallyWaiting => '{n} in college, not marked present';

	/// en: 'Counted, not in the subject's %'
	String get pool => 'Counted, not in the subject\'s %';

	/// en: 'Students who came in through the gate start as Bunk until you mark them Present or Late. Anyone with no gate entry is Not in college and can't be marked into the class. Admitted after the door closed is Late; on campus and not in class is a Bunk.'
	String get gateFirst => 'Students who came in through the gate start as Bunk until you mark them Present or Late. Anyone with no gate entry is Not in college and can\'t be marked into the class. Admitted after the door closed is Late; on campus and not in class is a Bunk.';

	/// en: 'A manual day covers the gate, so the gate rule is off until its sheets are entered. Admitted after the door closed is Late; on campus and not in class is a Bunk.'
	String get gateOff => 'A manual day covers the gate, so the gate rule is off until its sheets are entered. Admitted after the door closed is Late; on campus and not in class is a Bunk.';

	/// en: 'This day is closed. The Attendance Data Manager can reopen it with a reason to correct a mark.'
	String get readOnlyClosed => 'This day is closed. The Attendance Data Manager can reopen it with a reason to correct a mark.';

	/// en: 'You can read this register. Only the marker on this section's rota, or the Attendance Data Manager, marks it.'
	String get readOnlyNotYours => 'You can read this register. Only the marker on this section\'s rota, or the Attendance Data Manager, marks it.';

	/// en: 'This class is cancelled: there is nothing to mark.'
	String get readOnlyCancelled => 'This class is cancelled: there is nothing to mark.';

	/// en: 'This class is on {day}. A class can't be marked before it happens.'
	String get readOnlyFuture => 'This class is on {day}. A class can\'t be marked before it happens.';

	/// en: 'To mark'
	String get toMarkSection => 'To mark';

	/// en: 'Not in class'
	String get notInClassSection => 'Not in class';

	/// en: 'Students'
	String get everyoneSection => 'Students';

	/// en: 'Present'
	String get markPresent => 'Present';

	/// en: 'Late'
	String get markLate => 'Late';

	/// en: 'Bunk'
	String get markBunk => 'Bunk';

	/// en: 'Not in college'
	String get markAbsent => 'Not in college';

	/// en: 'Excused'
	String get markExcused => 'Excused';

	/// en: 'Suspended'
	String get markSuspended => 'Suspended';

	/// en: 'With staff'
	String get markHeld => 'With staff';

	/// en: 'Came back'
	String get cameBack => 'Came back';

	/// en: 'In {time}'
	String get gateIn => 'In {time}';

	/// en: 'No gate entry'
	String get noGate => 'No gate entry';

	/// en: '{reason}. Can't be marked into this class.'
	String get lockedLine => '{reason}. Can\'t be marked into this class.';

	/// en: 'On leave'
	String get onLeave => 'On leave';

	/// en: '{label} · {from}–{to}{offCampus}, by {by}. Not in the %.'
	String get exemptionLine => '{label} · {from}–{to}{offCampus}, by {by}. Not in the %.';

	/// en: ', off campus'
	String get offCampus => ', off campus';

	/// en: 'Called to {office}'
	String get holdTitle => 'Called to {office}';

	/// en: 'By {by}. With staff, not in the %; can't be marked until it is lifted.'
	String get holdLine => 'By {by}. With staff, not in the %; can\'t be marked until it is lifted.';

	/// en: 'Bunk flag with floor staff'
	String get bunkFlagOpen => 'Bunk flag with floor staff';

	/// en: 'Bunk explained'
	String get bunkFlagDone => 'Bunk explained';

	/// en: 'Mark for {name}'
	String get markFor => 'Mark for {name}';

	/// en: 'Rest present'
	String get restPresent => 'Rest present';

	/// en: 'Send marks'
	String get save => 'Send marks';

	/// en: '(one) {Send 1 mark} (other) {Send {n} marks}'
	String saveCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Send 1 mark',
		other: 'Send {n} marks',
	);

	/// en: 'All marks sent'
	String get nothingToSend => 'All marks sent';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Sent at {time}'
	String get sent => 'Sent at {time}';

	/// en: 'Sent at {time}. {n} bunk flags went to floor staff.'
	String get sentFlags => 'Sent at {time}. {n} bunk flags went to floor staff.';

	/// en: 'Saved on this phone. Sends when you're back online.'
	String get queued => 'Saved on this phone. Sends when you\'re back online.';

	/// en: 'Send now'
	String get queuedRetry => 'Send now';

	/// en: 'Not sent: {reason}'
	String get failed => 'Not sent: {reason}';

	/// en: 'Class times'
	String get timesTitle => 'Class times';

	/// en: 'Door closed'
	String get doorClosed => 'Door closed';

	/// en: 'Class ended'
	String get classEnded => 'Class ended';

	/// en: 'Not set'
	String get notSet => 'Not set';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Between {from} and {to}'
	String get doorHint => 'Between {from} and {to}';

	/// en: 'By {to}'
	String get endHint => 'By {to}';

	/// en: 'Outside this class's slot'
	String get timeOutside => 'Outside this class\'s slot';

	/// en: 'Later than now'
	String get timeFuture => 'Later than now';

	/// en: 'Before the door closed'
	String get timeBeforeStart => 'Before the door closed';

	/// en: 'Send your marks first?'
	String get leaveTitle => 'Send your marks first?';

	/// en: '(one) {You've marked 1 student since the last send.} (other) {You've marked {n} students since the last send.}'
	String leaveMessage({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You\'ve marked 1 student since the last send.',
		other: 'You\'ve marked {n} students since the last send.',
	);

	/// en: 'Send marks'
	String get leaveSend => 'Send marks';

	/// en: 'Discard changes'
	String get leaveDiscard => 'Discard changes';

	/// en: 'Couldn't load this register'
	String get loadFailed => 'Couldn\'t load this register';

	/// en: 'Nobody is on this class's list on this date.'
	String get empty => 'Nobody is on this class\'s list on this date.';

	/// en: 'Everyone is marked'
	String get allMarked => 'Everyone is marked';
}

// Path: teacher.classes
class Translations$teacher$classes$en {
	Translations$teacher$classes$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your week'
	String get title => 'Your week';

	/// en: 'Find a student'
	String get findStudent => 'Find a student';

	/// en: 'Marks'
	String get marks => 'Marks';
}

// Path: teacher.homework
class Translations$teacher$homework$en {
	Translations$teacher$homework$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Homework'
	String get title => 'Homework';

	/// en: 'Set homework'
	String get setHomework => 'Set homework';

	/// en: 'Questions'
	String get questionsRow => 'Questions';

	/// en: '{n} open'
	String get questionsOpen => '{n} open';

	/// en: 'Waiting to be marked'
	String get toMarkSection => 'Waiting to be marked';

	/// en: 'All homework'
	String get allSection => 'All homework';

	/// en: 'You haven't set any homework this year.'
	String get none => 'You haven\'t set any homework this year.';

	/// en: 'Due {date}'
	String get dueOn => 'Due {date}';

	/// en: 'No deadline'
	String get noDue => 'No deadline';

	/// en: '{n} to mark'
	String get toMark => '{n} to mark';

	/// en: '{n} of {total} handed in'
	String get handedIn => '{n} of {total} handed in';

	/// en: '{n} marked'
	String get marked => '{n} marked';

	/// en: 'Couldn't load your homework'
	String get loadFailed => 'Couldn\'t load your homework';

	/// en: 'Homework'
	String get detailTitle => 'Homework';

	/// en: 'Out of {n}'
	String get maxMarks => 'Out of {n}';

	/// en: 'Not marked out of anything'
	String get noMarks => 'Not marked out of anything';

	/// en: 'Files'
	String get files => 'Files';

	/// en: 'To mark'
	String get subsToMark => 'To mark';

	/// en: 'Marked'
	String get subsMarked => 'Marked';

	/// en: 'Not handed in'
	String get subsMissing => 'Not handed in';

	/// en: 'Handed in {date}'
	String get submittedAt => 'Handed in {date}';

	/// en: 'Late'
	String get late => 'Late';

	/// en: '{marks}/{max}'
	String get markOf => '{marks}/{max}';

	/// en: 'Feedback given'
	String get feedbackOnly => 'Feedback given';

	/// en: 'Couldn't load this homework'
	String get detailFailed => 'Couldn\'t load this homework';

	/// en: 'Mark {name}'s work'
	String get gradeTitle => 'Mark {name}\'s work';

	/// en: 'Their answer'
	String get theirAnswer => 'Their answer';

	/// en: 'Nothing written; check the files.'
	String get noAnswer => 'Nothing written; check the files.';

	/// en: 'Marks out of {max}'
	String get marksLabel => 'Marks out of {max}';

	/// en: 'Feedback'
	String get feedbackLabel => 'Feedback';

	/// en: 'What they did well and what to work on'
	String get feedbackHint => 'What they did well and what to work on';

	/// en: 'Save mark'
	String get gradeSave => 'Save mark';

	/// en: 'Marked'
	String get gradeSaved => 'Marked';

	/// en: 'Enter the marks'
	String get marksRequired => 'Enter the marks';

	/// en: 'At most {max}'
	String get marksTooHigh => 'At most {max}';

	/// en: 'Set homework'
	String get formTitle => 'Set homework';

	/// en: 'Class'
	String get group => 'Class';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Title'
	String get titleLabel => 'Title';

	/// en: 'Chapter 4 review'
	String get titleHint => 'Chapter 4 review';

	/// en: 'Instructions'
	String get descriptionLabel => 'Instructions';

	/// en: 'What to do and how to hand it in'
	String get descriptionHint => 'What to do and how to hand it in';

	/// en: 'Due'
	String get dueLabel => 'Due';

	/// en: 'Out of (marks)'
	String get maxMarksLabel => 'Out of (marks)';

	/// en: 'Leave empty for feedback only'
	String get maxMarksHint => 'Leave empty for feedback only';

	/// en: 'Add files'
	String get attach => 'Add files';

	/// en: 'Give the homework a title'
	String get titleRequired => 'Give the homework a title';

	/// en: 'Pick a class'
	String get groupRequired => 'Pick a class';

	/// en: 'A whole number above zero'
	String get maxMarksInvalid => 'A whole number above zero';

	/// en: 'Set homework'
	String get submit => 'Set homework';

	/// en: 'Homework set'
	String get created => 'Homework set';
}

// Path: teacher.queries
class Translations$teacher$queries$en {
	Translations$teacher$queries$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Questions'
	String get title => 'Questions';

	/// en: 'No questions about your homework.'
	String get none => 'No questions about your homework.';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Answered'
	String get answered => 'Answered';

	/// en: 'Resolved'
	String get resolved => 'Resolved';

	/// en: 'Closed'
	String get closed => 'Closed';

	/// en: '{name} · {homework}'
	String get fromStudent => '{name} · {homework}';

	/// en: '{name} (parent) · {homework}'
	String get fromGuardian => '{name} (parent) · {homework}';

	/// en: 'New'
	String get unread => 'New';

	/// en: 'Couldn't load the questions'
	String get loadFailed => 'Couldn\'t load the questions';

	/// en: 'Couldn't load this question'
	String get threadFailed => 'Couldn\'t load this question';

	/// en: 'Write a reply'
	String get replyHint => 'Write a reply';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Mark resolved'
	String get resolve => 'Mark resolved';

	/// en: 'Reopen'
	String get reopen => 'Reopen';

	/// en: 'You'
	String get you => 'You';

	/// en: 'Only you and the student see this'
	String get private => 'Only you and the student see this';

	/// en: 'The class can see this question'
	String get classVisible => 'The class can see this question';

	/// en: 'Question'
	String get threadTitle => 'Question';

	/// en: 'From your students'
	String get listTitle => 'From your students';
}

// Path: teacher.students
class Translations$teacher$students$en {
	Translations$teacher$students$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Students'
	String get title => 'Students';

	/// en: 'Name or student ID'
	String get searchHint => 'Name or student ID';

	/// en: 'Students you teach'
	String get intro => 'Students you teach';

	/// en: 'No students match.'
	String get none => 'No students match.';

	/// en: 'Couldn't search'
	String get failed => 'Couldn\'t search';

	/// en: 'Student'
	String get profileTitle => 'Student';

	/// en: 'Couldn't load this student'
	String get profileFailed => 'Couldn\'t load this student';

	/// en: 'Student ID {id}'
	String get studentId => 'Student ID {id}';

	/// en: 'Guardians'
	String get guardians => 'Guardians';

	/// en: 'No guardian on record.'
	String get noGuardians => 'No guardian on record.';

	/// en: 'On the record'
	String get alerts => 'On the record';

	/// en: 'Main contact'
	String get primary => 'Main contact';

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	/// en: '(one) {Overall {percent}% · {attended} of 1 class} (other) {Overall {percent}% · {attended} of {n} classes}'
	String overallLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overall {percent}% · {attended} of 1 class',
		other: 'Overall {percent}% · {attended} of {n} classes',
	);

	/// en: '(one) {Overall · {attended} of 1 class, not counting yet} (other) {Overall · {attended} of {n} classes, not counting yet}'
	String overallNotYet({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overall · {attended} of 1 class, not counting yet',
		other: 'Overall · {attended} of {n} classes, not counting yet',
	);

	/// en: '{requirement}% needed in every subject'
	String get required => '{requirement}% needed in every subject';
}

// Path: teacher.me
class Translations$teacher$me$en {
	Translations$teacher$me$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Teaching'
	String get teachingSection => 'Teaching';

	/// en: 'Find a student'
	String get studentsRow => 'Find a student';

	/// en: 'Notice board'
	String get noticesRow => 'Notice board';

	/// en: 'Help & account'
	String get helpSection => 'Help & account';

	/// en: 'Portal help'
	String get helpdeskRow => 'Portal help';

	/// en: 'Notifications'
	String get notificationsRow => 'Notifications';

	/// en: 'Password & security'
	String get securityRow => 'Password & security';

	/// en: 'Teaching work'
	String get workSection => 'Teaching work';

	/// en: 'Marks & quizzes'
	String get marksRow => 'Marks & quizzes';

	/// en: 'Discipline'
	String get disciplineRow => 'Discipline';

	/// en: 'Subject changes'
	String get changesRow => 'Subject changes';

	/// en: 'Parent meetings'
	String get meetingsRow => 'Parent meetings';

	/// en: 'Peer learning'
	String get peerRow => 'Peer learning';

	/// en: 'Exemptions'
	String get exemptionsRow => 'Exemptions';
}

// Path: teacher.sync
class Translations$teacher$sync$en {
	Translations$teacher$sync$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 register} (other) {{n} registers}'
	String signOutRegisters({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 register',
		other: '{n} registers',
	);

	/// en: '(one) {1 sheet of marks} (other) {{n} sheets of marks}'
	String signOutSheets({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 sheet of marks',
		other: '{n} sheets of marks',
	);

	/// en: '{registers} and {sheets} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.'
	String get signOutBoth => '{registers} and {sheets} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.';

	/// en: '{what} is still on this phone. Signing out deletes it. Connect to the internet and wait a moment to send it first.'
	String get signOutOne => '{what} is still on this phone. Signing out deletes it. Connect to the internet and wait a moment to send it first.';

	/// en: '{what} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.'
	String get signOutOnePlural => '{what} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.';
}

// Path: teacher.marks
class Translations$teacher$marks$en {
	Translations$teacher$marks$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Marks'
	String get title => 'Marks';

	/// en: 'Couldn't load your assessments'
	String get loadFailed => 'Couldn\'t load your assessments';

	/// en: 'Declare a quiz'
	String get declare => 'Declare a quiz';

	/// en: 'Marks to enter'
	String get toEnter => 'Marks to enter';

	/// en: 'Returned for correction'
	String get returned => 'Returned for correction';

	/// en: 'Sent to the Head of Academics'
	String get withHoa => 'Sent to the Head of Academics';

	/// en: 'Approved'
	String get done => 'Approved';

	/// en: 'No assessments for your classes yet.'
	String get empty => 'No assessments for your classes yet.';

	/// en: '{subject} · {kind} · out of {max}'
	String get rowMeta => '{subject} · {kind} · out of {max}';

	/// en: '{entered} of {total} in'
	String get progress => '{entered} of {total} in';

	/// en: 'Marks due {date}'
	String get dueOn => 'Marks due {date}';

	/// en: 'Marks were due {date}'
	String get overdue => 'Marks were due {date}';

	/// en: 'Not sent'
	String get sheetNotSent => 'Not sent';

	/// en: 'With the HoA'
	String get sheetSubmitted => 'With the HoA';

	/// en: 'Approved'
	String get sheetApproved => 'Approved';

	/// en: 'Returned'
	String get sheetReturned => 'Returned';

	/// en: 'Couldn't load this assessment'
	String get sittingLoadFailed => 'Couldn\'t load this assessment';

	/// en: 'out of {max}'
	String get outOf => 'out of {max}';

	/// en: '{subject} · {kind} · {date}'
	String get bandLine => '{subject} · {kind} · {date}';

	/// en: '(one) {1 of {total} marked} (other) {{n} of {total} marked}'
	String enteredFigure({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 of {total} marked',
		other: '{n} of {total} marked',
	);

	/// en: 'This assessment was cancelled{reason}. It takes no marks.'
	String get cancelled => 'This assessment was cancelled{reason}. It takes no marks.';

	/// en: 'All my sections'
	String get allSections => 'All my sections';

	/// en: 'Only those left'
	String get onlyLeft => 'Only those left';

	/// en: '{section}'s marks are with the Head of Academics. They can be changed if they are returned.'
	String get locked => '{section}\'s marks are with the Head of Academics. They can be changed if they are returned.';

	/// en: '{section}'s marks are approved. A mark now only goes up on a raise you sign on the paper (§37).'
	String get approvedNote => '{section}\'s marks are approved. A mark now only goes up on a raise you sign on the paper (§37).';

	/// en: 'Returned by {who}: {reason}'
	String get returnedNote => 'Returned by {who}: {reason}';

	/// en: 'You can read this sheet. Its marks are entered by the section's teacher or the Academic Manager.'
	String get notYours => 'You can read this sheet. Its marks are entered by the section\'s teacher or the Academic Manager.';

	/// en: 'Marks count as soon as they reach the college. Tap a student, type the mark on the pad, then Next. Absent counts as zero unless the Head of Academics excuses it.'
	String get rules => 'Marks count as soon as they reach the college. Tap a student, type the mark on the pad, then Next. Absent counts as zero unless the Head of Academics excuses it.';

	/// en: 'Absent'
	String get absent => 'Absent';

	/// en: 'counts as zero'
	String get absentOn => 'counts as zero';

	/// en: 'Excused'
	String get excused => 'Excused';

	/// en: 'Excused by the Head of Academics'
	String get excusedBy => 'Excused by the Head of Academics';

	/// en: 'Not entered'
	String get notEntered => 'Not entered';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Done'
	String get done2 => 'Done';

	/// en: 'Marks for {name}'
	String get padFor => 'Marks for {name}';

	/// en: 'The most is {max}.'
	String get aboveMax => 'The most is {max}.';

	/// en: 'Delete'
	String get keyDelete => 'Delete';

	/// en: 'Decimal point'
	String get keyPoint => 'Decimal point';

	/// en: '(one) {Send 1 mark} (other) {Send {n} marks}'
	String save({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Send 1 mark',
		other: 'Send {n} marks',
	);

	/// en: 'Nothing new to send'
	String get saveNothing => 'Nothing new to send';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Saved on this phone. They go when you're back online.'
	String get queued => 'Saved on this phone. They go when you\'re back online.';

	/// en: 'The college didn't take these marks: {reason}'
	String get failed => 'The college didn\'t take these marks: {reason}';

	/// en: 'Send to the HoA'
	String get submit => 'Send to the HoA';

	/// en: '(one) {1 student in {section} has no mark yet} (other) {{n} students in {section} have no mark yet}'
	String submitLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student in {section} has no mark yet',
		other: '{n} students in {section} have no mark yet',
	);

	/// en: 'Send your marks first'
	String get submitUnsent => 'Send your marks first';

	/// en: '{section}'s marks are with the Head of Academics.'
	String get submitted => '{section}\'s marks are with the Head of Academics.';

	/// en: 'Couldn't send the section: {reason}'
	String get submitFailed => 'Couldn\'t send the section: {reason}';

	/// en: 'Send these marks?'
	String get leaveTitle => 'Send these marks?';

	/// en: '(one) {1 mark hasn't been sent yet. It stays on this phone until it is.} (other) {{n} marks haven't been sent yet. They stay on this phone until they are.}'
	String leaveMessage({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 mark hasn\'t been sent yet. It stays on this phone until it is.',
		other: '{n} marks haven\'t been sent yet. They stay on this phone until they are.',
	);

	/// en: 'Send now'
	String get leaveSend => 'Send now';

	/// en: 'Keep on this phone'
	String get leaveKeep => 'Keep on this phone';

	/// en: 'of {total} marked'
	String get ofMarked => 'of {total} marked';

	/// en: 'Sent'
	String get sent => 'Sent';

	/// en: 'All marks in: send to the Head of Academics'
	String get readyToSend => 'All marks in: send to the Head of Academics';
}

// Path: teacher.quiz
class Translations$teacher$quiz$en {
	Translations$teacher$quiz$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Declare a quiz'
	String get title => 'Declare a quiz';

	/// en: 'A quiz is yours to set for your own sections, declared before the day it is held. The Academic Manager is told; no paper or room is needed.'
	String get intro => 'A quiz is yours to set for your own sections, declared before the day it is held. The Academic Manager is told; no paper or room is needed.';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Sections'
	String get sections => 'Sections';

	/// en: 'Assessment cycle'
	String get cycle => 'Assessment cycle';

	/// en: 'Held on'
	String get date => 'Held on';

	/// en: 'Total marks'
	String get maxMarks => 'Total marks';

	/// en: 'Title'
	String get titleLabel => 'Title';

	/// en: 'Optional, e.g. Kinematics quiz'
	String get titleHint => 'Optional, e.g. Kinematics quiz';

	/// en: 'Declare quiz'
	String get submit => 'Declare quiz';

	/// en: 'Quiz declared'
	String get declared => 'Quiz declared';

	/// en: 'Choose the subject.'
	String get subjectRequired => 'Choose the subject.';

	/// en: 'Choose at least one section.'
	String get sectionsRequired => 'Choose at least one section.';

	/// en: 'Choose the cycle.'
	String get cycleRequired => 'Choose the cycle.';

	/// en: 'A quiz is declared before the day: choose a later date.'
	String get dateRequired => 'A quiz is declared before the day: choose a later date.';

	/// en: 'Give the total marks.'
	String get maxRequired => 'Give the total marks.';

	/// en: 'Quizzes aren't set up for this college yet.'
	String get noQuiz => 'Quizzes aren\'t set up for this college yet.';

	/// en: 'Couldn't load what a quiz needs'
	String get loadFailed => 'Couldn\'t load what a quiz needs';
}

// Path: teacher.discipline
class Translations$teacher$discipline$en {
	Translations$teacher$discipline$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Discipline'
	String get title => 'Discipline';

	/// en: 'Couldn't load discipline records'
	String get loadFailed => 'Couldn\'t load discipline records';

	/// en: 'No discipline records yet.'
	String get empty => 'No discipline records yet.';

	/// en: 'Records you reported, and public records at your campus.'
	String get scope => 'Records you reported, and public records at your campus.';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Resolved'
	String get resolved => 'Resolved';

	/// en: 'Public'
	String get public => 'Public';

	/// en: 'Staff only'
	String get internal => 'Staff only';

	/// en: '(one) {1 point} (other) {{n} points}'
	String points({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 point',
		other: '{n} points',
	);

	/// en: 'Reported by {name}'
	String get reportedBy => 'Reported by {name}';

	/// en: 'Record'
	String get detailTitle => 'Record';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Incident date'
	String get date => 'Incident date';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Severity'
	String get severity => 'Severity';

	/// en: 'Who sees it'
	String get visibility => 'Who sees it';

	/// en: 'Points'
	String get pointsLabel => 'Points';

	/// en: 'What happened'
	String get description => 'What happened';

	/// en: 'Action taken'
	String get actionTaken => 'Action taken';

	/// en: 'Resolved by {name}'
	String get resolvedBy => 'Resolved by {name}';

	/// en: 'Resolve'
	String get resolve => 'Resolve';

	/// en: 'Resolve this record'
	String get resolveTitle => 'Resolve this record';

	/// en: 'What was done'
	String get resolveLabel => 'What was done';

	/// en: 'Say what was done.'
	String get resolveRequired => 'Say what was done.';

	/// en: 'Record resolved'
	String get resolvedToast => 'Record resolved';

	/// en: 'New discipline record'
	String get formTitle => 'New discipline record';

	/// en: 'Search your students'
	String get studentHint => 'Search your students';

	/// en: 'What happened, where, and who was there'
	String get descriptionHint => 'What happened, where, and who was there';

	/// en: 'Optional'
	String get actionHint => 'Optional';

	/// en: 'Student and parents'
	String get visibilityPublic => 'Student and parents';

	/// en: 'The student and their guardians see it in the portal, and the guardians are told.'
	String get visibilityPublicNote => 'The student and their guardians see it in the portal, and the guardians are told.';

	/// en: 'Staff only'
	String get visibilityInternal => 'Staff only';

	/// en: 'Only college staff see it.'
	String get visibilityInternalNote => 'Only college staff see it.';

	/// en: 'Report'
	String get submit => 'Report';

	/// en: 'Record reported'
	String get created => 'Record reported';

	/// en: 'Choose the student.'
	String get studentRequired => 'Choose the student.';

	/// en: 'Choose a date no later than today.'
	String get dateRequired => 'Choose a date no later than today.';

	/// en: 'Describe what happened.'
	String get descriptionRequired => 'Describe what happened.';

	/// en: 'Give a whole number from 0.'
	String get pointsInvalid => 'Give a whole number from 0.';

	Map<String, String> get cat => {
		'behavior': 'Behaviour',
		'academic_dishonesty': 'Academic dishonesty',
		'bullying': 'Bullying or harassment',
		'property_damage': 'Property damage',
		'attendance': 'Attendance or punctuality',
		'dress_code': 'Dress code',
		'other': 'Other',
	};
	Map<String, String> get sev => {
		'minor': 'Minor',
		'moderate': 'Moderate',
		'major': 'Major',
		'severe': 'Severe',
	};

	/// en: 'New record'
	String get newRecord => 'New record';
}

// Path: teacher.changes
class Translations$teacher$changes$en {
	Translations$teacher$changes$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Subject changes'
	String get title => 'Subject changes';

	/// en: 'Couldn't load your requests'
	String get loadFailed => 'Couldn\'t load your requests';

	/// en: 'You haven't raised a request yet.'
	String get empty => 'You haven\'t raised a request yet.';

	/// en: 'The requests you raised for students you teach. Counselling hears each one first.'
	String get scope => 'The requests you raised for students you teach. Counselling hears each one first.';

	/// en: 'After the window'
	String get late => 'After the window';

	/// en: 'Raised {date}'
	String get raisedOn => 'Raised {date}';

	/// en: 'Request'
	String get detailTitle => 'Request';

	/// en: 'Where it is'
	String get stage => 'Where it is';

	/// en: 'Outcome'
	String get outcome => 'Outcome';

	/// en: 'Takes effect'
	String get effectiveOn => 'Takes effect';

	/// en: 'Placed in'
	String get placed => 'Placed in';

	/// en: '{from} → {to}'
	String get fromTo => '{from} → {to}';

	/// en: 'Your reason'
	String get reason => 'Your reason';

	/// en: 'Withdrawn {date}'
	String get withdrawn => 'Withdrawn {date}';

	/// en: 'Counselling meets the student by {date}'
	String get gate1Due => 'Counselling meets the student by {date}';

	/// en: 'Appeal'
	String get appeal => 'Appeal';

	/// en: 'Appealed {date} · {outcome}'
	String get appealFiled => 'Appealed {date} · {outcome}';

	/// en: 'waiting'
	String get appealPending => 'waiting';

	/// en: 'Ask for a subject change'
	String get formTitle => 'Ask for a subject change';

	/// en: 'You can ask to withdraw a student you teach from your subject, or to move them to another section of it.'
	String get intro => 'You can ask to withdraw a student you teach from your subject, or to move them to another section of it.';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Search the students you teach'
	String get studentHint => 'Search the students you teach';

	/// en: 'Withdraw from subject'
	String get kindDrop => 'Withdraw from subject';

	/// en: 'Change section'
	String get kindTeacher => 'Change section';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Move to'
	String get section => 'Move to';

	/// en: 'Reason'
	String get reasonLabel => 'Reason';

	/// en: 'Optional, for Counselling'
	String get reasonHint => 'Optional, for Counselling';

	/// en: 'Send to Counselling'
	String get submit => 'Send to Counselling';

	/// en: 'The request window has closed, so the Dean decides this first.'
	String get lateNote => 'The request window has closed, so the Dean decides this first.';

	/// en: '(one) {This student takes 1 subject. Fewer than three needs the Dean's approval.} (other) {This student takes {n} subjects. Fewer than three needs the Dean's approval.}'
	String fewSubjects({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'This student takes 1 subject. Fewer than three needs the Dean\'s approval.',
		other: 'This student takes {n} subjects. Fewer than three needs the Dean\'s approval.',
	);

	/// en: 'This student already has a request in progress. It is decided as one.'
	String get openRequest => 'This student already has a request in progress. It is decided as one.';

	/// en: 'This student isn't enrolled this year.'
	String get notEnrolled => 'This student isn\'t enrolled this year.';

	/// en: 'You don't teach this student a subject that can change.'
	String get notTaught => 'You don\'t teach this student a subject that can change.';

	/// en: 'No other section of this subject is open to this class.'
	String get noSections => 'No other section of this subject is open to this class.';

	/// en: 'Checking what can be asked…'
	String get loadingOptions => 'Checking what can be asked…';

	/// en: 'Couldn't check this student'
	String get optionsFailed => 'Couldn\'t check this student';

	/// en: 'Sent to Counselling'
	String get created => 'Sent to Counselling';

	/// en: 'Choose the student.'
	String get studentRequired => 'Choose the student.';

	/// en: 'Choose the subject.'
	String get subjectRequired => 'Choose the subject.';

	/// en: 'Choose the section to move to.'
	String get sectionRequired => 'Choose the section to move to.';

	/// en: 'Ask for a change'
	String get newRequest => 'Ask for a change';

	/// en: 'Your requests'
	String get yours => 'Your requests';
}

// Path: teacher.meetings
class Translations$teacher$meetings$en {
	Translations$teacher$meetings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Parent meetings'
	String get title => 'Parent meetings';

	/// en: 'Couldn't load meeting requests'
	String get loadFailed => 'Couldn\'t load meeting requests';

	/// en: 'No meeting requests.'
	String get empty => 'No meeting requests.';

	/// en: 'Requests addressed to you, from guardians and from you.'
	String get scope => 'Requests addressed to you, from guardians and from you.';

	/// en: 'Waiting'
	String get pending => 'Waiting';

	/// en: 'Answered'
	String get responded => 'Answered';

	/// en: 'Closed'
	String get closed => 'Closed';

	/// en: 'From {name}'
	String get from => 'From {name}';

	/// en: 'Invited: {names}'
	String get invited => 'Invited: {names}';

	/// en: 'Proposed for {when}'
	String get proposed => 'Proposed for {when}';

	/// en: 'Meeting request'
	String get detailTitle => 'Meeting request';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'About'
	String get about => 'About';

	/// en: 'Message'
	String get message => 'Message';

	/// en: 'Your answer'
	String get response => 'Your answer';

	/// en: 'Answered by {name}, {when}'
	String get respondedBy => 'Answered by {name}, {when}';

	/// en: 'Answer'
	String get respond => 'Answer';

	/// en: 'Close the request'
	String get close => 'Close the request';

	/// en: 'Answer this request'
	String get respondTitle => 'Answer this request';

	/// en: 'Your answer'
	String get respondLabel => 'Your answer';

	/// en: 'When and where to meet, or what was agreed'
	String get respondHint => 'When and where to meet, or what was agreed';

	/// en: 'Write your answer.'
	String get respondRequired => 'Write your answer.';

	/// en: 'Then'
	String get respondAs => 'Then';

	/// en: 'Keep it open'
	String get keepOpen => 'Keep it open';

	/// en: 'Close it'
	String get closeIt => 'Close it';

	/// en: 'Answer sent'
	String get answered => 'Answer sent';

	/// en: 'Invite parents to a meeting'
	String get formTitle => 'Invite parents to a meeting';

	/// en: 'The student's guardians are invited and the college office sees the request.'
	String get intro => 'The student\'s guardians are invited and the college office sees the request.';

	/// en: 'Search your students'
	String get studentHint => 'Search your students';

	/// en: 'Invite'
	String get guardians => 'Invite';

	/// en: 'No guardian is linked to this student. The college office can add one.'
	String get noGuardians => 'No guardian is linked to this student. The college office can add one.';

	/// en: 'Finding the guardians…'
	String get loadingGuardians => 'Finding the guardians…';

	/// en: 'You can invite the parents of students you teach. For anyone else, ask the college office.'
	String get notYourStudent => 'You can invite the parents of students you teach. For anyone else, ask the college office.';

	/// en: 'Reason'
	String get reason => 'Reason';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'e.g. Physics progress this term'
	String get subjectHint => 'e.g. Physics progress this term';

	/// en: 'What you'd like to talk about'
	String get messageHint => 'What you\'d like to talk about';

	/// en: 'Proposed time'
	String get when => 'Proposed time';

	/// en: 'Optional'
	String get whenHint => 'Optional';

	/// en: 'Send invitation'
	String get submit => 'Send invitation';

	/// en: 'Invitation sent'
	String get created => 'Invitation sent';

	/// en: 'Choose the student.'
	String get studentRequired => 'Choose the student.';

	/// en: 'Invite at least one guardian.'
	String get guardiansRequired => 'Invite at least one guardian.';

	/// en: 'Give a subject.'
	String get subjectRequired => 'Give a subject.';

	/// en: 'Write a message.'
	String get messageRequired => 'Write a message.';

	Map<String, String> get act => {
		'general_update': 'General update',
		'academic_concern': 'Academic concern',
		'attendance': 'Attendance',
		'behavioral': 'Behaviour',
		'discipline': 'Discipline',
	};

	/// en: 'Invite parents'
	String get invite => 'Invite parents';
}

// Path: teacher.peer
class Translations$teacher$peer$en {
	Translations$teacher$peer$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Peer learning'
	String get title => 'Peer learning';

	/// en: 'Couldn't load peer learning'
	String get loadFailed => 'Couldn\'t load peer learning';

	/// en: 'Students who want to tutor your subject, the tutors, and the classes they run.'
	String get intro => 'Students who want to tutor your subject, the tutors, and the classes they run.';

	/// en: 'Waiting for a decision'
	String get waiting => 'Waiting for a decision';

	/// en: 'Tutors'
	String get tutors => 'Tutors';

	/// en: 'Classes'
	String get classes => 'Classes';

	/// en: 'Not going ahead'
	String get ended => 'Not going ahead';

	/// en: 'Nothing here.'
	String get none => 'Nothing here.';

	/// en: '{band} · average {avg}% · attendance {att}%'
	String get standing => '{band} · average {avg}% · attendance {att}%';

	/// en: 'Can't tutor: {why}'
	String get blocked => 'Can\'t tutor: {why}';

	/// en: 'Approve'
	String get approve => 'Approve';

	/// en: 'Don't approve'
	String get reject => 'Don\'t approve';

	/// en: 'Don't approve this tutor'
	String get rejectTitle => 'Don\'t approve this tutor';

	/// en: 'Note for the student'
	String get rejectLabel => 'Note for the student';

	/// en: 'Optional'
	String get rejectHint => 'Optional';

	/// en: 'Withdraw offer'
	String get withdraw => 'Withdraw offer';

	/// en: 'Revoke'
	String get revoke => 'Revoke';

	/// en: 'Revoke this tutor'
	String get revokeTitle => 'Revoke this tutor';

	/// en: 'Reason'
	String get revokeLabel => 'Reason';

	/// en: 'Give the reason.'
	String get reasonRequired => 'Give the reason.';

	/// en: 'Decided by the student's own subject teacher'
	String get notYours => 'Decided by the student\'s own subject teacher';

	/// en: '(one) {1 class this week} (other) {{n} classes this week}'
	String thisWeek({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 class this week',
		other: '{n} classes this week',
	);

	/// en: '(one) {1 no-show} (other) {{n} no-shows}'
	String noShows({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 no-show',
		other: '{n} no-shows',
	);

	/// en: '{subject} · {tutor} · {when}'
	String get classLine => '{subject} · {tutor} · {when}';

	/// en: '{joined} of {capacity} joined'
	String get joined => '{joined} of {capacity} joined';

	/// en: 'Next: {when}'
	String get next => 'Next: {when}';

	/// en: 'Tutor didn't come'
	String get noShow => 'Tutor didn\'t come';

	/// en: 'Cancel class'
	String get cancelClass => 'Cancel class';

	/// en: 'Cancel this class'
	String get cancelTitle => 'Cancel this class';

	/// en: 'Reason'
	String get cancelLabel => 'Reason';

	/// en: 'Done'
	String get done => 'Done';

	Map<String, String> get weekday => {
		'0': 'Mondays',
		'1': 'Tuesdays',
		'2': 'Wednesdays',
		'3': 'Thursdays',
		'4': 'Fridays',
		'5': 'Saturdays',
		'6': 'Sundays',
	};
}

// Path: teacher.exemptions
class Translations$teacher$exemptions$en {
	Translations$teacher$exemptions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Exemptions'
	String get title => 'Exemptions';

	/// en: 'Couldn't load exemptions'
	String get loadFailed => 'Couldn\'t load exemptions';

	/// en: 'No exemptions yet.'
	String get empty => 'No exemptions yet.';

	/// en: 'Students you pull out of class show as Excused in the register, with the reason.'
	String get intro => 'Students you pull out of class show as Excused in the register, with the reason.';

	/// en: 'Today and coming'
	String get active => 'Today and coming';

	/// en: 'Past'
	String get past => 'Past';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'On'
	String get statusActive => 'On';

	/// en: 'Ended'
	String get statusPast => 'Ended';

	/// en: 'Cancelled'
	String get statusCancelled => 'Cancelled';

	/// en: 'Off campus'
	String get offCampus => 'Off campus';

	/// en: '{date} · {from}–{to}'
	String get window => '{date} · {from}–{to}';

	/// en: '(one) {1 student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '{n} students',
	);

	/// en: '(one) {1 back} (other) {{n} back}'
	String back({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 back',
		other: '{n} back',
	);

	/// en: 'Issued by {name}'
	String get issuedBy => 'Issued by {name}';

	/// en: 'Exemption'
	String get detailTitle => 'Exemption';

	/// en: 'Came back'
	String get cameBack => 'Came back';

	/// en: 'Back {time}'
	String get backAt => 'Back {time}';

	/// en: 'Out'
	String get out => 'Out';

	/// en: 'End early'
	String get endEarly => 'End early';

	/// en: 'End this exemption now?'
	String get endEarlyTitle => 'End this exemption now?';

	/// en: 'Everyone still out goes back to their classes, and the register marks them as the gate shows them.'
	String get endEarlyBody => 'Everyone still out goes back to their classes, and the register marks them as the gate shows them.';

	/// en: 'Cancel exemption'
	String get cancel => 'Cancel exemption';

	/// en: 'Cancel this exemption?'
	String get cancelTitle => 'Cancel this exemption?';

	/// en: 'The students are no longer excused. Their teachers are told.'
	String get cancelBody => 'The students are no longer excused. Their teachers are told.';

	/// en: 'Marked as back'
	String get released => 'Marked as back';

	/// en: 'Exemption ended'
	String get ended => 'Exemption ended';

	/// en: 'Exemption cancelled'
	String get cancelledToast => 'Exemption cancelled';

	/// en: 'Pull students out'
	String get formTitle => 'Pull students out';

	/// en: 'For'
	String get department => 'For';

	/// en: 'Reason'
	String get category => 'Reason';

	/// en: 'Note'
	String get note => 'Note';

	/// en: 'e.g. Inter-college debate at LUMS'
	String get noteHint => 'e.g. Inter-college debate at LUMS';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'From'
	String get from => 'From';

	/// en: 'Until'
	String get to => 'Until';

	/// en: 'Off campus (a trip)'
	String get offCampusLabel => 'Off campus (a trip)';

	/// en: 'The gate lets them out and back in during the window, and their parents are told.'
	String get offCampusNote => 'The gate lets them out and back in during the window, and their parents are told.';

	/// en: 'Students'
	String get studentsLabel => 'Students';

	/// en: 'Add a student'
	String get addStudent => 'Add a student';

	/// en: 'Add a class'
	String get addClass => 'Add a class';

	/// en: 'Name or student ID'
	String get studentHint => 'Name or student ID';

	/// en: 'Search classes'
	String get classHint => 'Search classes';

	/// en: 'Check'
	String get check => 'Check';

	/// en: 'Checking classes…'
	String get checking => 'Checking classes…';

	/// en: '(zero) {They miss no classes.} (one) {They miss 1 class.} (other) {They miss {n} classes.}'
	String preview({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'They miss no classes.',
		one: 'They miss 1 class.',
		other: 'They miss {n} classes.',
	);

	/// en: 'Not pulled out: {names}'
	String get blocked => 'Not pulled out: {names}';

	/// en: 'Has an assessment in that window: {names}'
	String get clashes => 'Has an assessment in that window: {names}';

	/// en: 'Pull them out anyway'
	String get acknowledge => 'Pull them out anyway';

	/// en: 'Pull out'
	String get submit => 'Pull out';

	/// en: 'Students pulled out'
	String get created => 'Students pulled out';

	/// en: 'Choose what it's for.'
	String get reasonRequired => 'Choose what it\'s for.';

	/// en: 'Add a note.'
	String get noteRequired => 'Add a note.';

	/// en: 'Choose today or a later date.'
	String get dateRequired => 'Choose today or a later date.';

	/// en: 'The end has to be after the start.'
	String get windowRequired => 'The end has to be after the start.';

	/// en: 'Add at least one student.'
	String get studentsRequired => 'Add at least one student.';

	/// en: 'You aren't in a department that issues exemptions.'
	String get noDepartment => 'You aren\'t in a department that issues exemptions.';

	/// en: 'Couldn't load what you can issue'
	String get loadOptionsFailed => 'Couldn\'t load what you can issue';

	/// en: 'Pull students out'
	String get pullOut => 'Pull students out';

	/// en: 'Today'
	String get statusToday => 'Today';

	/// en: 'Students'
	String get studentsHeader => 'Students';
}

// Path: staff.me
class Translations$staff$me$en {
	Translations$staff$me$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My work'
	String get section => 'My work';

	/// en: 'My leave'
	String get leaveRow => 'My leave';

	/// en: 'My payslips'
	String get payslipsRow => 'My payslips';

	/// en: 'My attendance'
	String get attendanceRow => 'My attendance';

	/// en: 'My staff card'
	String get cardRow => 'My staff card';

	/// en: 'HR notices and meetings'
	String get hrRow => 'HR notices and meetings';

	/// en: 'Staff complaints'
	String get complaintsRow => 'Staff complaints';
}

// Path: staff.leave
class Translations$staff$leave$en {
	Translations$staff$leave$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My leave'
	String get title => 'My leave';

	/// en: 'Couldn't load your leave'
	String get loadFailed => 'Couldn\'t load your leave';

	/// en: 'Not on this campus's attendance roster'
	String get notOnRoster => 'Not on this campus\'s attendance roster';

	/// en: 'Leave is requested on the campus whose gate register you are on. Ask HR to add you.'
	String get notOnRosterBody => 'Leave is requested on the campus whose gate register you are on. Ask HR to add you.';

	/// en: 'Apply for leave'
	String get apply => 'Apply for leave';

	/// en: 'Waiting for a decision'
	String get pending => 'Waiting for a decision';

	/// en: 'Nothing waiting.'
	String get noPending => 'Nothing waiting.';

	/// en: 'Earlier requests'
	String get decided => 'Earlier requests';

	/// en: 'No earlier requests.'
	String get noDecided => 'No earlier requests.';

	/// en: 'Not specified'
	String get unspecified => 'Not specified';

	/// en: 'Half day'
	String get halfDay => 'Half day';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Withdraw this request?'
	String get withdrawTitle => 'Withdraw this request?';

	/// en: 'Your request for {dates} is withdrawn before anyone decides it.'
	String get withdrawMessage => 'Your request for {dates} is withdrawn before anyone decides it.';

	/// en: 'Request withdrawn'
	String get withdrawn => 'Request withdrawn';

	/// en: 'No leave balances are set up for you this year.'
	String get noBalances => 'No leave balances are set up for you this year.';

	/// en: 'left of {total}'
	String get leftOf => 'left of {total}';

	/// en: 'not counted against a quota'
	String get notCounted => 'not counted against a quota';

	/// en: 'Apply for leave'
	String get formTitle => 'Apply for leave';

	/// en: 'Send the request'
	String get submit => 'Send the request';

	/// en: 'Request sent. You are told when it is decided.'
	String get submitted => 'Request sent. You are told when it is decided.';

	/// en: 'Leave type'
	String get type => 'Leave type';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: 'Pick the first and last day.'
	String get datesRequired => 'Pick the first and last day.';

	/// en: 'The last day cannot be before the first.'
	String get orderInvalid => 'The last day cannot be before the first.';

	/// en: 'One request covers at most {n} days.'
	String get tooLong => 'One request covers at most {n} days.';

	/// en: 'Only for a single day.'
	String get halfDayNote => 'Only for a single day.';

	/// en: 'Reason'
	String get reason => 'Reason';

	/// en: 'What it is for'
	String get reasonHint => 'What it is for';

	/// en: 'Give a reason.'
	String get reasonRequired => 'Give a reason.';

	/// en: '(one) {{left} of {total} day left} (other) {{left} of {total} days left}'
	String leftLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{left} of {total} day left',
		other: '{left} of {total} days left',
	);

	/// en: 'Only days you were rostered to work are charged: weekends, off-days and closures are free.'
	String get chargedNote => 'Only days you were rostered to work are charged: weekends, off-days and closures are free.';

	/// en: 'This type does not use up your quota.'
	String get notCountedNote => 'This type does not use up your quota.';

	/// en: '(one) {1 day} (other) {{shown} days}'
	String days({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 day',
		other: '{shown} days',
	);

	/// en: '(one) {This request covers 1 day} (other) {This request covers {shown} days}'
	String covers({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'This request covers 1 day',
		other: 'This request covers {shown} days',
	);

	Map<String, String> get status => {
		'pending': 'Pending',
		'approved': 'Approved',
		'rejected': 'Rejected',
		'cancelled': 'Withdrawn',
		'voided': 'Voided',
	};
}

// Path: staff.payslips
class Translations$staff$payslips$en {
	Translations$staff$payslips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My payslips'
	String get title => 'My payslips';

	/// en: 'Couldn't load your payslips'
	String get loadFailed => 'Couldn\'t load your payslips';

	/// en: 'No payslips yet'
	String get empty => 'No payslips yet';

	/// en: 'They appear here once the college releases them.'
	String get emptyBody => 'They appear here once the college releases them.';

	/// en: 'Months'
	String get months => 'Months';

	/// en: 'Full month'
	String get fullMonth => 'Full month';

	/// en: 'Net pay'
	String get netPay => 'Net pay';

	/// en: '{period}'
	String get latest => '{period}';

	/// en: 'Open the payslip'
	String get open => 'Open the payslip';

	/// en: 'This month'
	String get summary => 'This month';

	/// en: 'Gross'
	String get gross => 'Gross';

	/// en: 'Total deductions'
	String get deductions => 'Total deductions';

	/// en: 'Paid by the college on top of your pay; not taken from it.'
	String get employerNote => 'Paid by the college on top of your pay; not taken from it.';

	/// en: 'Open as PDF'
	String get openPdf => 'Open as PDF';

	/// en: '(one) {1 unpaid day} (other) {{shown} unpaid days}'
	String unpaidDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 unpaid day',
		other: '{shown} unpaid days',
	);

	/// en: '(one) {1 of {of} days paid} (other) {{shown} of {of} days paid}'
	String paidDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 of {of} days paid',
		other: '{shown} of {of} days paid',
	);

	Map<String, String> get group => {
		'earning': 'Earnings',
		'deduction': 'Deductions',
		'statutory': 'Tax and statutory',
		'correction': 'Backdated corrections',
		'employer_contribution': 'Paid by the college for you',
	};
}

// Path: staff.attendance
class Translations$staff$attendance$en {
	Translations$staff$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My attendance'
	String get title => 'My attendance';

	/// en: 'Couldn't load your attendance'
	String get loadFailed => 'Couldn\'t load your attendance';

	/// en: 'Earlier month'
	String get earlier => 'Earlier month';

	/// en: 'Later month'
	String get later => 'Later month';

	/// en: 'This is for college staff.'
	String get notStaff => 'This is for college staff.';

	/// en: 'present'
	String get present => 'present';

	/// en: 'late'
	String get late => 'late';

	/// en: 'absent'
	String get absent => 'absent';

	/// en: 'missing checkouts'
	String get missing => 'missing checkouts';

	/// en: 'Scan out at the gate when you leave. HR reviews missing checkouts.'
	String get scanOut => 'Scan out at the gate when you leave. HR reviews missing checkouts.';

	/// en: 'Day by day'
	String get days => 'Day by day';

	/// en: 'No gate records this month.'
	String get noDays => 'No gate records this month.';

	/// en: 'In {time}'
	String get inAt => 'In {time}';

	/// en: 'Out {time}'
	String get outAt => 'Out {time}';

	/// en: 'No check-out'
	String get noCheckout => 'No check-out';

	/// en: '(one) {1 minute late} (other) {{n} minutes late}'
	String lateBy({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 minute late',
		other: '{n} minutes late',
	);

	Map<String, String> get status => {
		'present': 'Present',
		'late': 'Late',
		'absent': 'Absent',
		'excused': 'On leave',
		'half_day': 'Half day',
		'early_out': 'Left early',
		'incomplete': 'Incomplete',
		'no_class': 'Not required',
	};
}

// Path: staff.card
class Translations$staff$card$en {
	Translations$staff$card$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My staff card'
	String get title => 'My staff card';

	/// en: 'Couldn't load your card'
	String get loadFailed => 'Couldn\'t load your card';

	/// en: 'Staff'
	String get staff => 'Staff';

	/// en: 'Staff {code}'
	String get code => 'Staff {code}';

	/// en: 'No barcode yet. Ask the ID card office.'
	String get barcodeMissing => 'No barcode yet. Ask the ID card office.';

	/// en: 'Show this at the gate. It is kept on your phone, so it works without signal.'
	String get gateNote => 'Show this at the gate. It is kept on your phone, so it works without signal.';

	/// en: 'No photo on file. HR adds it to your record.'
	String get noPhoto => 'No photo on file. HR adds it to your record.';
}

// Path: staff.hr
class Translations$staff$hr$en {
	Translations$staff$hr$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'HR notices and meetings'
	String get title => 'HR notices and meetings';

	/// en: 'Couldn't load your HR notices'
	String get loadFailed => 'Couldn\'t load your HR notices';

	/// en: 'HR meetings coming up'
	String get meetings => 'HR meetings coming up';

	/// en: 'No HR meetings coming up.'
	String get noMeetings => 'No HR meetings coming up.';

	/// en: 'Please come to the HR office'
	String get callIn => 'Please come to the HR office';

	/// en: 'you are sitting in'
	String get sittingIn => 'you are sitting in';

	/// en: 'Notices from HR'
	String get notices => 'Notices from HR';

	/// en: 'No notices from HR.'
	String get noNotices => 'No notices from HR.';

	/// en: 'Sent {date}'
	String get sentOn => 'Sent {date}';
}

// Path: staff.complaints
class Translations$staff$complaints$en {
	Translations$staff$complaints$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Staff complaints'
	String get title => 'Staff complaints';

	/// en: 'Couldn't load the complaints'
	String get loadFailed => 'Couldn\'t load the complaints';

	/// en: 'Complaints at your campus, for HR.'
	String get scope => 'Complaints at your campus, for HR.';

	/// en: 'File a complaint'
	String get file => 'File a complaint';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'No open complaints.'
	String get noOpen => 'No open complaints.';

	/// en: 'Closed'
	String get closed => 'Closed';

	/// en: 'None closed yet.'
	String get noClosed => 'None closed yet.';

	/// en: 'From {name}'
	String get from => 'From {name}';

	/// en: 'Complaint'
	String get detailTitle => 'Complaint';

	/// en: 'Made by'
	String get complainant => 'Made by';

	/// en: 'About'
	String get about => 'About';

	/// en: 'Incident on'
	String get incidentOn => 'Incident on';

	/// en: 'Filed'
	String get filed => 'Filed';

	/// en: 'What happened'
	String get description => 'What happened';

	/// en: 'Outcome'
	String get outcome => 'Outcome';

	/// en: 'History'
	String get history => 'History';

	/// en: 'Reviewing, resolving or dismissing a complaint is done on the HR portal.'
	String get manageOnWeb => 'Reviewing, resolving or dismissing a complaint is done on the HR portal.';

	/// en: 'File a complaint'
	String get formTitle => 'File a complaint';

	/// en: 'Complaint filed'
	String get filedToast => 'Complaint filed';

	/// en: 'Loading staff…'
	String get loadingPeople => 'Loading staff…';

	/// en: 'Add someone'
	String get addPerson => 'Add someone';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Pick who is making the complaint.'
	String get complainantRequired => 'Pick who is making the complaint.';

	/// en: 'Pick who it is about (not the person making it).'
	String get subjectsRequired => 'Pick who it is about (not the person making it).';

	/// en: 'Describe the complaint.'
	String get descriptionRequired => 'Describe the complaint.';

	/// en: 'Pick a day no later than today.'
	String get dateInvalid => 'Pick a day no later than today.';

	/// en: 'Optional'
	String get optional => 'Optional';

	Map<String, String> get status => {
		'open': 'Open',
		'under_review': 'Under review',
		'resolved': 'Resolved',
		'dismissed': 'Dismissed',
	};

	/// en: 'Pick a member of staff'
	String get pickPerson => 'Pick a member of staff';
}

// Path: staffPortal.today
class Translations$staffPortal$today$en {
	Translations$staffPortal$today$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{date} · {campus}'
	String get dateLine => '{date} · {campus}';

	/// en: 'in college now'
	String get inNow => 'in college now';

	/// en: '(one) {of {total} student} (other) {of {total} students}'
	String ofStudents({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'of {total} student',
		other: 'of {total} students',
	);

	/// en: '(one) {{inNow} of 1 student is in college now} (other) {{inNow} of {n} students are in college now}'
	String figureLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{inNow} of 1 student is in college now',
		other: '{inNow} of {n} students are in college now',
	);

	/// en: '(one) {decision waiting on you} (other) {decisions waiting on you}'
	String waitingFigure({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'decision waiting on you',
		other: 'decisions waiting on you',
	);

	/// en: 'Nothing is waiting on you'
	String get nothingFigure => 'Nothing is waiting on you';

	/// en: 'Counted at {time}'
	String get asOf => 'Counted at {time}';

	/// en: 'By programme'
	String get boardTitle => 'By programme';

	/// en: 'Tap a figure to see who.'
	String get boardHint => 'Tap a figure to see who.';

	/// en: 'Waiting on you'
	String get waitingTitle => 'Waiting on you';

	/// en: 'Nothing is waiting on you right now.'
	String get nothingWaiting => 'Nothing is waiting on you right now.';

	/// en: 'Registers so far'
	String get registerTitle => 'Registers so far';

	/// en: '{percent}% attended'
	String get registerPercent => '{percent}% attended';

	/// en: 'No class marked yet'
	String get registerNone => 'No class marked yet';

	/// en: '(one) {{marked} of 1 class marked} (other) {{marked} of {n} classes marked}'
	String registerMarked({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{marked} of 1 class marked',
		other: '{marked} of {n} classes marked',
	);

	/// en: 'Admissions today'
	String get admissionsTitle => 'Admissions today';

	/// en: 'in the pipeline'
	String get pipeline => 'in the pipeline';

	/// en: 'interviews today'
	String get interviews => 'interviews today';

	/// en: 'offers to approve'
	String get offers => 'offers to approve';

	/// en: 'ready to enrol'
	String get toEnrol => 'ready to enrol';

	/// en: 'Find a student'
	String get findStudent => 'Find a student';

	/// en: 'Couldn't load today'
	String get loadFailed => 'Couldn\'t load today';

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	/// en: 'Open'
	String get openOffice => 'Open';
}

// Path: staffPortal.bucket
class Translations$staffPortal$bucket$en {
	Translations$staffPortal$bucket$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In'
	String get inNow => 'In';

	/// en: 'Left'
	String get out => 'Left';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Not in'
	String get absent => 'Not in';

	/// en: 'On leave'
	String get leave => 'On leave';
}

// Path: staffPortal.waiting
class Translations$staffPortal$waiting$en {
	Translations$staffPortal$waiting$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 leave request} (other) {{n} leave requests}'
	String leave({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 leave request',
		other: '{n} leave requests',
	);

	/// en: '(one) {1 Peer Learning tutor} (other) {{n} Peer Learning tutors}'
	String tutor({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 Peer Learning tutor',
		other: '{n} Peer Learning tutors',
	);

	/// en: '(one) {1 CRP appeal} (other) {{n} CRP appeals}'
	String crpAppeal({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 CRP appeal',
		other: '{n} CRP appeals',
	);

	/// en: '(one) {1 staff leave request} (other) {{n} staff leave requests}'
	String staffLeave({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 staff leave request',
		other: '{n} staff leave requests',
	);

	/// en: '(one) {1 offer to approve} (other) {{n} offers to approve}'
	String admOffer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 offer to approve',
		other: '{n} offers to approve',
	);

	/// en: '(one) {1 instalment plan} (other) {{n} instalment plans}'
	String admPlan({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 instalment plan',
		other: '{n} instalment plans',
	);

	/// en: '(one) {1 proposed rejection} (other) {{n} proposed rejections}'
	String admRejection({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 proposed rejection',
		other: '{n} proposed rejections',
	);

	/// en: '(one) {1 interviewer request} (other) {{n} interviewer requests}'
	String admInterviewer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 interviewer request',
		other: '{n} interviewer requests',
	);

	/// en: '(one) {1 other request} (other) {{n} other requests}'
	String other({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 other request',
		other: '{n} other requests',
	);
}

// Path: staffPortal.board
class Translations$staffPortal$board$en {
	Translations$staffPortal$board$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In college now'
	String get titleIn => 'In college now';

	/// en: 'Left today'
	String get titleOut => 'Left today';

	/// en: 'Marked late today'
	String get titleLate => 'Marked late today';

	/// en: 'Not in today'
	String get titleAbsent => 'Not in today';

	/// en: 'On leave today'
	String get titleLeave => 'On leave today';

	/// en: 'All students'
	String get everyone => 'All students';

	/// en: 'No one right now.'
	String get empty => 'No one right now.';

	/// en: 'In since {time}'
	String get atIn => 'In since {time}';

	/// en: 'Left at {time}'
	String get atOut => 'Left at {time}';

	/// en: '(one) {{total} student} (other) {{total} students}'
	String count({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '{total} student',
		other: '{total} students',
	);

	/// en: 'Couldn't load the list'
	String get loadFailed => 'Couldn\'t load the list';
}

// Path: staffPortal.approvals
class Translations$staffPortal$approvals$en {
	Translations$staffPortal$approvals$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Approvals'
	String get title => 'Approvals';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Leave'
	String get kindLeave => 'Leave';

	/// en: 'Peer tutors'
	String get kindTutor => 'Peer tutors';

	/// en: 'CRP appeals'
	String get kindCrp => 'CRP appeals';

	/// en: 'Staff leave'
	String get kindStaffLeave => 'Staff leave';

	/// en: 'Nothing waiting on you'
	String get empty => 'Nothing waiting on you';

	/// en: 'Requests you decide show up here as they come in.'
	String get emptyBody => 'Requests you decide show up here as they come in.';

	/// en: 'You don't decide requests'
	String get noneToDecide => 'You don\'t decide requests';

	/// en: 'Leave, Peer Learning, CRP and admissions decisions belong to other roles.'
	String get noneToDecideBody => 'Leave, Peer Learning, CRP and admissions decisions belong to other roles.';

	/// en: 'Couldn't load approvals'
	String get loadFailed => 'Couldn\'t load approvals';

	/// en: '(one) {1 day} (other) {{n} days}'
	String days({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 day',
		other: '{n} days',
	);

	/// en: 'half a day'
	String get halfDay => 'half a day';

	/// en: 'Wants to tutor {subject}'
	String get tutorLine => 'Wants to tutor {subject}';

	/// en: 'Asked {when}'
	String get asked => 'Asked {when}';

	/// en: 'by email from a parent'
	String get viaParentEmail => 'by email from a parent';

	/// en: 'by a guardian'
	String get viaGuardian => 'by a guardian';

	/// en: 'by the student'
	String get viaStudent => 'by the student';

	/// en: 'Missed assessment'
	String get missedAssessment => 'Missed assessment';

	/// en: 'Staff'
	String get staffAudience => 'Staff';

	/// en: 'Student'
	String get studentAudience => 'Student';

	/// en: 'Decide this one on the web portal.'
	String get unknownKind => 'Decide this one on the web portal.';

	/// en: 'Leave'
	String get rowLeave => 'Leave';

	/// en: 'Peer tutor'
	String get rowTutor => 'Peer tutor';

	/// en: 'CRP appeal'
	String get rowCrp => 'CRP appeal';

	/// en: 'Staff leave'
	String get rowStaffLeave => 'Staff leave';

	/// en: 'Offers'
	String get kindAdmOffer => 'Offers';

	/// en: 'Instalment plans'
	String get kindAdmPlan => 'Instalment plans';

	/// en: 'Rejections'
	String get kindAdmRejection => 'Rejections';

	/// en: 'Interviewers'
	String get kindAdmInterviewer => 'Interviewers';

	/// en: 'Offer'
	String get rowAdmOffer => 'Offer';

	/// en: 'Instalment plan'
	String get rowAdmPlan => 'Instalment plan';

	/// en: 'Proposed rejection'
	String get rowAdmRejection => 'Proposed rejection';

	/// en: 'Wants to interview'
	String get rowAdmInterviewer => 'Wants to interview';

	/// en: 'On hold'
	String get onHold => 'On hold';

	/// en: '{pct} in scholarships'
	String get scholarshipLine => '{pct} in scholarships';

	/// en: 'No scholarship'
	String get noScholarshipLine => 'No scholarship';

	/// en: 'Custom plan'
	String get customPlan => 'Custom plan';
}

// Path: staffPortal.decide
class Translations$staffPortal$decide$en {
	Translations$staffPortal$decide$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave request'
	String get titleLeave => 'Leave request';

	/// en: 'Peer Learning tutor'
	String get titleTutor => 'Peer Learning tutor';

	/// en: 'CRP appeal'
	String get titleCrp => 'CRP appeal';

	/// en: 'Staff leave request'
	String get titleStaffLeave => 'Staff leave request';

	/// en: 'Student'
	String get student => 'Student';

	/// en: 'Staff member'
	String get staffMember => 'Staff member';

	/// en: 'Dates'
	String get dates => 'Dates';

	/// en: 'Reason given'
	String get reason => 'Reason given';

	/// en: 'Asked'
	String get asked => 'Asked';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'How it came'
	String get route => 'How it came';

	/// en: 'Programme'
	String get programme => 'Programme';

	/// en: 'Group'
	String get group => 'Group';

	/// en: 'Withdrawn on'
	String get withdrawnOn => 'Withdrawn on';

	/// en: 'Why they were withdrawn'
	String get withdrawalReason => 'Why they were withdrawn';

	/// en: 'Grounds of appeal'
	String get grounds => 'Grounds of appeal';

	/// en: 'Filed by'
	String get filedBy => 'Filed by';

	/// en: 'The student'
	String get filedByStudent => 'The student';

	/// en: 'A guardian'
	String get filedByGuardian => 'A guardian';

	/// en: 'Leave type'
	String get leaveType => 'Leave type';

	/// en: 'A supporting document is attached. Open it on the web portal.'
	String get document => 'A supporting document is attached. Open it on the web portal.';

	/// en: 'Asked on or after the first day'
	String get late => 'Asked on or after the first day';

	/// en: 'Band'
	String get band => 'Band';

	/// en: 'Running average'
	String get average => 'Running average';

	/// en: 'Attendance in the subject'
	String get attendance => 'Attendance in the subject';

	/// en: 'Rules them out'
	String get blocks => 'Rules them out';

	/// en: 'Not yet'
	String get noFigure => 'Not yet';

	/// en: 'If you approve'
	String get ifApprove => 'If you approve';

	/// en: 'If you uphold it'
	String get ifUphold => 'If you uphold it';

	/// en: 'If you decline'
	String get ifDecline => 'If you decline';

	/// en: 'If you don't uphold it'
	String get ifReject => 'If you don\'t uphold it';

	/// en: 'Their classes on these days are marked Excused (on leave), so the days don't count against their attendance. The student and their guardians are told.'
	String get effectLeave => 'Their classes on these days are marked Excused (on leave), so the days don\'t count against their attendance. The student and their guardians are told.';

	/// en: 'An assessment falls on these days, so approving also excuses the missed assessment. Only the Head of Academics decides this.'
	String get effectLeaveAssessment => 'An assessment falls on these days, so approving also excuses the missed assessment. Only the Head of Academics decides this.';

	/// en: '{name} can set up Peer Learning classes in {subject}. The student is told.'
	String get effectTutor => '{name} can set up Peer Learning classes in {subject}. The student is told.';

	/// en: '{name} is back in {group}, and the classes missed before the withdrawal stay missed. The family is told by email. Finance's refund to-do is not undone: tell them.'
	String get effectCrp => '{name} is back in {group}, and the classes missed before the withdrawal stay missed. The family is told by email. Finance\'s refund to-do is not undone: tell them.';

	/// en: 'These days are marked Excused for {name} and the working days come off their {type} balance. They are told.'
	String get effectStaffLeave => 'These days are marked Excused for {name} and the working days come off their {type} balance. They are told.';

	/// en: 'The days stay as they are marked. The student and their guardians are told.'
	String get declineLeave => 'The days stay as they are marked. The student and their guardians are told.';

	/// en: 'The student is told it wasn't approved.'
	String get declineTutor => 'The student is told it wasn\'t approved.';

	/// en: 'The withdrawal stands. The family is told by email.'
	String get declineCrp => 'The withdrawal stands. The family is told by email.';

	/// en: 'Their attendance stays as it is. They are told.'
	String get declineStaffLeave => 'Their attendance stays as it is. They are told.';

	/// en: 'Note for the office (optional)'
	String get noteLeave => 'Note for the office (optional)';

	/// en: 'Never shown to the family'
	String get noteLeaveHint => 'Never shown to the family';

	/// en: 'Note (optional)'
	String get noteOptional => 'Note (optional)';

	/// en: 'Your decision'
	String get noteCrp => 'Your decision';

	/// en: 'The family reads this, whichever way you decide.'
	String get noteCrpHint => 'The family reads this, whichever way you decide.';

	/// en: 'Write your decision before sending it.'
	String get noteCrpRequired => 'Write your decision before sending it.';

	/// en: 'Approve'
	String get approve => 'Approve';

	/// en: 'Decline'
	String get decline => 'Decline';

	/// en: 'Uphold'
	String get uphold => 'Uphold';

	/// en: 'Don't uphold'
	String get reject => 'Don\'t uphold';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Declined'
	String get declined => 'Declined';

	/// en: 'Appeal upheld'
	String get upheld => 'Appeal upheld';

	/// en: 'Appeal not upheld'
	String get rejected => 'Appeal not upheld';

	/// en: 'Their balance is short'
	String get shortTitle => 'Their balance is short';

	/// en: 'Approve anyway'
	String get approveAnyway => 'Approve anyway';

	/// en: 'Not now'
	String get keepPending => 'Not now';

	/// en: 'Admissions offer'
	String get titleAdmOffer => 'Admissions offer';

	/// en: 'Instalment plan'
	String get titleAdmPlan => 'Instalment plan';

	/// en: 'Proposed rejection'
	String get titleAdmRejection => 'Proposed rejection';

	/// en: 'Interviewer request'
	String get titleAdmInterviewer => 'Interviewer request';

	/// en: 'Applicant'
	String get applicant => 'Applicant';

	/// en: 'Applying for'
	String get applyingFor => 'Applying for';

	/// en: 'Version'
	String get version => 'Version';

	/// en: 'Sent for approval'
	String get sentForApproval => 'Sent for approval';

	/// en: 'Scholarships'
	String get scholarships => 'Scholarships';

	/// en: 'In scholarships'
	String get scholarshipTotal => 'In scholarships';

	/// en: 'None'
	String get noScholarship => 'None';

	/// en: 'Due now'
	String get dueNow => 'Due now';

	/// en: 'Monthly'
	String get monthly => 'Monthly';

	/// en: 'Fees after scholarships'
	String get fees => 'Fees after scholarships';

	/// en: '{net} (from {gross})'
	String get feeLine => '{net} (from {gross})';

	/// en: 'Condition'
	String get condition => 'Condition';

	/// en: 'Reply by'
	String get replyBy => 'Reply by';

	/// en: 'No deadline'
	String get noDeadline => 'No deadline';

	/// en: 'You put it on hold'
	String get heldNote => 'You put it on hold';

	/// en: 'Asked again by the Admission Manager'
	String get askedAgain => 'Asked again by the Admission Manager';

	/// en: 'Plan'
	String get plan => 'Plan';

	/// en: 'Why it was proposed'
	String get proposedReason => 'Why it was proposed';

	/// en: 'No reason given'
	String get noReason => 'No reason given';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'What they said'
	String get requestNote => 'What they said';

	/// en: 'Asked to interview applicants'
	String get interviewerFallback => 'Asked to interview applicants';

	/// en: 'To change the scholarships, conditions or subjects, edit the offer on the web portal.'
	String get editOnWeb => 'To change the scholarships, conditions or subjects, edit the offer on the web portal.';

	/// en: 'If you hold it'
	String get ifHold => 'If you hold it';

	/// en: 'If you confirm it'
	String get ifConfirm => 'If you confirm it';

	/// en: 'If you overturn it'
	String get ifOverturn => 'If you overturn it';

	/// en: 'The offer goes back to the Admission Manager, who sends it to {name}'s family. Until it's sent you can undo the approval on the web portal.'
	String get effectAdmOffer => 'The offer goes back to the Admission Manager, who sends it to {name}\'s family. Until it\'s sent you can undo the approval on the web portal.';

	/// en: 'The offer stays with you, not approved and not returned. The Admission Manager sees your reason and can ask you again.'
	String get declineAdmOffer => 'The offer stays with you, not approved and not returned. The Admission Manager sees your reason and can ask you again.';

	/// en: '{name}'s amount due now is split as the plan says. The family is told.'
	String get effectAdmPlan => '{name}\'s amount due now is split as the plan says. The family is told.';

	/// en: 'The plan is dropped and the amount stays due at once. The family is told.'
	String get declineAdmPlan => 'The plan is dropped and the amount stays due at once. The family is told.';

	/// en: '{name}'s application is rejected and the family is sent the outcome.'
	String get effectAdmRejection => '{name}\'s application is rejected and the family is sent the outcome.';

	/// en: 'The rejection is overturned and the application carries on.'
	String get declineAdmRejection => 'The rejection is overturned and the application carries on.';

	/// en: '{name} can interview applicants. They are told.'
	String get effectAdmInterviewer => '{name} can interview applicants. They are told.';

	/// en: 'They are told the request was declined.'
	String get declineAdmInterviewer => 'They are told the request was declined.';

	/// en: 'Why you're holding it'
	String get noteHold => 'Why you\'re holding it';

	/// en: 'The Admission Manager is told. Needed only to hold the offer.'
	String get noteHoldHint => 'The Admission Manager is told. Needed only to hold the offer.';

	/// en: 'Say why you're holding the offer.'
	String get noteHoldRequired => 'Say why you\'re holding the offer.';

	/// en: 'Hold'
	String get hold => 'Hold';

	/// en: 'Confirm rejection'
	String get confirmRejection => 'Confirm rejection';

	/// en: 'Overturn'
	String get overturn => 'Overturn';

	/// en: 'Offer on hold'
	String get held => 'Offer on hold';

	/// en: 'Rejection confirmed'
	String get rejectionConfirmed => 'Rejection confirmed';

	/// en: 'Rejection overturned'
	String get overturned => 'Rejection overturned';
}

// Path: staffPortal.find
class Translations$staffPortal$find$en {
	Translations$staffPortal$find$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find'
	String get title => 'Find';

	/// en: 'Name or student ID'
	String get searchHint => 'Name or student ID';

	/// en: 'Search by a student's name or student ID.'
	String get prompt => 'Search by a student\'s name or student ID.';

	/// en: 'No student matches “{query}”.'
	String get noResults => 'No student matches “{query}”.';

	/// en: 'Couldn't search'
	String get failed => 'Couldn\'t search';

	/// en: 'Finding students isn't part of your role.'
	String get notAllowed => 'Finding students isn\'t part of your role.';
}

// Path: staffPortal.student
class Translations$staffPortal$student$en {
	Translations$staffPortal$student$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student'
	String get title => 'Student';

	/// en: '{id} · {status}'
	String get idLine => '{id} · {status}';

	/// en: 'Contact'
	String get contact => 'Contact';

	/// en: 'No phone or email on record.'
	String get noContact => 'No phone or email on record.';

	/// en: 'Guardians'
	String get guardians => 'Guardians';

	/// en: 'No guardian on record.'
	String get noGuardians => 'No guardian on record.';

	/// en: 'Primary contact'
	String get primary => 'Primary contact';

	/// en: 'Overall attendance'
	String get attendance => 'Overall attendance';

	/// en: 'Discipline'
	String get discipline => 'Discipline';

	/// en: 'No discipline records.'
	String get disciplineNone => 'No discipline records.';

	/// en: '(one) {1 record} (other) {{n} records}'
	String disciplineCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 record',
		other: '{n} records',
	);

	/// en: '(one) {1 still open} (other) {{n} still open}'
	String disciplineOpen({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 still open',
		other: '{n} still open',
	);

	/// en: 'Fees'
	String get fees => 'Fees';

	/// en: 'Outstanding'
	String get outstanding => 'Outstanding';

	/// en: 'Billed'
	String get billed => 'Billed';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Alerts'
	String get alerts => 'Alerts';

	/// en: 'Couldn't load the student'
	String get loadFailed => 'Couldn\'t load the student';

	/// en: 'classes attended'
	String get classesAttended => 'classes attended';

	/// en: '{requirement}% needed in every subject'
	String get required => '{requirement}% needed in every subject';
}

// Path: staffPortal.me
class Translations$staffPortal$me$en {
	Translations$staffPortal$me$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Help & account'
	String get helpSection => 'Help & account';

	/// en: 'Portal help'
	String get helpdeskRow => 'Portal help';

	/// en: 'Notifications'
	String get notificationsRow => 'Notifications';

	/// en: 'Password & security'
	String get securityRow => 'Password & security';

	/// en: 'Office'
	String get officeSection => 'Office';

	/// en: 'Announcements'
	String get announcementsRow => 'Announcements';

	/// en: 'Admissions office'
	String get admissionsRow => 'Admissions office';

	/// en: 'Helpdesk queue'
	String get helpdeskQueueRow => 'Helpdesk queue';
}

// Path: form.errors.req
class Translations$form$errors$req$en {
	Translations$form$errors$req$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add your first name as on your B-Form.'
	String get first_name => 'Add your first name as on your B-Form.';

	/// en: 'Add your last name.'
	String get last_name => 'Add your last name.';

	/// en: 'Add your date of birth.'
	String get date_of_birth => 'Add your date of birth.';

	/// en: 'Choose one.'
	String get gender => 'Choose one.';

	/// en: 'Enter the 13-digit number from your B-Form or CNIC.'
	String get cnic => 'Enter the 13-digit number from your B-Form or CNIC.';

	/// en: 'Add a mobile number we can reach you on.'
	String get mobile => 'Add a mobile number we can reach you on.';

	/// en: 'Which other country?'
	String get other_nationality => 'Which other country?';

	/// en: 'Add your home address.'
	String get address => 'Add your home address.';

	/// en: 'Add your city.'
	String get city => 'Add your city.';

	/// en: 'Add your country.'
	String get country => 'Add your country.';

	/// en: 'Add at least one parent or guardian.'
	String get guardians => 'Add at least one parent or guardian.';

	/// en: 'Add a first name.'
	String get emg_first_name => 'Add a first name.';

	/// en: 'Add a last name.'
	String get emg_last_name => 'Add a last name.';

	/// en: 'How are they related to you?'
	String get emg_relation => 'How are they related to you?';

	/// en: 'Add their mobile.'
	String get emg_mobile => 'Add their mobile.';

	/// en: 'Tell us which school you're at.'
	String get school => 'Tell us which school you\'re at.';

	/// en: 'Add the campus name or address.'
	String get school_campus => 'Add the campus name or address.';

	/// en: 'Name your qualification.'
	String get qualification_other => 'Name your qualification.';

	/// en: 'Pick the year you joined.'
	String get studied_from => 'Pick the year you joined.';

	/// en: 'Pick the year you finish.'
	String get studied_until => 'Pick the year you finish.';

	/// en: 'Add the subjects you've sat or are sitting. Each result that's out needs its grade.'
	String get results => 'Add the subjects you\'ve sat or are sitting. Each result that\'s out needs its grade.';

	/// en: 'Choose at least 3 subjects.'
	String get subjects => 'Choose at least 3 subjects.';

	/// en: 'Choose one.'
	String get parent_relation => 'Choose one.';

	/// en: 'Add their first name.'
	String get parent_first_name => 'Add their first name.';

	/// en: 'Add their last name.'
	String get parent_last_name => 'Add their last name.';

	/// en: 'Enter their 13-digit CNIC number.'
	String get parent_cnic => 'Enter their 13-digit CNIC number.';

	/// en: 'We need a number to call about your interview.'
	String get parent_mobile => 'We need a number to call about your interview.';

	/// en: 'Add their email address.'
	String get parent_email => 'Add their email address.';

	/// en: 'Required.'
	String get other => 'Required.';
}

// Path: form.errors.format
class Translations$form$errors$format$en {
	Translations$form$errors$format$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter a mobile number (not a landline) for the chosen country. For Pakistan: 0300 1234567.'
	String get phone => 'Enter a mobile number (not a landline) for the chosen country. For Pakistan: 0300 1234567.';

	/// en: 'That doesn't look like an email address. Check for a typo, like name@example.com.'
	String get email => 'That doesn\'t look like an email address. Check for a typo, like name@example.com.';

	/// en: 'A CNIC or B-Form number has 13 digits, like 42101-1234567-8.'
	String get cnic => 'A CNIC or B-Form number has 13 digits, like 42101-1234567-8.';
}

// Path: student.attendance.marks
class Translations$student$attendance$marks$en {
	Translations$student$attendance$marks$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Absent'
	String get absent => 'Absent';

	/// en: 'Bunked'
	String get bunk => 'Bunked';

	/// en: 'Excused'
	String get excused => 'Excused';

	/// en: 'Suspended'
	String get suspended => 'Suspended';

	/// en: 'With staff'
	String get held => 'With staff';

	/// en: 'Marked'
	String get other => 'Marked';

	/// en: 'Not in class'
	String get notAttended => 'Not in class';
}

// Path: student.attendance.filter
class Translations$student$attendance$filter$en {
	Translations$student$attendance$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Missed'
	String get missed => 'Missed';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Excused'
	String get excused => 'Excused';
}

// Path: student.attendance.probationStatus
class Translations$student$attendance$probationStatus$en {
	Translations$student$attendance$probationStatus$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In force'
	String get active => 'In force';

	/// en: 'Release recommended'
	String get release_rec => 'Release recommended';

	/// en: 'Cleared'
	String get cleared => 'Cleared';

	/// en: 'Cleared {date}'
	String get clearedOn => 'Cleared {date}';

	/// en: 'Referred to the Dean'
	String get referred => 'Referred to the Dean';
}

// Path: student.appeals.status
class Translations$student$appeals$status$en {
	Translations$student$appeals$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Being decided'
	String get open => 'Being decided';

	/// en: 'Out of time'
	String get outOfTime => 'Out of time';

	/// en: 'Allowed'
	String get allowed => 'Allowed';

	/// en: 'Allowed in part'
	String get allowedInPart => 'Allowed in part';

	/// en: 'Dismissed'
	String get dismissed => 'Dismissed';
}

// Path: student.changes.form
class Translations$student$changes$form$en {
	Translations$student$changes$form$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New request'
	String get title => 'New request';

	/// en: 'Your submission is your consent; your parents are copied on the decision.'
	String get consent => 'Your submission is your consent; your parents are copied on the decision.';

	/// en: 'What are you asking for?'
	String get what => 'What are you asking for?';

	/// en: 'Add a subject'
	String get add => 'Add a subject';

	/// en: 'Keep every subject and join one more (up to five).'
	String get addHint => 'Keep every subject and join one more (up to five).';

	/// en: 'Drop a subject'
	String get drop => 'Drop a subject';

	/// en: 'Leave a subject and add nothing (at least three remain).'
	String get dropHint => 'Leave a subject and add nothing (at least three remain).';

	/// en: 'Change a subject'
	String get transition => 'Change a subject';

	/// en: 'Leave one subject and join another, decided together. Needed when you hold three.'
	String get transitionHint => 'Leave one subject and join another, decided together. Needed when you hold three.';

	/// en: 'Change teacher'
	String get teacher => 'Change teacher';

	/// en: 'Move to another section of the same subject.'
	String get teacherHint => 'Move to another section of the same subject.';

	/// en: 'Subject to leave'
	String get leave => 'Subject to leave';

	/// en: 'Subject to join'
	String get join => 'Subject to join';

	/// en: 'Second choice'
	String get second => 'Second choice';

	/// en: 'Tried if the first has no seat or clashes (Section 20).'
	String get secondHint => 'Tried if the first has no seat or clashes (Section 20).';

	/// en: 'None'
	String get none => 'None';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: '{name} (now {section})'
	String get subjectNow => '{name} (now {section})';

	/// en: 'Move to section'
	String get moveTo => 'Move to section';

	/// en: 'This subject has no other section open to your class.'
	String get noOtherSection => 'This subject has no other section open to your class.';

	/// en: 'This would leave fewer than three subjects. It is not refused here: it goes to the Dean, and fewer than three is not a full A-Level programme (Section 19). To leave a subject while holding three, choose Change a subject instead.'
	String get belowThree => 'This would leave fewer than three subjects. It is not refused here: it goes to the Dean, and fewer than three is not a full A-Level programme (Section 19). To leave a subject while holding three, choose Change a subject instead.';

	/// en: 'More than five subjects needs the Dean's permission (Section 19).'
	String get aboveFive => 'More than five subjects needs the Dean\'s permission (Section 19).';

	/// en: 'Why (your career goals and university requirements)'
	String get reason => 'Why (your career goals and university requirements)';

	/// en: 'Send the request'
	String get send => 'Send the request';

	/// en: 'Choose what the request needs first.'
	String get incomplete => 'Choose what the request needs first.';
}

// Path: student.changes.state
class Translations$student$changes$state$en {
	Translations$student$changes$state$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Refused'
	String get refused => 'Refused';

	/// en: 'Withdrawn'
	String get withdrawn => 'Withdrawn';

	/// en: 'In progress'
	String get inProgress => 'In progress';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Heuser',
			'app.tagline' => 'Where learning knows no limits',
			'common.retry' => 'Try again',
			'common.discardTitle' => 'Discard what you typed?',
			'common.discard' => 'Discard',
			'common.keepEditing' => 'Keep editing',
			'common.cancel' => 'Cancel',
			'common.kContinue' => 'Continue',
			'common.back' => 'Back',
			'common.save' => 'Save',
			'common.done' => 'Done',
			'common.ok' => 'OK',
			'common.close' => 'Close',
			'common.loading' => 'Loading…',
			'common.offline' => 'You\'re offline. We\'ll retry when you\'re back.',
			'common.somethingWentWrong' => 'Something went wrong. Please try again.',
			'common.signOut' => 'Sign out',
			'common.later' => 'Later',
			'common.remove' => 'Remove',
			'common.add' => 'Add',
			'common.edit' => 'Edit',
			'common.yes' => 'Yes',
			'common.no' => 'No',
			'common.notAdded' => 'Not added',
			'common.search' => 'Search',
			'common.noMatches' => 'No matches',
			'common.tryAgainLoad' => 'Could not load. Try again.',
			'common.choose' => 'Choose…',
			'common.more' => 'More',
			'errors.noConnection' => 'No internet connection. Check your connection and try again.',
			'errors.unreachable' => 'We can\'t reach the college right now. Please try again shortly.',
			'errors.timeout' => 'That took too long. Please try again.',
			'errors.sessionExpired' => 'Your session has ended. Please sign in again.',
			'errors.forbidden' => 'You don\'t have access to that.',
			'errors.notFound' => 'We couldn\'t find that.',
			'errors.invalid' => 'Please check the details and try again.',
			'errors.conflict' => 'That didn\'t go through. Please try again.',
			'errors.rateLimited' => 'Too many attempts. Please wait a minute and try again.',
			'errors.moduleDisabled' => 'The college has switched this part of the app off for now. Please check back later.',
			'errors.server' => 'The college\'s server had a problem. Please try again.',
			'errors.reauthenticate' => 'Please confirm it\'s you, then try again.',
			'errors.admissionsClosed' => 'Admissions are closed right now. Please check back later.',
			'appearance.title' => 'Appearance',
			'appearance.modeTitle' => 'Colour mode',
			'appearance.modeSystem' => 'System',
			'appearance.modeLight' => 'Light',
			'appearance.modeDark' => 'Dark',
			'appearance.presetTitle' => 'Theme',
			'appearance.presetHint' => 'Pick the palette you like. The college can change the default at any time.',
			'appearance.presetLocked' => 'Your college has chosen the theme for everyone.',
			'appearance.setByAdmin' => 'Set by college',
			'appearance.resetPreset' => 'Use the college default',
			'auth.welcomeTitle' => 'Your next step toward excellence',
			'auth.welcomeBody' => 'Apply to {name}, track your application and stay in touch with admissions.',
			'auth.signIn' => 'Sign in',
			'auth.createAccount' => 'Create account',
			'auth.continueWithGoogle' => 'Continue with Google',
			'auth.continueWithApple' => 'Continue with Apple',
			'auth.or' => 'or',
			'auth.email' => 'Email',
			'auth.emailHint' => 'you@example.com',
			'auth.password' => 'Password',
			'auth.passwordHint' => 'At least 8 characters',
			'auth.confirmPassword' => 'Confirm password',
			'auth.firstName' => 'First name',
			'auth.lastName' => 'Last name',
			'auth.cnic' => 'CNIC / B-Form',
			'auth.cnicHelper' => '13 digits, optional for now',
			'auth.phone' => 'Mobile number',
			'auth.forgotPassword' => 'Forgot password?',
			'auth.signInWithCode' => 'Email me a sign-in code instead',
			'auth.noAccount' => 'New to {name}?',
			'auth.haveAccount' => 'Already have an account?',
			'auth.termsNote' => 'By continuing you agree to the admissions terms of {name}.',
			'auth.signedOutServer' => 'You were signed out because your session ended.',
			'auth.signedOutOffline' => 'We couldn\'t reach the college to restore your session.',
			'auth.invalidEmail' => 'Enter a valid email address.',
			'auth.passwordTooShort' => 'Use at least 8 characters.',
			'auth.passwordsDiffer' => 'The passwords don\'t match.',
			'auth.verifyTitle' => 'Check your email',
			'auth.verifyBody' => 'We sent a 6-character code to {email}. Enter it below.',
			'auth.verifyCodeInvalid' => 'That code isn\'t right. Check it and try again.',
			'auth.resendCode' => 'Send a new code',
			'auth.codeSent' => 'A new code is on its way.',
			'auth.mfaTitle' => 'Two-step verification',
			'auth.mfaBody' => 'Enter the 6-digit code from your authenticator app.',
			'auth.mfaRecovery' => 'Use a recovery code',
			'auth.mfaRecoveryHint' => 'Recovery code',
			'auth.loginCodeTitle' => 'Sign in with a code',
			'auth.loginCodeBody' => 'We\'ll email you a one-time code so you don\'t need your password.',
			'auth.loginCodeSend' => 'Send code',
			'auth.loginCodeConfirmTitle' => 'Enter your code',
			'auth.loginCodeConfirmBody' => 'Type the code we emailed to {email}.',
			'auth.forgotTitle' => 'Reset your password',
			'auth.forgotBody' => 'Enter your email and we\'ll send you a link to set a new password.',
			'auth.forgotSend' => 'Send reset link',
			'auth.forgotSentTitle' => 'Check your inbox',
			'auth.forgotSentBody' => 'If an account exists for {email}, a reset link is on its way.',
			'auth.resetTitle' => 'Choose a new password',
			'auth.resetBody' => 'Pick something you\'ll remember. You\'ll sign in again afterwards.',
			'auth.resetSubmit' => 'Set password',
			'auth.resetDoneTitle' => 'Password updated',
			'auth.resetDoneBody' => 'Sign in with your new password.',
			'auth.resetInvalidKey' => 'This reset link is invalid or has expired.',
			'auth.choiceTitle' => 'Welcome, {name}',
			'auth.choiceBody' => 'We don\'t have an account for {email} yet. Would you like to apply for admission to {college}?',
			'auth.choiceApply' => 'Apply for admission',
			'auth.choiceNotMe' => 'Use a different account',
			'auth.noPortalTitle' => 'Nothing to show here yet',
			'auth.noPortalBody' => 'Your account doesn\'t have a mobile portal. Please use the web portal or contact the admissions office.',
			'auth.backToSignIn' => 'Back to sign in',
			'auth.googleFailed' => 'Google sign-in didn\'t complete.',
			'auth.appleFailed' => 'Sign in with Apple didn\'t complete.',
			'auth.codeFieldLabel' => 'Verification code',
			'shell.applications' => 'Applications',
			'shell.notifications' => 'Notifications',
			'shell.profile' => 'Profile',
			'shell.today' => 'Today',
			'shell.timetable' => 'Timetable',
			'shell.results' => 'Results',
			'shell.inbox' => 'Inbox',
			'shell.me' => 'Me',
			'shell.attendance' => 'Attendance',
			'shell.portal.apply' => 'Applications',
			'shell.portal.student' => 'Student portal',
			'shell.portal.parent' => 'Parent portal',
			'shell.portal.none' => 'No portal',
			'shell.portal.switchTitle' => 'Switch portal',
			'shell.portal.switchMessage' => 'Your account has more than one role. Each portal shows what that role needs.',
			'shell.portal.switchHint' => 'Switch portal',
			'shell.portal.alsoHave' => 'Also on this account: {portals}',
			'shell.portal.section' => 'Portal',
			'shell.portal.teacher' => 'Teacher portal',
			'shell.portal.staff' => 'Staff portal',
			'shell.classes' => 'Classes',
			'shell.homework' => 'Homework',
			'shell.approvals' => 'Approvals',
			'shell.find' => 'Find',
			'profile.title' => 'Profile',
			'profile.account' => 'Account',
			'profile.appearance' => 'Appearance',
			'profile.changePassword' => 'Change password',
			'profile.setPassword' => 'Set a password',
			'profile.about' => 'About',
			'profile.version' => 'Version {version}',
			'profile.signOutConfirmTitle' => 'Sign out?',
			'profile.signOutConfirmBody' => 'You\'ll need your email and password to sign back in.',
			'profile.offlineSnapshot' => 'Showing your last known details. We\'ll refresh when you\'re back online.',
			'profile.changePasswordBody' => 'Enter your current password, then the new one twice.',
			'profile.setPasswordBody' => 'You signed in with Google or Apple. Set a password to sign in with your email too.',
			'profile.currentPassword' => 'Current password',
			'profile.newPassword' => 'New password',
			'profile.currentPasswordNeeded' => 'Enter your current password.',
			'profile.passwordChanged' => 'Password saved.',
			'profile.security' => 'Security',
			'profile.appLock' => 'App lock',
			'profile.appLockSub' => 'Ask for your fingerprint, face or phone PIN when you open the app.',
			'profile.signOutUnsentTitle' => 'Some work hasn\'t been sent',
			'profile.signOutUnsentConfirm' => 'Sign out and delete it',
			'applications.title' => 'Your applications',
			'applications.emptyTitle' => 'No applications yet',
			'applications.emptyBody' => 'Start your application and we\'ll guide you through every step.',
			'applications.start' => 'Start an application',
			'applications.startAnother' => 'Start another application',
			'applications.copyFamilyTitle' => 'Copy family details?',
			'applications.copyFamilyBody' => 'Save time by copying parents, address and emergency contact from an earlier application.',
			'applications.copyFamilyFrom' => 'Copy from {name}',
			'applications.copyFamilyNone' => 'Start fresh',
			'applications.draft' => 'Draft',
			'applications.continueDraft' => 'Continue',
			'applications.track' => 'Track',
			'applications.stepOf' => 'Step {step} of 3',
			'applications.updated' => 'Updated {when}',
			'applications.justNow' => 'just now',
			'applications.minutesAgo' => '{n} min ago',
			'applications.hoursAgo' => '{n} h ago',
			'applications.daysAgo' => '{n} d ago',
			'applications.deleteDraft' => 'Delete draft',
			'applications.deleteDraftTitle' => 'Delete this draft?',
			'applications.deleteDraftBody' => 'Everything you\'ve typed in it will be gone.',
			'applications.deleted' => 'Draft deleted.',
			'applications.withdraw' => 'Withdraw',
			'applications.withdrawTitle' => 'Withdraw this application?',
			'applications.withdrawBody' => 'The office will be told. You can start a new application later.',
			'applications.withdrawn' => 'Application withdrawn.',
			'applications.closedTitle' => 'Admissions are closed',
			'applications.closedBody' => 'Applications are not being accepted right now. Please check back later.',
			'applications.loadFailedTitle' => 'Couldn\'t load your applications',
			'applications.levelAS' => 'AS Level · first year',
			'applications.levelA2' => 'A2 Level · joining second year',
			'applications.sentTitle' => 'Application sent',
			'applications.sentBody' => 'Thank you. We\'ll be in touch about your documents and interview.',
			'applications.trackerSoon' => 'Tracking arrives in the next update. Watch your email for now.',
			'notifications.title' => 'Notifications',
			'notifications.emptyTitle' => 'You\'re all caught up',
			'notifications.emptyBody' => 'New messages from the college will appear here.',
			'notifications.markAllRead' => 'Mark all read',
			'notifications.loadFailed' => 'Couldn\'t load your notifications',
			'notifications.open' => 'Open',
			'notifications.unreadA11y' => 'Unread',
			'notifications.today' => 'Today',
			'notifications.earlier' => 'Earlier',
			'notifications.dismiss' => 'Dismiss',
			'notifications.prefs.title' => 'Notifications',
			'notifications.prefs.row' => 'Notifications',
			'notifications.prefs.intro' => 'Choose how the college reaches you. A few messages are required and always arrive.',
			'notifications.prefs.loadFailed' => 'Couldn\'t load your notification settings',
			'notifications.prefs.sectionCollege' => 'From the college',
			'notifications.prefs.sectionClasses' => 'Classes and coursework',
			'notifications.prefs.sectionWellbeing' => 'Attendance and wellbeing',
			'notifications.prefs.sectionLibrary' => 'Library',
			'notifications.prefs.sectionHelpdesk' => 'Helpdesk',
			'notifications.prefs.inApp' => 'In the app',
			'notifications.prefs.push' => 'Push',
			'notifications.prefs.email' => 'Email',
			'notifications.prefs.notOffered' => 'The college doesn\'t send this one this way',
			'notifications.prefs.required' => 'Required by the college',
			'notifications.prefs.whenTitle' => 'When',
			'notifications.prefs.quietHours' => 'Quiet hours',
			'notifications.prefs.quietHoursBody' => 'No push alerts in these hours. Everything still lands in your inbox.',
			'notifications.prefs.from' => 'From',
			'notifications.prefs.until' => 'Until',
			'notifications.prefs.summary' => 'Summary',
			'notifications.prefs.summaryBody' => 'Get one roundup instead of every email.',
			'notifications.prefs.summaryOff' => 'Off',
			'notifications.prefs.summaryDaily' => 'Daily',
			'notifications.prefs.summaryWeekly' => 'Weekly',
			'notifications.prefs.sectionWard' => 'About your child',
			'notifications.prefs.sectionMoney' => 'Fees',
			'notifications.prefs.requiredPolicy' => 'Required by college policy',
			'notifications.prefs.sectionTeaching' => 'Your classes',
			'notifications.prefs.sectionStudents' => 'Your students',
			'notifications.prefs.sectionStaff' => 'You as staff',
			'form.steps.family' => 'You and your family',
			'form.steps.studies' => 'Your studies',
			'form.steps.review' => 'Check and send',
			'form.meta.family' => 'About 5 min',
			'form.meta.studies' => 'About 6 min',
			'form.meta.review' => 'About 4 min',
			'form.lede.family' => 'Who you are, where you live, and who we should contact.',
			'form.lede.studies' => 'Where you study now, how it\'s going, and what you\'d like to take here.',
			'form.lede.review' => 'Write a few lines, add what you have now, check your details, and send. Anything marked "later" won\'t hold you up.',
			'form.step' => 'Step',
			'form.of' => 'of',
			'form.finishLater' => 'Finish later',
			'form.sendApplication' => 'Send application',
			'form.sending' => 'Sending',
			'form.saved' => 'Saved',
			'form.savedJustNow' => 'Saved just now',
			'form.saving' => 'Saving…',
			'form.notSaved' => 'Not saved',
			'form.offlineSaved' => 'Saved on this phone. We\'ll send it when you\'re back online.',
			'form.fixMarked' => 'A few things still need you. They\'re marked in red.',
			'form.resumeTitle' => 'Resume unsaved changes?',
			'form.resumeBody' => 'You made changes on this phone that never reached the college. Continue with them, or go back to the saved copy.',
			'form.resumeYes' => 'Resume',
			'form.resumeNo' => 'Use saved copy',
			'form.leftToast' => 'Saved. Pick up where you left off any time from your applications.',
			'form.requiredLegend' => 'Fields marked * are required.',
			'form.optional' => 'optional',
			'form.prefilled' => 'from sign-in',
			'form.notListed' => 'Not listed? Enter it manually',
			'form.searchInstead' => 'Search the list instead',
			'form.typeNameHint' => 'Type the name',
			'form.about.title' => 'About you',
			'form.about.level' => 'Applying for',
			'form.about.firstName' => 'First name',
			'form.about.lastName' => 'Last name',
			'form.about.dob' => 'Date of birth',
			'form.about.gender' => 'Gender',
			'form.about.male' => 'Male',
			'form.about.female' => 'Female',
			'form.about.cnic' => 'B-Form or CNIC number',
			'form.about.cnicHint' => '42101-1234567-8',
			'form.about.religion' => 'Religion',
			'form.about.religionNone' => 'Prefer not to say',
			'form.about.mobile' => 'Your mobile',
			'form.about.email' => 'Email',
			'form.about.dual' => 'I hold dual nationality',
			'form.about.dualSub' => 'Only if you\'re a citizen of another country as well as Pakistan.',
			'form.about.otherNationality' => 'Other nationality',
			'form.about.photo' => 'Your picture',
			'form.about.photoHint' => 'Passport-style. A phone photo against a plain wall works.',
			'form.about.bform' => 'B-Form or CNIC copy',
			'form.about.bformHint' => 'A photo of the front is enough.',
			'form.address.title' => 'Where you live',
			'form.address.address' => 'Home address',
			'form.address.addressHint' => 'House, street, area',
			'form.address.country' => 'Country',
			'form.address.city' => 'City',
			'form.parents.title' => 'Parents',
			'form.parents.note' => 'One parent is enough to apply. Add the other now or later.',
			'form.parents.first' => 'Parent or guardian',
			'form.parents.second' => 'Second parent',
			'form.parents.addSecond' => 'Add second parent',
			'form.parents.relation' => 'They are your',
			'form.parents.firstName' => 'First name',
			'form.parents.lastName' => 'Last name',
			'form.parents.cnic' => 'CNIC number',
			'form.parents.mobile' => 'Mobile',
			'form.parents.email' => 'Email',
			'form.parents.marital' => 'Marital status',
			'form.parents.work' => 'Work',
			'form.parents.organisation' => 'Organisation',
			'form.parents.designation' => 'Designation',
			'form.emergency.title' => 'Emergency contact',
			'form.emergency.note' => 'Who we call if we can\'t reach you during the day.',
			'form.emergency.sameAs' => 'Same as my {relation}',
			'form.emergency.sameAsFirst' => 'Same as my first parent',
			'form.emergency.firstName' => 'First name',
			'form.emergency.lastName' => 'Last name',
			'form.emergency.relation' => 'Relation to you',
			'form.emergency.relationHint' => 'e.g. Uncle',
			'form.emergency.mobile' => 'Mobile',
			'form.emergency.cnic' => 'CNIC',
			'form.emergency.email' => 'Email',
			'form.siblings.toggle' => 'A brother or sister studies or studied at {name}',
			'form.siblings.sub' => 'Optional. It helps us link your family\'s records.',
			'form.siblings.name' => 'Name',
			'form.siblings.year' => 'Year or class at {name}',
			'form.siblings.yearHint' => 'e.g. A2, 2025',
			'form.siblings.addAnother' => 'Add another',
			'form.school.title' => 'Current school',
			'form.school.name' => 'School name',
			'form.school.nameHint' => 'Start typing',
			'form.school.manualHint' => 'Type your school\'s full name',
			'form.school.notListed' => 'My school isn\'t listed',
			'form.school.campus' => 'Campus / branch',
			'form.school.campusHint' => 'e.g. Gulshan Campus, or the address',
			'form.school.from' => 'Studied there from',
			'form.school.until' => 'Until',
			'form.school.year' => 'Year',
			'form.school.private' => 'I\'m a private candidate, not at a school',
			'form.school.qualification' => 'Qualification',
			'form.school.oLevel' => 'Cambridge O-Level',
			'form.school.matric' => 'Matric',
			'form.school.igcse' => 'IGCSE',
			'form.school.akuEb' => 'AKU-EB',
			'form.school.other' => 'Other',
			'form.school.whichQualification' => 'Which qualification?',
			'form.school.whichHint' => 'e.g. American High School Diploma',
			'form.school.percentage' => 'Overall percentage',
			'form.grades.title' => 'Your grades',
			'form.grades.note' => 'Two lists: papers whose results are out, then papers still to sit or whose results aren\'t out yet. A subject goes in one list only.',
			'form.grades.outTitle' => 'Results out',
			'form.grades.outNote' => 'Papers you\'ve already sat whose results are out: pick the grade you got.',
			'form.grades.outEmpty' => 'No results yet. Tap a subject below to add one.',
			'form.grades.awaitedTitle' => 'Still to sit, or results not out yet',
			'form.grades.awaitedNote' => 'Papers you haven\'t sat yet, or whose results aren\'t out: add the sitting and, if you have one, your expected grade.',
			'form.grades.awaitedEmpty' => 'Nothing here yet. Add the subjects you\'re still waiting on.',
			'form.grades.addedByYou' => 'added by you',
			'form.grades.month' => 'Month',
			'form.grades.year' => 'Year',
			'form.grades.expected' => 'Expected',
			'form.grades.quickAdd' => 'Quick add:',
			'form.grades.addAnother' => 'Add another subject',
			'form.grades.customOption' => 'My subject isn\'t listed…',
			'form.grades.customHint' => 'Type the subject, e.g. Marine Science',
			'form.grades.typeSubject' => 'Type the subject name.',
			'form.grades.alreadyListed' => '{name} is already in this list.',
			'form.grades.addedGrade' => '{name} added. Now tap its grade.',
			'form.grades.addedSitting' => '{name} added. Now add its sitting.',
			'form.grades.removeSubject' => 'Remove {name}',
			'form.grades.orLater' => 'Or later',
			'form.grades.resultPredicted' => 'Not out yet? Leave this, or attach a statement if you have one. We\'ll remind you when results are announced.',
			'form.grades.resultAttachHint' => 'Attach your results as combined statements (you can add more than one, for different sittings) or one file per subject — whichever you have. You can add more at any time.',
			'form.grades.combined' => 'Combined statement',
			'form.grades.combinedPlural' => 'Combined statements',
			'form.grades.attachCombined' => 'Attach combined result',
			'form.grades.addCombined' => 'Add another combined statement',
			'form.grades.or' => 'OR',
			'form.grades.perSubject' => 'One file per subject',
			'form.grades.awaitingSubjects' => 'Subjects still awaiting results',
			'form.grades.attachResult' => 'Attach result',
			'form.grades.midTerm' => 'Mid-term report',
			'form.grades.midTermHint' => 'Helps if your results aren\'t out yet.',
			'form.grades.attachReport' => 'Attach report',
			'form.subjects.title' => 'A-Level subjects you\'d like',
			'form.subjects.note' => 'Pick 3 to 5. You can change them after your counselling session.',
			'form.subjects.counter' => '{n} of {min}–{max}',
			'form.subjects.counterMax' => '{n} of {max} · the maximum',
			'form.subjects.teachers' => '{n} teachers',
			'form.subjects.noneOpen' => 'No subjects are open for this level yet.',
			'form.subjects.teacherNote' => 'Where a subject has more than one teacher, pick the one you\'d prefer. We\'ll place you with them if their class has a seat. You can switch later in the add/drop window.',
			'form.subjects.teacherFor' => 'Teacher for {subject}',
			'form.subjects.taughtBy' => 'Taught by {name}',
			'form.subjects.assigned' => 'Teacher assigned by the college',
			'form.subjects.future' => 'What might you study after?',
			'form.subjects.futureHint' => 'Helps our counsellors check your subjects fit the university route you want.',
			'form.subjects.futurePlaceholder' => 'Choose or type, e.g. Medicine, Computer Science, Law',
			'form.referee.title' => 'Referee',
			'form.referee.note' => 'A teacher who can recommend you. We\'ll only contact them if we need to.',
			'form.referee.toggle' => 'I\'d like to add a referee',
			'form.referee.sub' => 'Optional. Leave it off if you don\'t have one.',
			'form.referee.name' => 'Their name',
			'form.referee.nameHint' => 'e.g. Ms. Sana Ali',
			'form.referee.email' => 'Their email',
			'form.referee.emailHint' => 'Their organisation email is preferred.',
			'form.referee.organisation' => 'Organisation',
			'form.referee.organisationHint' => 'e.g. Beaconhouse School System',
			'form.referee.designation' => 'Designation',
			'form.referee.designationHint' => 'e.g. Head of Physics',
			'form.referee.letter' => 'Recommendation letter',
			'form.referee.letterHint' => 'If your referee has already written one. Otherwise we\'ll ask them.',
			'form.referee.attachLetter' => 'Attach letter',
			'form.beyond.title' => 'Beyond the classroom',
			'form.beyond.note' => 'Tap anything you do, add a line about it, and attach a certificate or letter if you have one.',
			'form.beyond.sports' => 'Sports',
			'form.beyond.otherSport' => 'Name the sport, e.g. Horse riding',
			'form.beyond.level' => '{name} level',
			'form.beyond.sportDetailsHint' => 'e.g. School team captain, 2 years',
			'form.beyond.activities' => 'Other activities',
			'form.beyond.otherActivity' => 'What else have you done? e.g. Hifz, Volunteer tutoring',
			'form.beyond.activityDetailsHint' => 'What did you do? e.g. Beach clean-up, 3 drives',
			'form.beyond.other' => '+ Other',
			'form.beyond.addedByYou' => 'Added by you. Tap to remove.',
			'form.beyond.typeSport' => 'Type the sport name.',
			'form.beyond.typeActivity' => 'Type the activity name.',
			'form.beyond.alreadyListed' => '{name} is already on the list, so we selected it.',
			'form.beyond.added' => '{name} added. Add a line about it below.',
			'form.beyond.certificate' => 'Certificate (optional)',
			'form.beyond.addMore' => 'Add more',
			'form.beyond.certificateLabel' => 'Certificate',
			'form.beyond.trial' => 'I\'d like a sports trial',
			'form.beyond.trialSub' => 'For a sports scholarship. You\'ll book a trial after you apply.',
			'form.beyond.more' => 'Anything else we should know?',
			'form.beyond.moreSub' => 'Special circumstances, extra qualifications, or anything the form doesn\'t cover.',
			'form.beyond.moreLabel' => 'Additional information',
			'form.statement.title' => 'Your statement',
			'form.statement.note' => 'Why {name}, and what you want from your A-Levels. Your interviewer reads this first.',
			'form.statement.words' => '{n} words · 80–300',
			'form.statement.word' => '1 word · 80–300',
			'form.statement.prompt1' => 'I want to study at {name} because…',
			'form.statement.prompt2' => 'The subject I enjoy most is…',
			'form.statement.prompt3' => 'After A-Levels, I hope to…',
			'form.documentsBlock.title' => 'Documents',
			'form.documentsBlock.needed' => '{n} marked "Before interview" are needed before your interview. Everything else can follow.',
			'form.documentsBlock.neededOne' => 'One, marked "Before interview", is needed before your interview. Everything else can follow.',
			'form.documentsBlock.none' => 'You can book your interview without these. Add them when you can.',
			'form.review.title' => 'Your details',
			'form.review.you' => 'You',
			'form.review.applyingFor' => 'Applying for',
			'form.review.name' => 'Name',
			'form.review.dob' => 'Date of birth',
			'form.review.gender' => 'Gender',
			'form.review.cnic' => 'B-Form / CNIC',
			'form.review.religion' => 'Religion',
			'form.review.mobile' => 'Mobile',
			'form.review.email' => 'Email',
			'form.review.dual' => 'Dual nationality',
			'form.review.home' => 'Home address',
			'form.review.parent' => 'Parent or guardian',
			'form.review.secondParent' => 'Second parent',
			'form.review.relation' => 'Relation',
			'form.review.maritalStatus' => 'Marital status',
			'form.review.work' => 'Work',
			'form.review.emergency' => 'Emergency contact',
			'form.review.contact' => 'Contact',
			'form.review.sameAs' => 'Same as {relation}',
			'form.review.siblings' => 'Siblings at {name}',
			'form.review.studies' => 'Studies',
			'form.review.school' => 'School',
			'form.review.privateCandidate' => 'Private candidate',
			'form.review.years' => 'Years',
			'form.review.qualification' => 'Qualification',
			'form.review.percentage' => 'Overall percentage',
			'form.review.results' => 'Results',
			'form.review.awaited' => 'awaited',
			'form.review.expected' => 'expected {grade}',
			'form.review.choices' => 'A-Level choices',
			'form.review.kWith' => '{subject} with {teacher}',
			'form.review.future' => 'Future study',
			'form.review.referee' => 'Referee',
			'form.review.beyond' => 'Beyond the classroom',
			'form.review.sports' => 'Sports',
			'form.review.activities' => 'Other activities',
			'form.review.trial' => 'Sports trial',
			'form.review.trialYes' => 'Yes, requested',
			'form.review.anythingElse' => 'Anything else',
			'form.review.statement' => 'Statement',
			'form.review.ownBusiness' => 'Own business',
			'form.review.notWorking' => 'Not working',
			'form.declaration.text' => 'I confirm the details are correct. I understand {name} may ask for original documents at enrollment, and that expected grades will be checked against final results.',
			'form.declaration.missing' => 'Please confirm before sending.',
			'form.declaration.tickFirst' => 'Tick the declaration first',
			'form.errors.req.first_name' => 'Add your first name as on your B-Form.',
			'form.errors.req.last_name' => 'Add your last name.',
			'form.errors.req.date_of_birth' => 'Add your date of birth.',
			'form.errors.req.gender' => 'Choose one.',
			'form.errors.req.cnic' => 'Enter the 13-digit number from your B-Form or CNIC.',
			'form.errors.req.mobile' => 'Add a mobile number we can reach you on.',
			'form.errors.req.other_nationality' => 'Which other country?',
			'form.errors.req.address' => 'Add your home address.',
			'form.errors.req.city' => 'Add your city.',
			'form.errors.req.country' => 'Add your country.',
			'form.errors.req.guardians' => 'Add at least one parent or guardian.',
			'form.errors.req.emg_first_name' => 'Add a first name.',
			'form.errors.req.emg_last_name' => 'Add a last name.',
			'form.errors.req.emg_relation' => 'How are they related to you?',
			'form.errors.req.emg_mobile' => 'Add their mobile.',
			'form.errors.req.school' => 'Tell us which school you\'re at.',
			'form.errors.req.school_campus' => 'Add the campus name or address.',
			'form.errors.req.qualification_other' => 'Name your qualification.',
			'form.errors.req.studied_from' => 'Pick the year you joined.',
			'form.errors.req.studied_until' => 'Pick the year you finish.',
			'form.errors.req.results' => 'Add the subjects you\'ve sat or are sitting. Each result that\'s out needs its grade.',
			'form.errors.req.subjects' => 'Choose at least 3 subjects.',
			'form.errors.req.parent_relation' => 'Choose one.',
			'form.errors.req.parent_first_name' => 'Add their first name.',
			'form.errors.req.parent_last_name' => 'Add their last name.',
			'form.errors.req.parent_cnic' => 'Enter their 13-digit CNIC number.',
			'form.errors.req.parent_mobile' => 'We need a number to call about your interview.',
			_ => null,
		} ?? switch (path) {
			'form.errors.req.parent_email' => 'Add their email address.',
			'form.errors.req.other' => 'Required.',
			'form.errors.format.phone' => 'Enter a mobile number (not a landline) for the chosen country. For Pakistan: 0300 1234567.',
			'form.errors.format.email' => 'That doesn\'t look like an email address. Check for a typo, like name@example.com.',
			'form.errors.format.cnic' => 'A CNIC or B-Form number has 13 digits, like 42101-1234567-8.',
			'form.errors.teacher' => 'Pick a teacher for {subject}.',
			'form.errors.teacherGeneric' => 'Pick a teacher for this subject.',
			'form.errors.statementShort' => 'Write at least 80 words. A few honest lines are better than a polished essay.',
			'form.errors.statementLong' => 'That\'s over 300 words. Trim it to the parts that matter most.',
			'documents.groups.beforeInterview' => 'Needed before your interview',
			'documents.groups.later' => 'Add when you have them',
			'documents.groups.certificates' => 'Certificates',
			'documents.groups.enrolment' => 'Needed at enrollment',
			'documents.pills.beforeInterview' => 'Before interview',
			'documents.pills.early' => 'Add when you can',
			'documents.pills.afterResults' => 'After results',
			'documents.pills.atEnrolment' => 'At enrollment',
			'documents.pills.optional' => 'Optional',
			'documents.pills.added' => 'Added',
			'documents.pills.checking' => 'Being checked',
			'documents.pills.received' => 'Received',
			'documents.pills.replace' => 'Replacement requested',
			'documents.pills.later' => 'Later',
			'documents.replaceSub' => 'The office asked for a clearer copy. Please upload it again.',
			'documents.upload' => 'Upload',
			'documents.replace' => 'Replace',
			'documents.later' => 'Later',
			'documents.remove' => 'Remove',
			'documents.sendNewCopy' => 'Send a new copy',
			'documents.addAnother' => 'Add another',
			'documents.uploading' => 'Uploading file',
			'documents.anotherOverallTitle' => 'Another overall result statement',
			'documents.anotherOverallSub' => 'For subjects from a later sitting. Each statement is kept.',
			'documents.earlierOne' => '1 earlier copy kept on your record',
			'documents.earlierMany' => '{n} earlier copies kept on your record',
			'documents.wasVerified' => 'was verified',
			'documents.replacementRequested' => 'replacement requested',
			'documents.replacedBefore' => 'replaced before checking',
			'documents.file' => 'File',
			'documents.resultTitle.matric' => 'Matric result card',
			'documents.resultTitle.igcse' => 'IGCSE result',
			'documents.resultTitle.akuEb' => 'AKU-EB result',
			'documents.resultTitle.caie' => 'CAIE result',
			'documents.resultSubPredicted' => 'Upload it when results are announced.',
			'documents.resultSubNow' => 'You can add it now or later.',
			'documents.resultAwaiting' => 'Awaiting result. Add it when it\'s announced, or send another combined statement.',
			'documents.pickTitle' => 'Add a file',
			'documents.camera' => 'Take a photo',
			'documents.gallery' => 'Choose a photo',
			'documents.pickFile' => 'Choose a file (PDF or image)',
			'documents.added' => '{name} added.',
			'documents.removed' => '{name} removed.',
			'documents.uploadFailed' => 'Could not upload the file.',
			'documents.removeFailed' => 'Could not remove the file.',
			'documents.certificateFor' => '{name} certificate',
			'documents.result' => 'Result',
			'documents.open' => 'View',
			'tracker.hi' => 'Hi {name}, here\'s where you are.',
			'tracker.hiThere' => 'Hi there, here\'s where you are.',
			'tracker.lede' => 'Everything happens here: interview, documents, offer, fees and enrollment.',
			'tracker.reference' => 'Reference',
			'tracker.copy' => 'Copy',
			'tracker.copied' => 'Reference copied.',
			'tracker.tabs.todo' => 'To do',
			'tracker.tabs.docs' => 'Documents',
			'tracker.tabs.form' => 'Application',
			'tracker.tabs.history' => 'History',
			'tracker.nothingLeft' => 'Nothing left to do on this application.',
			'tracker.docsHint' => 'Every file is checked by the admissions office. If they need a clearer copy, an upload button appears here. You can send a newer result slip at any time before your offer; earlier copies stay on your record.',
			'tracker.formHint' => 'A read-only copy of what you sent, exactly as the admissions office sees it. Contact the office if something needs correcting.',
			'tracker.historyEmpty' => 'Nothing yet.',
			'tracker.status.withdrawnTitle' => 'Application withdrawn',
			'tracker.status.withdrawnBody' => 'You withdrew this application on {date}. The admissions office has been told. To apply again, start a new application.',
			'tracker.status.anEarlierDate' => 'an earlier date',
			'tracker.status.notOfferedTitle' => 'We couldn\'t offer you a place',
			'tracker.status.notOfferedBody' => 'We\'re unable to offer you a place this time. Thank you for applying.',
			'tracker.status.closedTitle' => 'Application closed',
			'tracker.status.closedBody' => 'This application is closed. Contact the admissions office if you have questions.',
			'tracker.status.enrolledTitle' => 'Welcome to {name}',
			'tracker.status.enrolledBody' => 'You\'re enrolled. The college\'s Registration office will send your college login.',
			'tracker.status.registeredBody' => 'You\'re registered. Your college login is {collegeEmail}; the link to set its password went to {personalEmail}.',
			'tracker.status.deferredBody' => 'You\'re enrolled for {intake}. The college will register you when that year starts.',
			'tracker.status.studentSignIn' => 'Sign in as a student',
			'tracker.status.studentSignInHint' => 'Your student account is separate from this application account.',
			'tracker.status.readyTitle' => 'Place confirmed',
			'tracker.status.readyBody' => 'Paid and verified. The office is completing your enrollment.',
			'tracker.status.checkingTitle' => 'We\'re checking your payment',
			'tracker.status.checkingBody' => 'Finance is verifying your proof of payment. This page updates once it\'s done.',
			'tracker.status.payTitle' => 'Pay your fee voucher',
			'tracker.status.payRejectedBody' => 'Your last proof couldn\'t be verified. See the reason below and upload a new one.',
			'tracker.status.payBody' => 'Pay the voucher online or at the bank, then upload the screenshot or the bank\'s copy.',
			'tracker.status.offerExpiredTitle' => 'Your offer has expired',
			'tracker.status.offerExpiredBody' => 'Contact the admissions office if you\'d like it reconsidered.',
			'tracker.status.offerDeclinedTitle' => 'You declined the offer',
			'tracker.status.offerDeclinedBody' => 'The admissions office has been told. If you change your mind, contact them; they can make a new offer.',
			'tracker.status.offeredTitle' => 'You have an offer',
			'tracker.status.offeredBody' => 'Read your offer and accept it to get your fee voucher.',
			'tracker.status.trialTitle' => 'Your sports trial',
			'tracker.status.trialBody' => 'Book or attend your trial below. Each sport has its own trial calendar, separate from your interview.',
			'tracker.status.interviewDoneTitle' => 'Your interview is done',
			'tracker.status.interviewDoneBody' => 'The admissions office is making a decision. This usually takes about a week.',
			'tracker.status.bookedTitle' => 'Interview booked',
			'tracker.status.bookedBody' => 'See you on {when}. A reminder goes to you and your parent the day before.',
			'tracker.status.bookTitle' => 'Book your interview',
			'tracker.status.bookBody' => 'Pick a time that suits you and a parent.',
			'tracker.status.reviewingTitle' => 'We\'re reviewing your application',
			'tracker.status.reviewingMissing' => 'Add your {docs} so the office can check them before your interview.',
			'tracker.status.reviewingBody' => 'The admissions office is checking your details and documents. You can book your interview once they\'re cleared.',
			'tracker.status.and' => ' and ',
			'tracker.docsTask.title' => 'Documents',
			'tracker.docsTask.replace' => 'The office asked for a clearer copy of one document',
			'tracker.docsTask.blocking' => '{n} needed before your interview',
			'tracker.docsTask.toSend' => 'Still to send: {names}',
			'tracker.docsTask.andMore' => '{names} and {n} more',
			'tracker.docsTask.allIn' => 'Everything needed for now is in. Results-dependent ones can follow.',
			'tracker.docsTask.upload' => 'Upload',
			'tracker.docsTask.view' => 'View',
			'tracker.interview.title' => 'Interview',
			'tracker.interview.inProgress' => 'In progress, {when}',
			'tracker.interview.done' => 'Done, {when}',
			'tracker.interview.missed' => 'Missed. Contact the admissions office to arrange another time.',
			'tracker.interview.waitingTimes' => 'Your documents are checked. We\'ll email you when interview times open.',
			'tracker.interview.waitingDocs' => 'You\'ll be able to book once your documents are checked',
			'tracker.interview.booked' => 'Booked: {when}',
			'tracker.interview.choose' => 'Choose a time. A parent should come with you.',
			'tracker.interview.movedOnce' => 'You\'ve already moved it once. Contact the office to change it again.',
			'tracker.interview.notHappy' => 'Not happy with this time? You can move it once.',
			'tracker.interview.changeIt' => 'Change it',
			'tracker.interview.pickNew' => 'Pick a new time. You can move your interview once.',
			'tracker.interview.keep' => 'Keep {time}',
			'tracker.interview.noTimes' => 'No times are open right now. Check back soon.',
			'tracker.interview.confirmBookTitle' => 'Book this interview time?',
			'tracker.interview.confirmMoveTitle' => 'Move your interview?',
			'tracker.interview.confirmBook' => 'Book it',
			'tracker.interview.confirmMove' => 'Move it',
			'tracker.interview.confirmBookBody' => '{when}. A parent should come with you. You can move it once later if you need to.',
			'tracker.interview.confirmMoveBody' => '{when} instead of {old}. This uses your one change. After this, the office moves it for you.',
			'tracker.interview.bookedToast' => 'Booked. See you then.',
			'tracker.interview.movedToast' => 'Interview moved.',
			'tracker.slots.today' => 'Today · {date}',
			'tracker.slots.tomorrow' => 'Tomorrow · {date}',
			'tracker.slots.available' => '{n} slots available',
			'tracker.slots.availableOne' => '1 slot available',
			'tracker.slots.full' => 'Fully booked',
			'tracker.slots.places' => '{booked} of {total} booked · {left} left',
			'tracker.slots.left' => '{n} left',
			'tracker.slots.lastSelected' => 'Last selected',
			'tracker.trials.title' => 'Sports trial',
			'tracker.trials.forScholarship' => 'For the sports scholarship',
			'tracker.trials.skipped' => 'Trial skipped by the admissions office',
			'tracker.trials.booked' => 'Booked: {list}',
			'tracker.trials.done' => 'Done',
			'tracker.trials.skippedPill' => 'Skipped',
			'tracker.trials.notReleased' => 'We\'ll email you when trial timeslots open, then you can book one here.',
			'tracker.trials.noTimes' => 'No trial times yet.',
			'tracker.trials.kit' => 'Bring your sports kit. Each sport has its own trial calendar, separate from your interview.',
			'tracker.trials.calendar' => 'Each sport has its own trial calendar, separate from your interview.',
			'tracker.trials.confirmTitle' => 'Book the {sport} trial?',
			'tracker.trials.confirmBody' => '{when}. Bring your sports kit.',
			'tracker.trials.bookedToast' => 'Trial booked.',
			'tracker.aid.title' => 'Financial aid form',
			'tracker.aid.sent' => 'Sent. The admissions office will review it.',
			'tracker.aid.given' => 'Your interviewer has given you the financial aid form.',
			'tracker.aid.pending' => 'The form\'s questions are being finalised by the college; you\'ll be able to fill it in here.',
			'tracker.enrolled.title' => 'Enrolled',
			'tracker.enrolled.sub' => 'The college will be in touch about orientation',
			'tracker.enrolled.left' => 'Still to add before classes start: {docs}.',
			'tracker.enrolled.none' => 'Nothing left to add. You\'re all set.',
			'tracker.results.waitingTitle' => 'Results still to come',
			'tracker.results.title' => 'Your results',
			'tracker.results.hint' => 'When a result is out, tap the grade you got, then upload the result below. If a grade you sent is wrong, change it; the office checks it again and keeps the old one on record.',
			'tracker.results.expected' => 'expected {grade}',
			'tracker.results.resultOut' => 'Result out',
			'tracker.results.changeGrade' => 'Change grade',
			'tracker.results.saveGrade' => 'Save grade',
			'tracker.results.isOut' => 'Result is out',
			'tracker.results.savedToast' => 'Result saved. Upload its slip below.',
			'tracker.offer.waitingTitle' => 'Offer',
			'tracker.offer.waitingSub' => 'Usually within a week of your interview',
			'tracker.offer.title' => 'Your offer',
			'tracker.offer.accepted' => 'Accepted',
			'tracker.offer.declined' => 'You declined this offer',
			'tracker.offer.expired' => 'This offer has expired',
			'tracker.offer.summary' => '{level}, {cycle}',
			'tracker.offer.withScholarships' => '{summary}, with {list}',
			'tracker.offer.conditional' => '{summary} · conditional',
			'tracker.offer.respondBy' => 'Respond and pay by {date}',
			'tracker.offer.deadlinePassed' => 'Deadline passed',
			'tracker.offer.monthly' => '{label} (monthly)',
			'tracker.offer.scholarshipOn' => 'Scholarship on {label}',
			'tracker.offer.dueNow' => 'Due now',
			'tracker.offer.monthlyTotal' => 'Monthly',
			'tracker.offer.accept' => 'Accept offer',
			'tracker.offer.acceptTitle' => 'Accept this offer?',
			'tracker.offer.acceptBody' => 'You\'ll then pay {amount} and upload proof of payment to secure your place.',
			'tracker.offer.notYet' => 'Not yet',
			'tracker.offer.acceptedToast' => 'Offer accepted. Your fee voucher is ready.',
			'tracker.offer.letter' => 'Download letter',
			'tracker.offer.details' => 'Offer details',
			'tracker.offer.terms' => 'Terms and conditions',
			'tracker.offer.kWith' => '{course} with {teacher}',
			'tracker.offer.downloadFailed' => 'Could not open the file.',
			'tracker.offer.pillAccepted' => 'Accepted',
			'tracker.offer.pillDeclined' => 'Declined',
			'tracker.offer.pillExpired' => 'Expired',
			'tracker.offer.levelAS' => 'AS Level',
			'tracker.offer.levelA2' => 'A2 Level',
			'tracker.payment.title' => 'Fee payment',
			'tracker.payment.locked' => 'Your voucher appears when you accept the offer',
			'tracker.payment.paid' => 'Paid',
			'tracker.payment.due' => 'Pay online or at the bank, then upload the screenshot or the bank\'s copy',
			'tracker.payment.tuition' => 'Tuition voucher',
			'tracker.payment.tuitionPeriod' => 'Tuition voucher · {period}',
			'tracker.payment.instalment' => 'Instalment {n}',
			'tracker.payment.admission' => 'Admission fee voucher',
			'tracker.payment.amount' => 'Amount',
			'tracker.payment.payBy' => 'Pay by',
			'tracker.payment.partly' => 'We\'ve received {paid}. {left} is still due: pay it and upload the proof.',
			'tracker.payment.uploadAgain' => 'Please upload it again.',
			'tracker.payment.paidPill' => 'Paid · approved by finance',
			'tracker.payment.checkingPill' => 'Proof sent · being checked',
			'tracker.payment.voucher' => 'Download voucher',
			'tracker.payment.balanceVoucher' => 'Download balance voucher',
			'tracker.payment.online' => 'Paid online (screenshot)',
			'tracker.payment.bank' => 'Paid at the bank (bank copy)',
			'tracker.payment.upload' => 'Upload proof',
			'tracker.payment.again' => 'Upload again',
			'tracker.payment.another' => 'Send another copy',
			'tracker.payment.sentToast' => 'Proof sent. Finance will verify it.',
			'tracker.payment.uploading' => 'Uploading file',
			'tracker.stageSummary' => 'Stage {n} of {total}: {stage}',
			'tracker.stagesDone' => 'All {total} stages complete',
			'tracker.stagesEnded' => 'This application has ended',
			'tracker.taskState.todo' => 'To do',
			'tracker.taskState.done' => 'Done',
			'tracker.taskState.locked' => 'Not yet available',
			'tracker.slotAt' => '{day} at {time}',
			'lock.title' => 'Heuser is locked',
			'lock.body' => 'Unlock with your fingerprint, face or phone PIN.',
			'lock.unlock' => 'Unlock',
			'lock.reason' => 'Unlock Heuser',
			'lock.enableReason' => 'Confirm it is you to turn on app lock',
			'student.overall' => 'Overall attendance',
			'student.ofClasses' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{attended} of 1 class', other: '{attended} of {n} classes', ), 
			'student.percentSemantics' => 'Overall attendance {percent} percent',
			'student.notCounting' => 'Your percentage counts after {n} more classes',
			'student.noStanding' => 'Attendance figures will show here once term starts.',
			'student.until' => 'until {time}',
			'student.noClasses' => 'No classes today',
			'student.nextClass' => 'Next: {day} · {time} · {subject}',
			'student.today' => 'Today',
			'student.dayDone' => 'No more classes today',
			'student.classPlace' => '{subject} · {room}',
			'student.changed' => 'Changed',
			'student.extra' => 'Extra',
			'student.online' => 'Online',
			'student.gateIn' => 'In at {time}',
			'student.bySubject' => 'By subject',
			'student.colSubject' => 'Subject',
			'student.colHeld' => 'Held',
			'student.colPresent' => 'Present',
			'student.colPercent' => '%',
			'student.heldPresent' => '{held} held · {present} present',
			'student.belowLine' => 'Below {requirement}%',
			'student.flagOpen' => 'Flag · {level}%',
			'student.flagsTitle' => 'Flags',
			'student.flagNote' => '{level}%: {action}',
			'student.linesTitle' => 'What the lines mean',
			'student.lineNoteRequirement' => '{level}% (requirement): {action}',
			'student.countsAfter' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Counts after 1 more class', other: 'Counts after {n} more classes', ), 
			'student.belowHint' => '{subject} is below {requirement}%. Attend every class to recover.',
			'student.canMissNone' => 'Don\'t miss the next {subject} class: one more absence takes it below {threshold}%.',
			'student.canMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You can miss 1 more {subject} class and stay at {threshold}% or above.', other: 'You can miss {n} more {subject} classes and stay at {threshold}% or above.', ), 
			'student.refreshFailed' => 'Couldn\'t refresh. Showing what was loaded last.',
			'student.loadFailedTitle' => 'Couldn\'t load today',
			'student.restriction.calledToOffice' => 'You\'ve been called to an office',
			'student.restriction.suspended' => 'You are suspended',
			'student.restriction.portalFrozen' => 'Your portal is paused',
			'student.restriction.crpBlocked' => 'See the CRP Head',
			'student.restriction.unknown' => 'Your portal is restricted',
			'student.restriction.office' => 'Office',
			'student.restriction.reason' => 'Reason',
			'student.restriction.since' => 'Since',
			'student.restriction.pullToCheck' => 'Pull down to check again once it has been sorted.',
			'student.noFigure' => '–',
			'student.timetable.title' => 'Timetable',
			'student.timetable.previousWeek' => 'Previous week',
			'student.timetable.nextWeek' => 'Next week',
			'student.timetable.weekRange' => '{from} – {to}',
			'student.timetable.daySemantics' => '{day}',
			'student.timetable.daySemanticsClasses' => '{day}, has classes',
			'student.timetable.noClasses' => 'No classes on {day}',
			'student.timetable.nextDay' => 'Next classes: {day}',
			'student.timetable.noMoreThisWeek' => 'No more classes this week.',
			'student.timetable.roomTeacher' => '{room} · {teacher}',
			'student.timetable.ends' => 'until {time}',
			'student.timetable.cancelled' => 'Cancelled',
			'student.timetable.changed' => 'Changed',
			'student.timetable.extra' => 'Extra',
			'student.timetable.online' => 'Online',
			'student.timetable.crp' => 'CRP',
			'student.timetable.peerLearning' => 'Peer Learning',
			'student.timetable.guidedStudy' => 'Guided Study',
			'student.timetable.loadFailedTitle' => 'Couldn\'t load the timetable',
			'student.results.title' => 'Results',
			'student.results.comingUp' => 'Coming up',
			'student.results.marks' => 'Marks',
			'student.results.reports' => 'Reports',
			'student.results.transcript' => 'Transcript',
			'student.results.transcriptDetail' => 'Every year so far',
			'student.results.noUpcoming' => 'Nothing scheduled yet.',
			'student.results.noMarks' => 'No marks yet.',
			'student.results.noReports' => 'No reports issued yet.',
			'student.results.seat' => '{room} · Seat {seat}',
			'student.results.time' => '{from}–{to}',
			'student.results.outOf' => '{marks} / {max}',
			'student.results.percent' => '{percent}%',
			'student.results.remarked' => 'Re-marked',
			'student.results.excused' => 'Excused',
			'student.results.zero' => 'Zero',
			'student.results.notMarked' => 'Not marked',
			'student.results.issued' => '{period} · issued {date}',
			'student.results.openPdf' => 'Open PDF',
			'student.results.loadFailedTitle' => 'Couldn\'t load results',
			'student.fees.title' => 'Fees',
			'student.fees.row' => 'Fees',
			'student.fees.rowClear' => 'All paid',
			'student.fees.outstanding' => 'Outstanding',
			'student.fees.overdue' => 'Overdue {amount}',
			'student.fees.paid' => 'Paid',
			'student.fees.billed' => 'Billed',
			'student.fees.issued' => 'Issued {date}',
			'student.fees.due' => 'Due {date}',
			'student.fees.overdueLabel' => 'Overdue',
			'student.fees.net' => 'Net',
			'student.fees.concession' => 'Concession',
			'student.fees.paidLine' => 'Paid',
			'student.fees.outstandingLine' => 'Outstanding',
			'student.fees.payments' => 'Payments',
			'student.fees.paymentLine' => '{date} · {method}',
			'student.fees.receipt' => 'Receipt {number}',
			'student.fees.challan' => 'Bank challan (PDF)',
			'student.fees.empty' => 'No bills yet.',
			'student.fees.unavailableTitle' => 'Fee details aren\'t available in the app',
			'student.fees.unavailableBody' => 'Please contact the accounts office for your fee details.',
			'student.fees.loadFailedTitle' => 'Couldn\'t load your fees',
			'student.fees.account' => 'Account {number}',
			'student.idCard.title' => 'Student ID',
			'student.idCard.showAtGate' => 'Show at the gate',
			'student.idCard.open' => 'Open the ID card full screen',
			'student.idCard.stdId' => 'ID {id}',
			'student.idCard.barcodeMissing' => 'The barcode will show once you are online.',
			'student.idCard.noCardYet' => 'No barcode yet. Ask the ID card office.',
			'student.idCard.loadFailed' => 'Your ID card couldn\'t be loaded. Pull down to try again.',
			'student.idCard.close' => 'Close',
			'student.leave.title' => 'Leave',
			'student.leave.row' => 'Leave',
			'student.leave.ask' => 'Ask for leave',
			'student.leave.requests' => 'Requests',
			'student.leave.noRequests' => 'No leave requests yet.',
			'student.leave.absences' => 'Uninformed absences',
			'student.leave.noAbsences' => 'No uninformed absences.',
			'student.leave.days' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 day', other: '{n} days', ), 
			'student.leave.pending' => 'Pending',
			'student.leave.approved' => 'Approved',
			'student.leave.declined' => 'Declined',
			'student.leave.withdrawn' => 'Withdrawn',
			'student.leave.unknown' => 'Unknown',
			'student.leave.coversAssessment' => 'Covers an assessment · the Head of Academics decides',
			'student.leave.viaParent' => 'From a parent\'s email',
			'student.leave.afterAbsence' => 'Granted on documents after an absence',
			'student.leave.hasDocument' => 'Document attached',
			'student.leave.withdraw' => 'Withdraw',
			'student.leave.withdrawTitle' => 'Withdraw this request?',
			'student.leave.withdrawBody' => 'The request is cancelled. You can ask again if you still need the leave.',
			'student.leave.withdrawnToast' => 'Request withdrawn.',
			'student.leave.absenceOpen' => 'Open: the Academics Office is in touch',
			'student.leave.absenceNoContact' => 'No contact yet',
			'student.leave.absenceClosed' => 'Closed',
			'student.leave.documentsOn' => 'Documents received {date}',
			'student.leave.loadFailedTitle' => 'Couldn\'t load your leave',
			'student.leave.formTitle' => 'Ask for leave',
			'student.leave.from' => 'From',
			'student.leave.to' => 'To',
			'student.leave.reason' => 'Reason',
			'student.leave.reasonHint' => 'Why you need the leave',
			'student.leave.document' => 'Supporting document (optional)',
			'student.leave.addDocument' => 'Add a document',
			'student.leave.removeDocument' => 'Remove',
			'student.leave.send' => 'Send request',
			'student.leave.sent' => 'Request sent. The Dean or the Head of Academics decides.',
			'student.leave.formNote' => 'Leave is asked for before the day, so it can start tomorrow at the earliest.',
			'student.leave.pickDates' => 'Pick the dates.',
			'student.leave.tooSoon' => 'Leave can start tomorrow at the earliest.',
			'student.leave.endBeforeStart' => 'The leave has to end on or after the day it starts.',
			'student.leave.reasonRequired' => 'Say why the leave is needed.',
			'student.leave.reasonTooLong' => 'Keep the reason under 255 characters.',
			'student.leave.documentTooLarge' => 'The document must be under 5 MB.',
			'student.leave.runningCount' => 'Uninformed absence no. {n} this year',
			'student.leave.documentSent' => 'Sent {name} · {date}',
			'student.leave.documentsDue' => 'Documents by {date}',
			'student.leave.sendDocuments' => 'Send documents',
			'student.leave.askedBy' => 'Asked by: {who}',
			'student.counselling.title' => 'Counselling',
			'student.counselling.row' => 'Counselling',
			'student.counselling.yourCounsellor' => 'Your counsellor',
			'student.counselling.noCounsellor' => 'No counsellor assigned yet.',
			'student.counselling.waiting' => 'Waiting for your answer',
			'student.counselling.ifNot' => 'If not: {consequence}',
			'student.counselling.fromSession' => 'From your {type} session · {date}',
			'student.counselling.fromSessionTopic' => 'From your {type} session on {topic} · {date}',
			'student.counselling.due' => 'Due {date}',
			'student.counselling.answerPassed' => 'The time to answer has passed. Your counsellor will be in touch.',
			'student.counselling.answerBy' => 'Answer by {date}',
			'student.counselling.accept' => 'Accept',
			'student.counselling.reject' => 'Reject',
			'student.counselling.rejectTitle' => 'Reject this commitment',
			'student.counselling.rejectLabel' => 'Reason (optional)',
			'student.counselling.rejectHint' => 'Tell your counsellor why, if you like',
			'student.counselling.rejectSend' => 'Send',
			'student.counselling.acceptedToast' => 'Commitment accepted.',
			'student.counselling.rejectedToast' => 'Commitment rejected. Your counsellor will be in touch.',
			'student.counselling.comingUp' => 'Coming up',
			'student.counselling.noUpcoming' => 'No sessions planned.',
			'student.counselling.past' => 'Past sessions',
			'student.counselling.noPast' => 'No sessions yet.',
			'student.counselling.commitments' => 'Your commitments',
			'student.counselling.rejectedBecause' => 'You said: {reason}',
			'student.counselling.sessionLine' => '{type} · {topic}',
			'student.counselling.place' => '{time} · {place}',
			'student.counselling.heldOn' => 'Held {date}',
			'student.counselling.loadFailedTitle' => 'Couldn\'t load counselling',
			'student.beyondClass' => 'Beyond class',
			'student.crp.title' => 'Career Readiness',
			'student.crp.row' => 'Career Readiness Program',
			'student.crp.myPlaces' => 'My places',
			'student.crp.noPlaces' => 'You haven\'t joined a CRP yet.',
			'student.crp.apart' => 'CRP attendance is kept apart from your class attendance.',
			'student.crp.crpPercent' => 'CRP attendance',
			'student.crp.countsAfter' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Counts after 1 more class', other: 'Counts after {n} more classes', ), 
			'student.crp.attendedOf' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{attended} of 1 class', other: '{attended} of {n} classes', ), 
			'student.crp.feeDue' => 'Fee {amount}',
			'student.crp.payBy' => 'Pay the challan by {date} to keep the seat',
			'student.crp.leave' => 'Leave',
			'student.crp.leaveClosed' => 'Only a CRP Head can take you off now: two classes have been held.',
			'student.crp.leaveTitle' => 'Leave {crp}?',
			'student.crp.leaveBody' => 'You can leave before the group\'s second class. Refunds follow the CRP\'s rules.',
			'student.crp.leftToast' => 'You left {crp}.',
			'student.crp.withdrawn' => 'Withdrawn by the CRP Head',
			'student.crp.appealBy' => 'Appeal by {date}',
			'student.crp.appeal' => 'Appeal',
			'student.crp.appealTitle' => 'Appeal to the Head of Academics',
			'student.crp.appealLabel' => 'Why the withdrawal should be lifted',
			'student.crp.appealHint' => 'Explain what happened. Missed classes stay missed.',
			'student.crp.appealSend' => 'Send appeal',
			'student.crp.appealRequired' => 'Write the grounds for the appeal.',
			'student.crp.appealSent' => 'Appeal sent.',
			'student.crp.appealPending' => 'Appeal with the Head of Academics',
			'student.crp.appealUpheld' => 'Appeal upheld',
			'student.crp.appealDismissed' => 'Appeal not upheld',
			'student.crp.open' => 'Open for sign-up',
			'student.crp.noOpen' => 'No CRPs open for sign-up.',
			'student.crp.suits' => 'Suits your subjects',
			'student.crp.startsOn' => 'Starts {date}',
			'student.crp.closesOn' => 'Sign-up closes {date}',
			'student.crp.seatsLeft' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'Full', one: '1 seat left', other: '{n} seats left', ), 
			'student.crp.notOpenYet' => 'Sign-up isn\'t open',
			'student.crp.checking' => 'Checking your timetable…',
			'student.crp.allowed' => 'No clash with your classes.',
			'student.crp.joinFee' => 'The fee is {amount}. Your seat is held until you pay the challan.',
			'student.crp.join' => 'Join {group}',
			'student.crp.joinedToast' => 'You joined {crp}. Pay the challan to keep your seat.',
			'student.crp.tryAnother' => 'Try another group',
			'student.crp.loadFailedTitle' => 'Couldn\'t load Career Readiness',
			'student.peer.title' => 'Peer Learning',
			'student.peer.row' => 'Peer Learning',
			'student.peer.learnTab' => 'Join a class',
			'student.peer.tutorTab' => 'Tutor',
			'student.peer.learnIntro' => 'Classes run by other students in your subjects. They add to your lessons, never replace them.',
			'student.peer.noClasses' => 'No Peer Learning classes in your subjects right now.',
			'student.peer.byTutor' => '{subject} · with {tutor}',
			'student.peer.weekly' => '{day}s, {time} · {from} – {to}',
			'student.peer.once' => '{day} {from}, {time}',
			'student.peer.places' => '{joined} of {capacity} joined',
			'student.peer.youJoined' => 'You joined',
			'student.peer.leave' => 'Leave',
			'student.peer.leftToast' => 'You left the class.',
			'student.peer.checking' => 'Checking your timetable…',
			'student.peer.noClash' => 'Nothing you must attend is at this time.',
			'student.peer.join' => 'Join {title}',
			'student.peer.joinedToast' => 'You joined {title}. It\'s in your timetable.',
			'student.peer.blocked' => 'You can\'t tutor right now',
			'student.peer.tutorIntro' => 'Help others in a subject you\'re strong in. Your subject teacher, the Academic Manager or the Head of Academics decides.',
			'student.peer.yourPosts' => 'Your tutor posts',
			'student.peer.noPosts' => 'No tutor posts yet.',
			'student.peer.accept' => 'Accept',
			'student.peer.decline' => 'Decline',
			'student.peer.withdraw' => 'Withdraw',
			'student.peer.apply' => 'Apply to tutor',
			'student.peer.applyTitle' => 'Apply to be a Peer Learning tutor',
			'student.peer.subject' => 'Subject',
			'student.peer.note' => 'Why you\'d like to tutor it',
			'student.peer.noteHint' => 'A line or two',
			'student.peer.noteRequired' => 'Say in a line or two why you\'d like to tutor this subject.',
			'student.peer.send' => 'Send application',
			'student.peer.appliedToast' => 'Application sent.',
			'student.peer.acceptedToast' => 'You\'re a tutor now. Set up your first class.',
			'student.peer.declinedToast' => 'Offer declined.',
			'student.peer.withdrawnToast' => 'Withdrawn.',
			'student.peer.yourClasses' => 'Classes you run',
			'student.peer.noYourClasses' => 'No classes yet.',
			'student.peer.newClass' => 'New class',
			_ => null,
		} ?? switch (path) {
			'student.peer.rosterTitle' => 'Who joined',
			'student.peer.nobody' => 'Nobody has joined yet.',
			'student.peer.edit' => 'Edit',
			'student.peer.cancelClass' => 'Cancel class',
			'student.peer.cancelSession' => 'Cancel',
			'student.peer.cancelled' => 'Cancelled',
			'student.peer.cancelledBecause' => 'Cancelled: {reason}',
			'student.peer.reasonTitle' => 'Why is it cancelled?',
			'student.peer.reasonLabel' => 'Reason',
			'student.peer.reasonHint' => 'Everyone who joined is told straight away.',
			'student.peer.reasonRequired' => 'Give a short reason.',
			'student.peer.reasonSend' => 'Cancel it',
			'student.peer.editTitle' => 'Edit {title}',
			'student.peer.save' => 'Save',
			'student.peer.editedToast' => 'Class updated.',
			'student.peer.classCancelledToast' => 'Class cancelled; everyone who joined is told.',
			'student.peer.sessionCancelledToast' => 'Session cancelled; attendees told.',
			'student.peer.formTitle' => 'New Peer Learning class',
			'student.peer.formNote' => 'One teaching period, once or weekly. It can\'t clash with your own classes or assessments, and the room must be free.',
			'student.peer.classTitle' => 'Title',
			'student.peer.classTitleHint' => 'What the class covers, e.g. Mechanics past papers',
			'student.peer.period' => 'Period',
			'student.peer.room' => 'Room',
			'student.peer.roomSeats' => '{room} · seats {n}',
			'student.peer.firstDate' => 'First class',
			'student.peer.until' => 'Weekly until (optional)',
			'student.peer.capacity' => 'Places',
			'student.peer.create' => 'Create class',
			'student.peer.createdToast' => 'Class created.',
			'student.peer.pickSubject' => 'Choose the subject.',
			'student.peer.needsTitle' => 'Give the class a title.',
			'student.peer.pickPeriod' => 'Choose a period.',
			'student.peer.pickRoom' => 'Choose a room.',
			'student.peer.pickDate' => 'Pick a date from today on.',
			'student.peer.endBeforeStart' => 'The series ends on or after its first class.',
			'student.peer.badCapacity' => 'Allow at least one student.',
			'student.peer.overRoom' => 'More places than the room seats.',
			'student.peer.loadFailedTitle' => 'Couldn\'t load Peer Learning',
			'student.helpAccount' => 'Help & account',
			'student.openAttendance' => 'Open attendance',
			'student.attendance.title' => 'Attendance',
			'student.attendance.back' => 'Back',
			'student.attendance.required' => '{requirement}% needed in every subject',
			'student.attendance.canMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You can miss 1 class and stay at {threshold}% overall.', other: 'You can miss {n} classes in a row and stay at {threshold}% overall.', ), 
			'student.attendance.canMissNone' => 'One more absence takes you below {threshold}% overall.',
			'student.attendance.recover' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{subject}: attend the next class to get back to {requirement}%.', other: '{subject}: attend the next {n} classes to get back to {requirement}%.', ), 
			'student.attendance.outOfReach' => '{subject} can no longer reach {requirement}% this year.',
			'student.attendance.subjectCanMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You can miss 1 more class and stay at {threshold}%.', other: 'You can miss {n} more classes in a row and stay at {threshold}%.', ), 
			'student.attendance.subjectCanMissNone' => 'Don\'t miss the next class: one more absence takes it below {threshold}%.',
			'student.attendance.subjectRecover' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Attend the next class to get back to {requirement}%.', other: 'Attend the next {n} classes to get back to {requirement}%.', ), 
			'student.attendance.subjectOutOfReach' => '{requirement}% can no longer be reached this year.',
			'student.attendance.bestPossible' => 'Best still possible: {percent}%',
			'student.attendance.remaining' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 class left this year', other: '{n} classes left this year', ), 
			'student.attendance.attendedOf' => '{attended} of {delivered}',
			'student.attendance.rowCanMiss' => 'can miss {n}',
			'student.attendance.rowRecover' => 'attend the next {n}',
			'student.attendance.subjectsTitle' => 'Your subjects',
			'student.attendance.openSubject' => '{subject}, {percent} percent',
			'student.attendance.openSubjectPending' => '{subject}, not counting yet',
			'student.attendance.support' => 'Support classes: {attended} of {delivered}',
			'student.attendance.peer' => 'Peer Learning: {attended} of {delivered}',
			'student.attendance.gateTitle' => 'At the gate today',
			'student.attendance.gateIn' => 'In',
			'student.attendance.gateOut' => 'Out',
			'student.attendance.gateNone' => 'No gate entry yet today.',
			'student.attendance.gateNotOut' => 'Not yet',
			'student.attendance.crpTitle' => 'Career Readiness',
			'student.attendance.crpNote' => 'Counted on its own, never in a subject\'s %. Below 85% you get an early warning; below 75% the CRP Head steps in.',
			'student.attendance.crpCounts' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Counts after 1 more class', other: 'Counts after {n} more classes', ), 
			'student.attendance.calendarTitle' => 'Calendar',
			'student.attendance.previousMonth' => 'Previous month',
			'student.attendance.nextMonth' => 'Next month',
			'student.attendance.dayHoliday' => 'Holiday',
			'student.attendance.dayOff' => 'No college',
			'student.attendance.dayNone' => 'No classes marked.',
			'student.attendance.dayOpen' => 'Register still open: marks may change until the day is closed.',
			'student.attendance.daySemantics' => '{day}, {state}',
			'student.attendance.dayEmptySemantics' => '{day}',
			'student.attendance.loadMonthFailed' => 'Couldn\'t load this month.',
			'student.attendance.marks.present' => 'Present',
			'student.attendance.marks.late' => 'Late',
			'student.attendance.marks.absent' => 'Absent',
			'student.attendance.marks.bunk' => 'Bunked',
			'student.attendance.marks.excused' => 'Excused',
			'student.attendance.marks.suspended' => 'Suspended',
			'student.attendance.marks.held' => 'With staff',
			'student.attendance.marks.other' => 'Marked',
			'student.attendance.marks.notAttended' => 'Not in class',
			'student.attendance.excusedLeave' => 'Leave · {dates}',
			'student.attendance.excusedLeaveUnknown' => 'Approved leave',
			'student.attendance.excusedExemption' => '{department} — {reason}',
			'student.attendance.offCampus' => 'off campus',
			'student.attendance.viewLeave' => 'See the request',
			'student.attendance.latesTitle' => 'Lates and bunks',
			'student.attendance.latesNote' => 'Lates count together across your subjects; bunks count per subject. Lates don\'t lower your %.',
			'student.attendance.latesAll' => 'Lates, all subjects',
			'student.attendance.colLates' => 'Lates',
			'student.attendance.colBunks' => 'Bunks',
			'student.attendance.step' => 'Step {level} on {date}: {action}',
			'student.attendance.absenceStep' => 'Uninformed absences: step {level} · {action}',
			'student.attendance.noAbsences' => 'No step reached for uninformed absences.',
			'student.attendance.conductTitle' => 'Suspension and probation',
			'student.attendance.inForce' => 'In force',
			'student.attendance.lifted' => 'Lifted {date}',
			'student.attendance.since' => 'Since {date}',
			'student.attendance.leaveTitle' => 'Leave',
			'student.attendance.leaveRow' => 'Leave requests',
			'student.attendance.leaveHint' => 'Ask for leave before the day, or see what was decided.',
			'student.attendance.loadFailedTitle' => 'Couldn\'t load your attendance',
			'student.attendance.trendTitle' => 'Week by week',
			'student.attendance.trendSemantics' => '{first}% in the week of {from}, {last}% in the week of {to}',
			'student.attendance.everyClass' => 'Every class',
			'student.attendance.filter.all' => 'All',
			'student.attendance.filter.missed' => 'Missed',
			'student.attendance.filter.late' => 'Late',
			'student.attendance.filter.excused' => 'Excused',
			'student.attendance.filterCount' => '{label} {n}',
			'student.attendance.noMarks' => 'Nothing here.',
			'student.attendance.notCounted' => 'Not counted',
			'student.attendance.showAll' => 'Show all {n}',
			'student.attendance.stepsTitle' => 'Steps reached',
			'student.attendance.subjectLoadFailed' => 'Couldn\'t load this subject',
			'student.attendance.refreshFailed' => 'Couldn\'t refresh. Showing what was loaded last.',
			'student.attendance.bunksIn' => 'Bunks in {subject}',
			'student.attendance.probation' => 'Probation',
			'student.attendance.probationIn' => 'Probation in {subject}',
			'student.attendance.weeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 week', other: '{n} weeks', ), 
			'student.attendance.probationStatus.active' => 'In force',
			'student.attendance.probationStatus.release_rec' => 'Release recommended',
			'student.attendance.probationStatus.cleared' => 'Cleared',
			'student.attendance.probationStatus.clearedOn' => 'Cleared {date}',
			'student.attendance.probationStatus.referred' => 'Referred to the Dean',
			'student.attendance.conditions' => 'Conditions',
			'student.attendance.exitRequirements' => 'Exit requirements',
			'student.attendance.letter' => 'Letter',
			'student.attendance.letterFile' => 'probation-letter.pdf',
			'student.attendance.suspendedSince' => 'Suspended since {date}',
			'student.attendance.suspensionInForce' => 'Not admitted to classes or activities while in force; only the Academics Office may be visited. Lifted by: {who}.',
			'student.attendance.pastSuspension' => 'Suspension {dates}',
			'student.attendance.appealsLink' => 'Appeals',
			'student.attendance.notices' => 'Notices sent',
			'student.attendance.noticeTo' => 'Email to {who}',
			'student.attendance.noticeToStudent' => 'you',
			'student.attendance.noticeToParent' => 'parent ({name})',
			'student.attendance.noticeSent' => 'sent {date}',
			'student.attendance.noticeQueued' => 'waiting to send',
			'student.attendance.noticeNoAddress' => 'no email address on file',
			'student.attendance.noticeFailed' => 'not delivered',
			'student.attendance.stepRule' => 'Under {rule}',
			'student.studies' => 'Studies',
			'student.homework.title' => 'Homework',
			'student.homework.row' => 'Homework',
			'student.homework.back' => 'Back',
			'student.homework.toHandIn' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'piece to hand in', other: 'pieces to hand in', ), 
			'student.homework.allDone' => 'All handed in',
			'student.homework.overdue' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 overdue', other: '{n} overdue', ), 
			'student.homework.nextDue' => 'Next: {title}',
			'student.homework.nextDueWhen' => '{subject} · {when}',
			'student.homework.nothingNext' => 'Nothing due ahead. New homework shows up here.',
			'student.homework.tabToDo' => 'To do',
			'student.homework.tabHandedIn' => 'Handed in',
			'student.homework.tabMarked' => 'Marked',
			'student.homework.allSubjects' => 'All subjects',
			'student.homework.subjectCount' => '{name} · {n}',
			'student.homework.groupOverdue' => 'Overdue',
			'student.homework.groupThisWeek' => 'Due this week',
			'student.homework.groupLater' => 'Later',
			'student.homework.groupNoDeadline' => 'No deadline',
			'student.homework.dueOn' => 'Due {when}',
			'student.homework.wasDue' => 'Was due {when}',
			'student.homework.noDeadline' => 'No deadline',
			'student.homework.today' => 'today, {time}',
			'student.homework.tomorrow' => 'tomorrow, {time}',
			'student.homework.dayTime' => '{day}, {time}',
			'student.homework.handedInOn' => 'Handed in {when}',
			'student.homework.handedInLateOn' => 'Handed in late · {when}',
			'student.homework.markedOn' => 'Marked {when}',
			'student.homework.marked' => 'Marked',
			'student.homework.score' => '{got}/{max}',
			'student.homework.scoreSemantics' => '{got} out of {max}',
			'student.homework.emptyTitle' => 'No homework yet',
			'student.homework.emptyBody' => 'Homework your teachers set for your subjects shows up here.',
			'student.homework.emptyTab' => 'Nothing here',
			'student.homework.emptyTabBody' => 'Try another subject or tab.',
			'student.homework.loadFailedTitle' => 'Couldn\'t load homework',
			'student.homework.refreshFailed' => 'Couldn\'t refresh homework. Showing what was saved.',
			'student.homework.statusPending' => 'To do',
			'student.homework.statusSubmitted' => 'Handed in',
			'student.homework.statusLate' => 'Handed in late',
			'student.homework.statusGraded' => 'Marked',
			'student.homework.statusOverdue' => 'Overdue',
			'student.homework.byTeacher' => '{subject} · {teacher}',
			'student.homework.setOn' => 'Set {date}',
			'student.homework.dueLabel' => 'Due',
			'student.homework.marksLabel' => 'Marks',
			'student.homework.outOf' => 'Out of {max}',
			'student.homework.notMarked' => 'Not marked',
			'student.homework.handedInLabel' => 'Handed in',
			'student.homework.instructions' => 'Instructions',
			'student.homework.noInstructions' => 'No instructions written.',
			'student.homework.teacherFiles' => 'From your teacher',
			'student.homework.feedback' => 'Feedback from {teacher}',
			'student.homework.feedbackNoTeacher' => 'Feedback from your teacher',
			'student.homework.yourWork' => 'Your work',
			'student.homework.handInTitle' => 'Hand it in',
			'student.homework.replaceNote' => 'Handing in again replaces the files you sent before.',
			'student.homework.answerLabel' => 'Your answer',
			'student.homework.answerHint' => 'Write your answer, or attach your work below.',
			'student.homework.handedInFiles' => 'Sent',
			'student.homework.addFile' => 'Add a photo or file',
			'student.homework.handIn' => 'Hand in',
			'student.homework.handInAgain' => 'Hand in again',
			'student.homework.handedInToast' => 'Handed in.',
			'student.homework.handedInLateToast' => 'Handed in late.',
			'student.homework.nothingHandedIn' => 'Nothing handed in.',
			'student.homework.markedNote' => 'Marked work can\'t be handed in again.',
			'student.homework.problemEmpty' => 'Write an answer or attach a file.',
			'student.homework.problemTooManyFiles' => 'Up to 10 files at a time.',
			'student.homework.problemFileTooLarge' => 'Each file must be under 10 MB.',
			'student.homework.openFailed' => 'Couldn\'t open the file.',
			'student.homework.questions' => 'Questions',
			'student.homework.questionsEmpty' => 'No questions yet. If something isn\'t clear, ask {teacher}. Classmates see the answer too.',
			'student.homework.questionsEmptyNoTeacher' => 'No questions yet. If something isn\'t clear, ask your teacher. Classmates see the answer too.',
			'student.homework.ask' => 'Ask a question',
			'student.homework.questionsFailed' => 'Couldn\'t load the questions.',
			'student.homework.replies' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'No replies yet', one: '1 reply', other: '{n} replies', ), 
			'student.homework.yours' => 'Yours',
			'student.homework.private' => 'Private',
			'student.homework.unread' => 'New reply',
			'student.homework.qOpen' => 'Waiting for teacher',
			'student.homework.qAnswered' => 'Teacher replied',
			'student.homework.qResolved' => 'Resolved',
			'student.homework.qClosed' => 'Closed',
			'student.homework.sameQuestion' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 student has the same question', other: '{n} students have the same question', ), 
			'student.homework.guidedLink' => 'Guided Study and Distinction Track',
			'student.homework.todayTitle' => 'Homework',
			'student.homework.todayNothing' => 'Nothing waiting to hand in.',
			'student.homework.todayAll' => 'All homework',
			'student.homework.todayMore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 more to hand in', other: '{n} more to hand in', ), 
			'student.homework.sizeKb' => '{n} KB',
			'student.homework.sizeMb' => '{n} MB',
			'student.homework.pickDocument' => 'Choose a file',
			'student.question.title' => 'Question',
			'student.question.askedTo' => 'Asked to {teacher}',
			'student.question.aStudent' => 'A student',
			'student.question.you' => 'You',
			'student.question.replyHint' => 'Reply to your teacher',
			'student.question.send' => 'Send',
			'student.question.resolve' => 'This is resolved',
			'student.question.reopen' => 'I\'m still stuck: reopen',
			'student.question.follow' => 'I have the same question',
			'student.question.following' => 'You have the same question',
			'student.question.peerNote' => 'Only the student who asked can reply. Tap “I have the same question” to hear when the teacher answers.',
			'student.question.closedNote' => 'The college closed this question. Ask a new one if you still need help.',
			'student.question.resolvedToast' => 'Marked resolved.',
			'student.question.reopenedToast' => 'Reopened. Your teacher will see it again.',
			'student.question.failedTitle' => 'Couldn\'t load this question.',
			'student.question.askTitle' => 'Ask about this homework',
			'student.question.askTo' => 'Your question goes to {teacher}.',
			'student.question.askToTeacher' => 'Your question goes to the teacher who set it.',
			'student.question.whatsWrong' => 'What\'s the problem?',
			'student.question.catUnclear' => 'I don\'t understand the instructions',
			'student.question.catTooHard' => 'It\'s too hard',
			'student.question.catMoreTime' => 'I need more time',
			'student.question.catResource' => 'I don\'t have what\'s needed',
			'student.question.catTechnical' => 'Something isn\'t working',
			'student.question.catAbsent' => 'I was absent',
			'student.question.catOther' => 'Something else',
			'student.question.subjectLabel' => 'In one line',
			'student.question.subjectHint' => 'Do we include question 10?',
			'student.question.messageLabel' => 'Your question',
			'student.question.messageHint' => 'Say what you tried and where you got stuck.',
			'student.question.privateLabel' => 'Only my teacher sees this',
			'student.question.privateHint' => 'Otherwise classmates can read it and the answer, never with your name.',
			'student.question.sendQuestion' => 'Send question',
			'student.question.askedToast' => 'Question sent.',
			'student.question.subjectRequired' => 'Write the question in one line.',
			'student.question.subjectTooShort' => 'Use at least 10 characters.',
			'student.question.messageRequired' => 'Say what you need help with.',
			'student.question.messageTooShort' => 'Use at least 10 characters.',
			'student.guided.title' => 'Guided Study',
			'student.guided.row' => 'Guided Study',
			'student.guided.intro' => 'Extra support in a subject whose running average is below 70% at a monthly review. It\'s on top of your regular classes, never instead of them, and ends at the review where your average is back at 70% or above.',
			'student.guided.yours' => 'Your Guided Study',
			'student.guided.none' => 'You\'re not in Guided Study in any subject.',
			'student.guided.since' => 'Since {date}',
			'student.guided.classLabel' => 'Class',
			'student.guided.everyWeek' => 'Every week',
			'student.guided.slot' => '{weekday}, {start}–{end}',
			'student.guided.room' => 'Room',
			'student.guided.ta' => 'Teacher Associate',
			'student.guided.peerTutor' => 'Peer tutor',
			'student.guided.notAssigned' => 'The Academics Office will tell you which class and when.',
			'student.guided.registerNote' => 'Guided Study classes are on your register like any other class.',
			'student.guided.distinction' => 'Distinction Track',
			'student.guided.distinctionIntro' => 'Subjects at 90% or above at a monthly review.',
			'student.guided.noDistinction' => 'No subject on the Distinction Track yet.',
			'student.guided.extensionWork' => 'Extension work',
			'student.guided.extensionPending' => 'Extension work will be set by the Head of Academics.',
			'student.guided.loadFailedTitle' => 'Couldn\'t load Guided Study',
			'student.records.section' => 'Your record',
			'student.records.overviewRow' => 'Overview',
			'student.records.overviewRowHint' => 'Programme, subjects, contact',
			'student.records.changesRow' => 'Subject changes',
			'student.records.appealsRow' => 'Appeals',
			'student.records.toAppeal' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 to appeal', other: '{n} to appeal', ), 
			'student.overview.title' => 'Overview',
			'student.overview.loadFailedTitle' => 'Couldn\'t load your overview',
			'student.overview.studentId' => 'Student ID {id}',
			'student.overview.subjectsTitle' => 'Your subjects',
			'student.overview.subjectCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 subject', other: '{n} subjects', ), 
			'student.overview.noSubjects' => 'You are not enrolled in any subject this year.',
			'student.overview.teacher' => 'Teacher: {name}',
			'student.overview.section' => 'Section: {name}',
			'student.overview.noSection' => 'Not placed in a section yet',
			'student.overview.labGroup' => 'Lab group: {name}',
			'student.overview.subjectsNote' => 'You carry between three and five subjects (Section 19). To add, drop or change one, or move to another teacher\'s section, ask during the window.',
			'student.overview.askChange' => 'Ask to change a subject or teacher',
			'student.overview.contactTitle' => 'Contact details',
			'student.overview.email' => 'Email',
			'student.overview.phone' => 'Mobile',
			'student.overview.address' => 'Address',
			'student.overview.emergency' => 'Emergency contact',
			'student.overview.emergencyWith' => '{phone} ({relation})',
			'student.overview.notGiven' => 'Not given',
			'student.overview.restrictedNote' => 'The rest of the portal is closed while this is in force; your overview stays here.',
			'student.overview.openAppeals' => 'Appeals',
			'student.overview.seeOverview' => 'Your overview',
			'student.overview.editDetails' => 'Edit your details',
			'student.appeals.title' => 'Appeals',
			'student.appeals.intro' => 'You may appeal a formal attendance flag, a probation or a suspension within three working days of being told of it. The Dean (or the Chief Executive Officer where the Dean made the decision) decides within five working days. The decision stays in force while the appeal is heard (Section 49.2).',
			'student.appeals.markNote' => 'A single late or bunk mark is not appealed. If you think a mark is wrong, tell the academic office: it is checked against the manual register (Section 15.5).',
			'student.appeals.loadFailedTitle' => 'Couldn\'t load your appeals',
			'student.appeals.canAppealTitle' => 'What you can appeal',
			'student.appeals.nothingToAppeal' => 'Nothing to appeal.',
			'student.appeals.appealBy' => 'To the {authority} by {date}',
			'student.appeals.outOfTime' => 'The three working days have passed. An appeal now is recorded but not heard.',
			'student.appeals.appealThis' => 'Appeal this',
			'student.appeals.yoursTitle' => 'Your appeals',
			'student.appeals.noAppeals' => 'You have not appealed anything.',
			'student.appeals.filed' => 'Filed {date}',
			'student.appeals.filedByOffice' => 'Filed {date}, received by the academic office',
			'student.appeals.toAuthority' => 'To the {authority}',
			'student.appeals.decisionBy' => 'Decision by {date}',
			'student.appeals.decided' => 'Decided {date}',
			'student.appeals.outcomeSent' => 'The outcome has been emailed to you and your parents.',
			'student.appeals.yourGrounds' => 'Your appeal',
			'student.appeals.sheetTitle' => 'Appeal',
			'student.appeals.sheetLabel' => 'Your appeal, in writing',
			'student.appeals.sheetHint' => 'Say which decision you are appealing and why. It is decided on the record.',
			'student.appeals.send' => 'File the appeal',
			'student.appeals.groundsRequired' => 'Write the appeal: what is appealed and why.',
			'student.appeals.filedToast' => 'Filed. The {authority} decides by {date}.',
			'student.appeals.recordedLate' => 'Recorded. It was filed after the deadline, so it will not be heard.',
			'student.appeals.status.open' => 'Being decided',
			'student.appeals.status.outOfTime' => 'Out of time',
			'student.appeals.status.allowed' => 'Allowed',
			'student.appeals.status.allowedInPart' => 'Allowed in part',
			'student.appeals.status.dismissed' => 'Dismissed',
			'student.changes.title' => 'Subject changes',
			'student.changes.intro' => 'Ask to add, drop or change a subject, or to move to another teacher\'s section, during the window. Counselling meets you first; every decision is issued on the same date, to you and your parents (Sections 16–29).',
			'student.changes.loadFailedTitle' => 'Couldn\'t load your requests',
			'student.changes.notEnrolled' => 'You are not enrolled this year.',
			'student.changes.noWindow' => 'The dates for this year\'s requests have not been announced yet.',
			'student.changes.window' => 'Window: {opens} to {closes}. Decisions on {decision}; you move on {effective}. Appeals to the Dean by {appealBy}.',
			'student.changes.late' => 'The window has closed: a change now needs an appointment with the Dean (Section 27).',
			'student.changes.closed' => 'No request is accepted after the backstop date.',
			'student.changes.openRequest' => 'You have a request in progress. Withdraw it to ask for something else: a request is decided as one (Section 19).',
			'student.changes.newRequest' => 'Make a request',
			'student.changes.yoursTitle' => 'Your requests',
			'student.changes.noRequests' => 'You have not made a request.',
			'student.changes.sent' => 'Sent {date}',
			'student.changes.raisedBy' => 'Raised by {who}',
			'student.changes.effective' => 'From {date}',
			'student.changes.effectiveIn' => 'From {date} in {group}',
			'student.changes.issuedUnder' => 'Issued under {rule}.',
			'student.changes.refusedStay' => 'Issued under {rule}. You stay on your current timetable.',
			'student.changes.appealFiled' => 'Appeal filed {date}: {outcome}',
			'student.changes.appealWithDean' => 'with the Dean',
			'student.changes.appealPlaced' => '{outcome}, placed',
			'student.changes.appealNoPlace' => '{outcome}, no place was free',
			'student.changes.withdraw' => 'Withdraw',
			'student.changes.withdrawTitle' => 'Withdraw this request?',
			'student.changes.withdrawBody' => 'It stops here. You can make a new request while the window is open.',
			'student.changes.withdrawnToast' => 'Withdrawn.',
			'student.changes.appeal' => 'Appeal to the Dean',
			'student.changes.appealTitle' => 'Appeal to the Dean',
			'student.changes.appealLabel' => 'Your appeal',
			'student.changes.appealHint' => 'Why the decision should be changed.',
			'student.changes.appealRequired' => 'Write your appeal.',
			'student.changes.appealSent' => 'Appeal filed with the Dean.',
			'student.changes.sentToast' => 'Sent. Counselling will ask to see you.',
			'student.changes.form.title' => 'New request',
			'student.changes.form.consent' => 'Your submission is your consent; your parents are copied on the decision.',
			'student.changes.form.what' => 'What are you asking for?',
			'student.changes.form.add' => 'Add a subject',
			'student.changes.form.addHint' => 'Keep every subject and join one more (up to five).',
			'student.changes.form.drop' => 'Drop a subject',
			'student.changes.form.dropHint' => 'Leave a subject and add nothing (at least three remain).',
			'student.changes.form.transition' => 'Change a subject',
			'student.changes.form.transitionHint' => 'Leave one subject and join another, decided together. Needed when you hold three.',
			'student.changes.form.teacher' => 'Change teacher',
			'student.changes.form.teacherHint' => 'Move to another section of the same subject.',
			'student.changes.form.leave' => 'Subject to leave',
			'student.changes.form.join' => 'Subject to join',
			'student.changes.form.second' => 'Second choice',
			'student.changes.form.secondHint' => 'Tried if the first has no seat or clashes (Section 20).',
			'student.changes.form.none' => 'None',
			'student.changes.form.subject' => 'Subject',
			'student.changes.form.subjectNow' => '{name} (now {section})',
			'student.changes.form.moveTo' => 'Move to section',
			'student.changes.form.noOtherSection' => 'This subject has no other section open to your class.',
			'student.changes.form.belowThree' => 'This would leave fewer than three subjects. It is not refused here: it goes to the Dean, and fewer than three is not a full A-Level programme (Section 19). To leave a subject while holding three, choose Change a subject instead.',
			'student.changes.form.aboveFive' => 'More than five subjects needs the Dean\'s permission (Section 19).',
			'student.changes.form.reason' => 'Why (your career goals and university requirements)',
			'student.changes.form.send' => 'Send the request',
			'student.changes.form.incomplete' => 'Choose what the request needs first.',
			'student.changes.state.approved' => 'Approved',
			'student.changes.state.refused' => 'Refused',
			'student.changes.state.withdrawn' => 'Withdrawn',
			'student.changes.state.inProgress' => 'In progress',
			'student.aroundCollege' => 'Around college',
			'student.profileEdit.title' => 'Your details',
			'student.profileEdit.intro' => 'Keep your name and contact details up to date. The college uses your mobile and emergency contact to reach you and your family.',
			'student.profileEdit.firstName' => 'First name',
			'student.profileEdit.lastName' => 'Last name',
			'student.profileEdit.fullName' => 'Display name',
			'student.profileEdit.email' => 'Login email',
			'student.profileEdit.phone' => 'Mobile',
			'student.profileEdit.phoneHint' => '03XX XXXXXXX',
			'student.profileEdit.emergencyContact' => 'Emergency contact',
			'student.profileEdit.emergencyRelation' => 'Emergency contact relation',
			'student.profileEdit.address' => 'Address',
			'student.profileEdit.save' => 'Save changes',
			'student.profileEdit.saved' => 'Your details are saved.',
			'student.profileEdit.required' => 'Required.',
			'student.profileEdit.phoneInvalid' => 'Enter a valid Pakistan mobile number (03XX XXXXXXX).',
			'student.profileEdit.phoneIncomplete' => 'Enter the full mobile number (03XX XXXXXXX).',
			'student.appealReminder.title' => 'You can still appeal until {date}',
			'student.appealReminder.more' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'And 1 more decision.', other: 'And {n} more decisions.', ), 
			'student.appealReminder.open' => 'Open Appeals',
			'student.discipline.row' => 'Discipline',
			'student.discipline.title' => 'Discipline',
			'student.discipline.intro' => 'The records on your file that the college shares with you and your parents. They are read-only.',
			'student.discipline.loadFailedTitle' => 'Couldn\'t load your discipline records',
			'student.discipline.offTitle' => 'Discipline isn\'t available',
			'student.discipline.offMessage' => 'The college has switched this part of the portal off for now.',
			'student.discipline.emptyTitle' => 'Nothing on your file',
			'student.discipline.emptyMessage' => 'You have no discipline records. Keep it that way.',
			'student.discipline.recordsTitle' => 'Records',
			'student.discipline.recordsLabel' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'record', other: 'records', ), 
			'student.discipline.openLabel' => 'open',
			'student.discipline.pointsLabel' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'demerit point', other: 'demerit points', ), 
			'student.discipline.pointsNote' => 'Demerit points are advisory; on their own they lead to nothing automatically.',
			'student.discipline.open' => 'Open',
			'student.discipline.resolved' => 'Resolved',
			'student.discipline.sevMinor' => 'Minor',
			'student.discipline.sevModerate' => 'Moderate',
			'student.discipline.sevMajor' => 'Major',
			'student.discipline.sevSevere' => 'Severe',
			'student.discipline.catBehavior' => 'Behaviour',
			'student.discipline.catDishonesty' => 'Academic dishonesty',
			'student.discipline.catBullying' => 'Bullying or harassment',
			'student.discipline.catProperty' => 'Property damage',
			'student.discipline.catAttendance' => 'Attendance or punctuality',
			'student.discipline.catDressCode' => 'Dress code',
			'student.discipline.catOther' => 'Other',
			'student.discipline.whatHappened' => 'What happened',
			'student.discipline.noDescription' => 'No description was written.',
			'student.discipline.actionTaken' => 'Action taken',
			'student.discipline.noAction' => 'Nothing yet: this record is still open.',
			'student.discipline.detailsTitle' => 'Details',
			'student.discipline.date' => 'Date',
			'student.discipline.points' => 'Demerit points',
			'student.discipline.pointsValue' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'None', one: '1 point', other: '{n} points', ), 
			'student.discipline.reportedBy' => 'Reported by',
			'student.discipline.resolvedBy' => 'Resolved by',
			'student.discipline.resolvedByOn' => '{name}, {date}',
			'student.discipline.questionsNote' => 'If you think a record is wrong, speak to your Head of Year or the Academics Office.',
			'student.library.row' => 'Library',
			'student.library.title' => 'Library',
			'student.library.loansTab' => 'My loans',
			'student.library.catalogTab' => 'Catalogue',
			'student.library.loadFailedTitle' => 'Couldn\'t load your loans',
			'student.library.offTitle' => 'The library isn\'t available',
			'student.library.offMessage' => 'The college has switched the library off for now.',
			'student.library.onLoanTitle' => 'On loan',
			'student.library.noLoans' => 'You have no books out.',
			'student.library.onLoanCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 book', other: '{n} books', ), 
			'student.library.overdueTitle' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 book is overdue', other: '{n} books are overdue', ), 
			'student.library.overdueHint' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Return it to the library desk as soon as you can; a late fine may apply.', other: 'Return them to the library desk as soon as you can; late fines may apply.', ), 
			'student.library.finesOwed' => 'Library fines owed',
			'student.library.dueToday' => 'Due today',
			'student.library.dueTomorrow' => 'Due tomorrow',
			'student.library.dueIn' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Due in 1 day', other: 'Due in {n} days', ), 
			'student.library.overdueBy' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Overdue by 1 day', other: 'Overdue by {n} days', ), 
			'student.library.dueOn' => 'Due {date}',
			'student.library.fine' => 'Fine {amount}, unpaid',
			'student.library.finePaid' => 'Fine {amount}, paid',
			'student.library.returnedTitle' => 'Returned',
			'student.library.returnedOn' => 'Returned {date}',
			'student.library.returnedLate' => 'Returned late, {date}',
			'student.library.loansNote' => 'Loans are renewed and returned at the library desk.',
			'student.library.searchHint' => 'Search title, author or shelf mark',
			'student.library.catalogTitle' => 'The catalogue',
			'student.library.resultsFor' => 'Results for “{query}”',
			'student.library.catalogEmpty' => 'The catalogue is empty.',
			'student.library.noMatches' => 'No books match your search.',
			'student.library.titles' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 title', other: '{n} titles', ), 
			'student.library.available' => '{n} of {total} on the shelf',
			'student.library.allOut' => 'All copies out',
			'student.library.showMore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Show 1 more', other: 'Show {n} more', ), 
			_ => null,
		} ?? switch (path) {
			'student.library.catalogFailed' => 'Couldn\'t load the catalogue',
			'gallery.row' => 'Gallery',
			'gallery.title' => 'Gallery',
			'gallery.searchHint' => 'Search albums',
			'gallery.allYears' => 'All years',
			'gallery.loadFailedTitle' => 'Couldn\'t load the gallery',
			'gallery.offTitle' => 'The gallery isn\'t available',
			'gallery.offMessage' => 'The college has switched the gallery off for now.',
			'gallery.emptyTitle' => 'No albums yet',
			'gallery.emptyMessage' => 'Photos the college shares with your classes appear here.',
			'gallery.noMatches' => 'No albums match.',
			'gallery.showMore' => 'Show more albums',
			'gallery.photos' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'No photos', one: '1 photo', other: '{n} photos', ), 
			'gallery.albumFailedTitle' => 'Couldn\'t load this album',
			'gallery.noPhotosTitle' => 'No photos yet',
			'gallery.noPhotosMessage' => 'Photos appear here once they are ready.',
			'gallery.photoN' => 'Photo {n}',
			'gallery.counter' => '{p} of {n}',
			'gallery.download' => 'Download',
			'gallery.couldNotOpen' => 'The photo was downloaded but nothing on this phone could open it.',
			'gallery.videoOnWeb' => 'Video: play it on the web portal',
			'security.title' => 'Security',
			'security.loadFailed' => 'Couldn\'t load your security settings',
			'security.passwordTitle' => 'Password',
			'security.set' => 'Set',
			'security.notSet' => 'Not set',
			'security.on' => 'On',
			'security.off' => 'Off',
			'security.twoStepShort' => 'Two-step',
			'security.devicesShort' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Device', other: 'Devices', ), 
			'security.passwordBody' => 'Use a password you don\'t use anywhere else.',
			'security.noPasswordBody' => 'You sign in with Google or Apple. Set a password to sign in with your email too.',
			'security.changePassword' => 'Change password',
			'security.setPassword' => 'Set a password',
			'security.twoStepTitle' => 'Two-step verification',
			'security.twoStepOffBody' => 'Ask for a code from an authenticator app as well as your password when you sign in.',
			'security.twoStepOnBody' => 'Signing in asks for a code from your authenticator app. Keep your recovery codes somewhere safe.',
			'security.setUp' => 'Set up',
			'security.authenticatorApp' => 'Authenticator app',
			'security.onSince' => 'On since {date}',
			'security.recoveryCodes' => 'Recovery codes',
			'security.codesLeft' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 left', other: '{n} left', ), 
			'security.turnOff' => 'Turn off',
			'security.turnOffTitle' => 'Turn off two-step verification?',
			'security.turnOffBody' => 'Signing in will ask only for your password. Your recovery codes stop working.',
			'security.totpDisabled' => 'Two-step verification is off.',
			'security.devicesTitle' => 'Signed-in devices',
			'security.devicesBody' => 'Sign out of anything you don\'t recognise.',
			'security.heuserApp' => 'Heuser app',
			'security.clientOn' => '{client} on {platform}',
			'security.unknownDevice' => 'Unknown device',
			'security.lastActive' => 'Active {when}',
			'security.thisDevice' => 'This device',
			'security.signOutDevice' => 'Sign out',
			'security.endTitle' => 'Sign out this device?',
			'security.endBody' => 'It will need your password to sign in again.',
			'security.signOutOthers' => 'Sign out all others',
			'security.endOthersTitle' => 'Sign out of other devices?',
			'security.endOthersBody' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 other device will need your password to sign in again.', other: '{n} other devices will need your password to sign in again.', ), 
			'security.sessionEnded' => 'Device signed out.',
			'security.othersEnded' => 'Signed out of your other devices.',
			'security.reauthTitle' => 'Confirm it\'s you',
			'security.reauthPasswordBody' => 'For your safety, enter your password to continue.',
			'security.reauthCodeBody' => 'Enter the 6-digit code from your authenticator app, or a recovery code.',
			'security.reauthNoPassword' => 'This needs your password, and your account doesn\'t have one yet. Set a password first.',
			'security.password' => 'Password',
			'security.passwordNeeded' => 'Enter your password.',
			'security.codeLabel' => 'Code',
			'security.codeHint' => '6-digit code or recovery code',
			'security.codeNeeded' => 'Enter the code.',
			'security.confirm' => 'Continue',
			'security.usePasswordInstead' => 'Use your password instead',
			'security.useCodeInstead' => 'Use a code instead',
			'security.setupFailed' => 'Couldn\'t start the setup',
			'security.wrongCode' => 'That code didn\'t work. Try the newest one.',
			'security.codeExpired' => 'You\'re confirmed, but that code has expired. Enter the one showing now.',
			'security.step1' => '1. Add Heuser to your authenticator app',
			'security.step1Body' => 'In Google Authenticator, Microsoft Authenticator or similar, add an account and enter this key, or open it straight in the app.',
			'security.setupKey' => 'SETUP KEY',
			'security.copyKey' => 'Copy key',
			'security.openApp' => 'Open in authenticator app',
			'security.noAuthenticator' => 'No authenticator app on this phone. Copy the key instead.',
			'security.step2' => '2. Enter the code it shows',
			'security.step2Body' => 'The 6 digits change every 30 seconds.',
			'security.turnedOn' => 'Two-step verification is on',
			'security.codesBody' => 'If you lose your phone, each of these codes signs you in once. Save them somewhere only you can reach.',
			'security.codesLater' => 'You can see your recovery codes from Security.',
			'security.savedThem' => 'I\'ve saved them',
			'security.copyCodes' => 'Copy codes',
			'security.copied' => 'Copied.',
			'security.codesExplain' => 'Each code signs you in once if you can\'t use your authenticator app.',
			'security.codesLeftOf' => '{n} of {total} unused',
			'security.noCodes' => 'No recovery codes yet',
			'security.codesFailed' => 'Couldn\'t load your codes',
			'security.newCodes' => 'Get new codes',
			'security.newCodesTitle' => 'Get new recovery codes?',
			'security.newCodesBody' => 'Your current codes stop working straight away.',
			'security.newCodesToast' => 'New codes ready. Save them now.',
			'helpdesk.title' => 'Helpdesk',
			'helpdesk.intro' => 'Ask the college office anything: fees, results, your ID card, the app.',
			'helpdesk.ask' => 'Ask for help',
			'helpdesk.openTitle' => 'Open',
			'helpdesk.noOpen' => 'Nothing open. Ask whenever you need to.',
			'helpdesk.doneTitle' => 'Resolved',
			'helpdesk.noSubject' => '(No subject)',
			'helpdesk.reference' => 'Ticket {id}',
			'helpdesk.sent' => 'Sent. Your ticket is {id}; replies come by email and notification.',
			'helpdesk.loadFailed' => 'Couldn\'t load your tickets',
			'helpdesk.threadFailed' => 'Couldn\'t load this ticket',
			'helpdesk.unavailable' => 'Helpdesk is unavailable right now',
			'helpdesk.unavailableBody' => 'Please try again later, or speak to the college office.',
			'helpdesk.opened' => 'Opened {date}',
			'helpdesk.resolved' => 'Resolved {date}',
			'helpdesk.you' => 'You',
			'helpdesk.college' => 'College office',
			'helpdesk.readOnly' => 'Replies come to you by email and notification. To ask something else, raise a new ticket.',
			'helpdesk.formTitle' => 'Ask for help',
			'helpdesk.formNote' => 'The college office reads every ticket. Replies come by email and notification.',
			'helpdesk.subject' => 'Subject',
			'helpdesk.subjectHint' => 'For example, my fee challan is wrong',
			'helpdesk.description' => 'Your question',
			'helpdesk.descriptionHint' => 'What happened, and what you need',
			'helpdesk.contactTitle' => 'How to reach you',
			'helpdesk.contactBody' => 'The office may call or email if they need more.',
			'helpdesk.phone' => 'Phone',
			'helpdesk.email' => 'Email',
			'helpdesk.admissionNo' => 'Sent with your admission number {id}',
			'helpdesk.required' => 'Fill this in.',
			'helpdesk.tooLong' => 'That\'s too long.',
			'helpdesk.send' => 'Send',
			'helpdesk.queueTitle' => 'Helpdesk queue',
			'helpdesk.queueFailed' => 'Couldn\'t load the Helpdesk queue',
			'helpdesk.queueSearch' => 'Search tickets',
			'helpdesk.queueOpen' => 'Open',
			'helpdesk.queueAll' => 'All',
			'helpdesk.queueEmpty' => 'No tickets',
			'helpdesk.queueNoMatch' => 'No tickets match',
			'helpdesk.queueEmptyBody' => 'New tickets from students, parents and staff appear here.',
			'helpdesk.queueCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 ticket', other: '{n} tickets', ), 
			'helpdesk.unknownRequester' => 'Unknown requester',
			'helpdesk.requester' => 'Requester',
			'helpdesk.queueFooter' => 'Showing the newest 200 tickets. Reply, change the status or assign a ticket in the Helpdesk itself.',
			'helpdesk.queueReadOnly' => 'Replies, status changes and assignment are made in the Helpdesk itself. The requester is told by email and notification when it is resolved or closed.',
			'parent.ward.switchHint' => 'Switch child',
			'parent.ward.chooseTitle' => 'Show a child',
			'parent.ward.chooseMessage' => 'Every screen follows the child you pick.',
			'parent.ward.caption' => '{program} · {year}',
			'parent.ward.leftCaption' => 'Left college · read only',
			'parent.ward.leftOption' => '{name} (left college)',
			'parent.ward.noneTitle' => 'No children to show',
			'parent.ward.noneBody' => 'Your account isn\'t linked to a student you have custody of, or their records have closed. If that\'s wrong, write to the Academics Office at {email}.',
			'parent.ward.loadFailedTitle' => 'Couldn\'t load your children',
			'parent.ward.closedTitle' => 'These records have closed',
			'parent.ward.closedBody' => 'A child\'s records stay open for 90 days after they leave college. Pull down to refresh your children.',
			'parent.ward.readOnlyTitle' => '{name} has left the college',
			'parent.ward.readOnlyBody' => 'Their records stay readable for 90 days after leaving. Leave, documents and appeals can no longer be sent.',
			'parent.academicsEmail' => 'academics@heusercollege.com',
			'parent.today.title' => 'Today',
			'parent.today.loadFailedTitle' => 'Couldn\'t load today',
			'parent.today.refreshFailed' => 'Couldn\'t refresh. Showing what we had.',
			'parent.today.noStanding' => 'Attendance shows once this year\'s classes begin.',
			'parent.today.suspended' => 'Suspended',
			'parent.today.onProbation' => 'On probation',
			'parent.today.ruleLabel' => 'Rule',
			'parent.today.sinceLabel' => 'Since',
			'parent.today.untilLabel' => 'Until',
			'parent.today.liftLabel' => 'Lifted when',
			'parent.today.exitLabel' => 'To come off probation',
			'parent.today.conditionsLabel' => 'Conditions',
			'parent.today.referred' => 'Referred to the Dean',
			'parent.today.needsYou' => 'Needs you',
			'parent.today.docsDueTitle' => 'Absent on {date}',
			'parent.today.docsDueBody' => 'Send a medical note or other documents by {due}, or it stays an uninformed absence.',
			'parent.today.docsDueNoDate' => 'Send a medical note or other documents within 2 working days, or it stays an uninformed absence.',
			'parent.today.meetingTitle' => '{kind}',
			'parent.today.meetingWhen' => '{when} · {purpose}',
			'parent.today.meetingToSchedule' => 'To be arranged · {purpose}',
			'parent.today.undertaking' => 'A signed undertaking is needed at this meeting.',
			'parent.today.leaveWaitingTitle' => 'Leave for {dates}',
			'parent.today.leaveWaitingBody' => 'Waiting for the college\'s decision.',
			'parent.today.dayTitle' => 'The day',
			'parent.today.gateIn' => 'In',
			'parent.today.gateOut' => 'Out',
			'parent.today.gateNone' => 'Not at the gate yet today',
			'parent.today.gateNoneOut' => 'Still in college',
			'parent.today.gateSemantics' => 'Came in at {inAt}. {out}',
			'parent.today.wentOut' => 'Went out at {time}.',
			'parent.today.notOut' => 'Not out yet.',
			'parent.today.onTrip' => 'On a college trip',
			'parent.today.tripLine' => '{department} · {category}',
			'parent.today.tripTimes' => '{from}–{to}',
			'parent.today.tripReleased' => 'Back at {time}',
			'parent.today.tripsComing' => 'College trips coming up',
			'parent.today.weekLink' => 'This week\'s timetable',
			'parent.today.stepsTitle' => 'Steps the college has taken',
			'parent.today.stepsEmpty' => 'No steps this year. The college writes to you at each one.',
			'parent.today.stepsAll' => 'All steps',
			'parent.today.stepOverall' => 'Overall attendance',
			'parent.today.stepLifted' => 'Lifted',
			'parent.today.stepRecovering' => 'Recovering',
			'parent.today.belowHint' => '{subject} is below {requirement}%. {name} needs every class from now on to recover.',
			'parent.today.canMissNone' => 'One more {subject} absence takes {name} below {threshold}%.',
			'parent.today.canMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{name} can miss 1 more {subject} class and stay at {threshold}% or above.', other: '{name} can miss {n} more {subject} classes and stay at {threshold}% or above.', ), 
			'parent.attendance.title' => 'Attendance',
			'parent.attendance.overall' => 'Overall attendance',
			'parent.attendance.loadFailedTitle' => 'Couldn\'t load attendance',
			'parent.attendance.refreshFailed' => 'Couldn\'t refresh attendance. Showing what we had.',
			'parent.attendance.canMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{name} can miss 1 class and stay at {threshold}% overall.', other: '{name} can miss {n} classes in a row and stay at {threshold}% overall.', ), 
			'parent.attendance.canMissNone' => 'One more absence takes {name} below {threshold}% overall.',
			'parent.attendance.subjectCanMiss' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{name} can miss 1 more class and stay at {threshold}%.', other: '{name} can miss {n} more classes in a row and stay at {threshold}%.', ), 
			'parent.attendance.subjectCanMissNone' => 'One more absence takes {name} below {threshold}% in this subject.',
			'parent.attendance.subjectsTitle' => 'Subjects',
			'parent.attendance.leaveTitle' => 'Leave & absences',
			'parent.attendance.leaveHint' => 'Ask for leave for {name}, or send documents for an absence.',
			'parent.attendance.leaveHintReadOnly' => 'See past leave and absences.',
			'parent.leave.title' => 'Leave & absences',
			'parent.leave.reasonHint' => 'Why {name} needs the leave',
			'parent.leave.docsSent' => 'Documents sent. The Academics Office will decide.',
			'parent.leave.docsFailed' => 'Couldn\'t send the document.',
			'parent.refreshFailed' => 'Couldn\'t refresh. Showing what we had.',
			'parent.records.meetingsTitle' => 'Meetings',
			'parent.records.meetingsFailed' => 'Couldn\'t load meetings',
			'parent.records.meetingsComing' => 'Coming up',
			'parent.records.meetingsPast' => 'Earlier',
			'parent.records.meetingsNone' => 'No meetings with the family this year.',
			'parent.records.meetingsNoneComing' => 'Nothing arranged.',
			'parent.records.toArrange' => 'The Academics Office will be in touch with a time.',
			'parent.records.heldOn' => 'Held {date}',
			'parent.records.undertakingSigned' => 'Undertaking signed',
			'parent.records.undertakingNeeded' => 'Undertaking to sign at the meeting',
			'parent.records.stepsTitle' => 'Steps taken',
			'parent.records.stepsFailed' => 'Couldn\'t load the steps',
			'parent.records.appealsTitle' => 'Appeals',
			'parent.records.appealsFailed' => 'Couldn\'t load appeals',
			'parent.records.appealsNone' => 'No appeals filed.',
			'parent.records.appealsNote' => 'Appeals are filed by the student. You see where each one stands and its outcome.',
			'parent.records.filedOn' => 'Filed {date} · to the {authority}',
			'parent.records.decisionBy' => 'Decision due {date}',
			'parent.records.decidedOn' => 'Decided {date}',
			'parent.records.changesTitle' => 'Subject changes',
			'parent.records.changesFailed' => 'Couldn\'t load subject changes',
			'parent.records.changesNone' => 'No subject or teacher change requests.',
			'parent.records.changesNote' => 'Requests are made by the student. You see where each stands and the outcome with its rule; the college copies you on every decision.',
			'parent.records.submittedOn' => 'Asked {date}',
			'parent.records.effectiveOn' => 'From {date}',
			'parent.records.withdrawnOn' => 'Withdrawn {date}',
			'parent.records.appealOutcome' => 'Appeal: {outcome}',
			'parent.records.inProgress' => 'In progress',
			'parent.records.approved' => 'Approved',
			'parent.records.refused' => 'Refused',
			'parent.records.withdrawn' => 'Withdrawn',
			'parent.records.homeworkTitle' => 'Homework',
			'parent.records.homeworkFailed' => 'Couldn\'t load homework',
			'parent.records.homeworkNone' => 'No homework set.',
			'parent.records.homeworkDue' => 'Due {date}',
			'parent.records.homeworkNoDue' => 'No deadline',
			'parent.records.homeworkMarks' => '{got} / {max}',
			'parent.records.homeworkPending' => 'To hand in',
			'parent.records.homeworkSubmitted' => 'Handed in',
			'parent.records.homeworkLate' => 'Late',
			'parent.records.homeworkGraded' => 'Marked',
			'parent.records.homeworkReturned' => 'Returned',
			'parent.records.homeworkOverdue' => 'Overdue',
			'parent.records.homeworkComing' => 'Still to hand in',
			'parent.records.homeworkDone' => 'Handed in and marked',
			'parent.records.examsTitle' => 'Exam timetable',
			'parent.records.examsFailed' => 'Couldn\'t load the exam timetable',
			'parent.records.examsNone' => 'No exam timetable published yet.',
			'parent.records.examTime' => '{from}–{to}',
			'parent.records.examRoom' => 'Room {room}',
			'parent.records.examInLesson' => 'In the usual lesson',
			'parent.records.examMinutes' => '{n} min',
			'parent.records.studiesSection' => 'More about studies',
			'parent.records.homeworkRow' => 'Homework',
			'parent.records.examsRow' => 'Exam timetable',
			'parent.records.appealsRow' => 'Appeals',
			'parent.records.changesRow' => 'Subject changes',
			'parent.records.meetingsRow' => 'Meetings',
			'parent.records.stepsRow' => 'Steps taken',
			'parent.records.timetableRow' => 'Timetable',
			'parent.records.resultsTitle' => 'Results',
			'parent.records.weekTitle' => '{name}\'s week',
			'parent.records.back' => 'Back',
			'parent.college.crpTitle' => 'Career Readiness',
			'parent.college.crpFailed' => 'Couldn\'t load Career Readiness',
			'parent.college.crpNone' => '{name} isn\'t in a Career Readiness programme.',
			'parent.college.crpBlocked' => 'The CRP Head has blocked {name} from joining a programme for now.',
			'parent.college.crpAppealHint' => 'Why the withdrawal should be reconsidered',
			'parent.college.crpAppealSent' => 'Appeal sent to the CRP Head.',
			'parent.college.challansTitle' => 'Fee challans',
			'parent.college.challansFailed' => 'Couldn\'t load the challans',
			'parent.college.challansNone' => 'No printed challans for {name}.',
			'parent.college.challanDue' => 'Due {date}',
			'parent.college.challanAmount' => 'PKR {amount}',
			'parent.college.challanNoPdf' => 'Not printed yet',
			'parent.college.challanOpen' => 'Open the challan for {voucher}',
			'parent.college.challanFile' => 'challan-{voucher}.pdf',
			'parent.college.noticesTitle' => 'Notice board',
			'parent.college.noticesFailed' => 'Couldn\'t load the notice board',
			'parent.college.noticesNone' => 'No notices.',
			'parent.college.noticeUrgent' => 'Urgent',
			'parent.college.noticeHigh' => 'Important',
			'parent.college.noticeMore' => 'Show more',
			'parent.college.contactTitle' => 'Contact the college',
			'parent.college.contactLead' => 'Everything for the family goes to the Office of the Head of Academics: questions, meetings, a change of contact details, or anything about {name}.',
			'parent.college.contactEmail' => 'Email the Academics Office',
			'parent.college.contactLeave' => 'Leave or an absence',
			'parent.college.contactLeaveHint' => 'Ask for leave or send documents here in the app.',
			'parent.college.contactMeetings' => 'Meetings',
			'parent.college.contactMeetingsHint' => 'The office arranges parent meetings and tells you the time.',
			'parent.college.contactFees' => 'Fees',
			'parent.college.contactFeesHint' => 'Bills and bank challans; pay at the bank.',
			'parent.college.contactHelp' => 'Help with the app',
			'parent.college.contactHelpHint' => 'Sign-in or technical trouble: the helpdesk.',
			'parent.college.contactTeachers' => 'Parents don\'t message teachers directly; the Academics Office passes things on.',
			'parent.college.childTitle' => 'About {name}',
			'parent.college.childFailed' => 'Couldn\'t load {name}\'s details',
			'parent.college.studentId' => 'Student ID',
			'parent.college.programme' => 'Programme',
			'parent.college.year' => 'Year',
			'parent.college.campus' => 'Campus',
			'parent.college.subjects' => 'Subjects this year',
			'parent.college.teacherGroup' => '{section}',
			'parent.college.crpPlaces' => 'Places',
			'parent.me.about' => 'About {name}',
			'parent.me.wardSection' => '{name}',
			'parent.me.crpRow' => 'Career Readiness',
			'parent.me.challansRow' => 'Fee challans',
			'parent.me.moneySection' => 'Fees',
			'parent.me.feesRow' => 'Fees and bills',
			'parent.me.feesHint' => 'Every child\'s bills in one ledger',
			'parent.me.collegeSection' => 'College',
			'parent.me.noticesRow' => 'Notice board',
			'parent.me.galleryRow' => 'Gallery',
			'parent.me.contactRow' => 'Contact the college',
			'parent.me.helpSection' => 'Help & account',
			'parent.me.helpdeskRow' => 'Portal help',
			'parent.me.notificationsRow' => 'Notifications',
			'parent.me.securityRow' => 'Password & security',
			'teacher.refreshFailed' => 'Couldn\'t refresh. Showing what was loaded last.',
			'teacher.today.title' => 'Today',
			'teacher.today.dateLine' => '{date} · {campus}',
			'teacher.today.classesLeft' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'of 1 class left', other: 'of {n} classes left', ), 
			'teacher.today.noClassesToday' => 'No classes today',
			'teacher.today.figureLabel' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{left} of 1 class left today', other: '{left} of {n} classes left today', ), 
			'teacher.today.classesDone' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'class done today', other: 'classes done today', ), 
			'teacher.today.doneLabel' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 class done today', other: '{n} classes done today', ), 
			'teacher.today.needsYou' => 'Needs you',
			'teacher.today.nothingNeeded' => 'Nothing is waiting for you.',
			'teacher.today.registersToTake' => 'Registers to take',
			'teacher.today.notSent' => 'Marks not sent yet',
			'teacher.today.notSentLine' => '{classes} · sent when you\'re back online',
			'teacher.today.toMark' => 'Homework to mark',
			'teacher.today.questions' => 'Questions about homework',
			'teacher.today.classesTitle' => 'Today\'s classes',
			'teacher.today.classesOn' => 'Classes on {day}',
			'teacher.today.substitute' => 'Covering',
			'teacher.today.registerTaken' => 'Taken',
			'teacher.today.registerPartly' => 'Part marked',
			'teacher.today.registerToTake' => 'To take',
			'teacher.today.registerCancelled' => 'Cancelled',
			'teacher.today.loadFailed' => 'Couldn\'t load today',
			'teacher.today.findStudent' => 'Find a student',
			'teacher.today.registersToTakeLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 of today\'s classes still to mark', other: '{n} of today\'s classes still to mark', ), 
			'teacher.today.toMarkLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 hand-in waiting', other: '{n} hand-ins waiting', ), 
			'teacher.today.questionsLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 waiting for your answer', other: '{n} waiting for your answer', ), 
			'teacher.today.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 student', other: '{n} students', ), 
			'teacher.today.marksToEnter' => 'Marks to enter',
			'teacher.today.marksToEnterLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 assessment still needs marks', other: '{n} assessments still need marks', ), 
			'teacher.today.marksReturned' => 'Marks returned',
			'teacher.today.marksReturnedLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 section came back for correction', other: '{n} sections came back for correction', ), 
			'teacher.today.marksNotSent' => 'Marks not sent yet',
			'teacher.today.marksNotSentLine' => '{sittings} · sent when you\'re back online',
			'teacher.today.meetings' => 'Meeting requests',
			'teacher.today.meetingsLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 waiting for your answer', other: '{n} waiting for your answer', ), 
			'teacher.today.refusedLine' => '{what} · open it to see why it wasn\'t taken',
			'teacher.register.title' => 'Register',
			'teacher.register.back' => 'Today',
			'teacher.register.caption' => '{date} · {time}',
			'teacher.register.room' => 'Room {room}',
			'teacher.register.present' => 'present',
			'teacher.register.ofStudents' => 'of {n} on the list',
			'teacher.register.figureLabel' => '{n} of {total} present',
			'teacher.register.tallyLate' => '{n} late',
			'teacher.register.tallyBunk' => '{n} bunk',
			'teacher.register.tallyAbsent' => '{n} not in college',
			'teacher.register.tallyExcused' => '{n} excused',
			'teacher.register.tallyOther' => '{n} with staff or suspended',
			'teacher.register.tallyToMark' => '{n} still to mark',
			'teacher.register.tallyWaiting' => '{n} in college, not marked present',
			'teacher.register.pool' => 'Counted, not in the subject\'s %',
			'teacher.register.gateFirst' => 'Students who came in through the gate start as Bunk until you mark them Present or Late. Anyone with no gate entry is Not in college and can\'t be marked into the class. Admitted after the door closed is Late; on campus and not in class is a Bunk.',
			'teacher.register.gateOff' => 'A manual day covers the gate, so the gate rule is off until its sheets are entered. Admitted after the door closed is Late; on campus and not in class is a Bunk.',
			'teacher.register.readOnlyClosed' => 'This day is closed. The Attendance Data Manager can reopen it with a reason to correct a mark.',
			'teacher.register.readOnlyNotYours' => 'You can read this register. Only the marker on this section\'s rota, or the Attendance Data Manager, marks it.',
			'teacher.register.readOnlyCancelled' => 'This class is cancelled: there is nothing to mark.',
			'teacher.register.readOnlyFuture' => 'This class is on {day}. A class can\'t be marked before it happens.',
			'teacher.register.toMarkSection' => 'To mark',
			'teacher.register.notInClassSection' => 'Not in class',
			'teacher.register.everyoneSection' => 'Students',
			'teacher.register.markPresent' => 'Present',
			'teacher.register.markLate' => 'Late',
			'teacher.register.markBunk' => 'Bunk',
			'teacher.register.markAbsent' => 'Not in college',
			'teacher.register.markExcused' => 'Excused',
			'teacher.register.markSuspended' => 'Suspended',
			'teacher.register.markHeld' => 'With staff',
			'teacher.register.cameBack' => 'Came back',
			'teacher.register.gateIn' => 'In {time}',
			'teacher.register.noGate' => 'No gate entry',
			'teacher.register.lockedLine' => '{reason}. Can\'t be marked into this class.',
			'teacher.register.onLeave' => 'On leave',
			'teacher.register.exemptionLine' => '{label} · {from}–{to}{offCampus}, by {by}. Not in the %.',
			'teacher.register.offCampus' => ', off campus',
			'teacher.register.holdTitle' => 'Called to {office}',
			'teacher.register.holdLine' => 'By {by}. With staff, not in the %; can\'t be marked until it is lifted.',
			'teacher.register.bunkFlagOpen' => 'Bunk flag with floor staff',
			'teacher.register.bunkFlagDone' => 'Bunk explained',
			'teacher.register.markFor' => 'Mark for {name}',
			'teacher.register.restPresent' => 'Rest present',
			'teacher.register.save' => 'Send marks',
			'teacher.register.saveCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Send 1 mark', other: 'Send {n} marks', ), 
			'teacher.register.nothingToSend' => 'All marks sent',
			'teacher.register.sending' => 'Sending…',
			'teacher.register.sent' => 'Sent at {time}',
			'teacher.register.sentFlags' => 'Sent at {time}. {n} bunk flags went to floor staff.',
			'teacher.register.queued' => 'Saved on this phone. Sends when you\'re back online.',
			'teacher.register.queuedRetry' => 'Send now',
			'teacher.register.failed' => 'Not sent: {reason}',
			'teacher.register.timesTitle' => 'Class times',
			'teacher.register.doorClosed' => 'Door closed',
			'teacher.register.classEnded' => 'Class ended',
			'teacher.register.notSet' => 'Not set',
			'teacher.register.clear' => 'Clear',
			'teacher.register.doorHint' => 'Between {from} and {to}',
			'teacher.register.endHint' => 'By {to}',
			'teacher.register.timeOutside' => 'Outside this class\'s slot',
			'teacher.register.timeFuture' => 'Later than now',
			'teacher.register.timeBeforeStart' => 'Before the door closed',
			'teacher.register.leaveTitle' => 'Send your marks first?',
			'teacher.register.leaveMessage' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'You\'ve marked 1 student since the last send.', other: 'You\'ve marked {n} students since the last send.', ), 
			'teacher.register.leaveSend' => 'Send marks',
			'teacher.register.leaveDiscard' => 'Discard changes',
			'teacher.register.loadFailed' => 'Couldn\'t load this register',
			'teacher.register.empty' => 'Nobody is on this class\'s list on this date.',
			'teacher.register.allMarked' => 'Everyone is marked',
			'teacher.classes.title' => 'Your week',
			'teacher.classes.findStudent' => 'Find a student',
			'teacher.classes.marks' => 'Marks',
			'teacher.homework.title' => 'Homework',
			'teacher.homework.setHomework' => 'Set homework',
			'teacher.homework.questionsRow' => 'Questions',
			'teacher.homework.questionsOpen' => '{n} open',
			'teacher.homework.toMarkSection' => 'Waiting to be marked',
			'teacher.homework.allSection' => 'All homework',
			'teacher.homework.none' => 'You haven\'t set any homework this year.',
			'teacher.homework.dueOn' => 'Due {date}',
			'teacher.homework.noDue' => 'No deadline',
			'teacher.homework.toMark' => '{n} to mark',
			'teacher.homework.handedIn' => '{n} of {total} handed in',
			'teacher.homework.marked' => '{n} marked',
			'teacher.homework.loadFailed' => 'Couldn\'t load your homework',
			'teacher.homework.detailTitle' => 'Homework',
			'teacher.homework.maxMarks' => 'Out of {n}',
			'teacher.homework.noMarks' => 'Not marked out of anything',
			'teacher.homework.files' => 'Files',
			'teacher.homework.subsToMark' => 'To mark',
			'teacher.homework.subsMarked' => 'Marked',
			'teacher.homework.subsMissing' => 'Not handed in',
			'teacher.homework.submittedAt' => 'Handed in {date}',
			'teacher.homework.late' => 'Late',
			'teacher.homework.markOf' => '{marks}/{max}',
			'teacher.homework.feedbackOnly' => 'Feedback given',
			'teacher.homework.detailFailed' => 'Couldn\'t load this homework',
			'teacher.homework.gradeTitle' => 'Mark {name}\'s work',
			'teacher.homework.theirAnswer' => 'Their answer',
			'teacher.homework.noAnswer' => 'Nothing written; check the files.',
			'teacher.homework.marksLabel' => 'Marks out of {max}',
			'teacher.homework.feedbackLabel' => 'Feedback',
			'teacher.homework.feedbackHint' => 'What they did well and what to work on',
			'teacher.homework.gradeSave' => 'Save mark',
			'teacher.homework.gradeSaved' => 'Marked',
			'teacher.homework.marksRequired' => 'Enter the marks',
			'teacher.homework.marksTooHigh' => 'At most {max}',
			'teacher.homework.formTitle' => 'Set homework',
			'teacher.homework.group' => 'Class',
			'teacher.homework.type' => 'Type',
			'teacher.homework.titleLabel' => 'Title',
			'teacher.homework.titleHint' => 'Chapter 4 review',
			'teacher.homework.descriptionLabel' => 'Instructions',
			'teacher.homework.descriptionHint' => 'What to do and how to hand it in',
			'teacher.homework.dueLabel' => 'Due',
			'teacher.homework.maxMarksLabel' => 'Out of (marks)',
			'teacher.homework.maxMarksHint' => 'Leave empty for feedback only',
			'teacher.homework.attach' => 'Add files',
			'teacher.homework.titleRequired' => 'Give the homework a title',
			'teacher.homework.groupRequired' => 'Pick a class',
			'teacher.homework.maxMarksInvalid' => 'A whole number above zero',
			'teacher.homework.submit' => 'Set homework',
			'teacher.homework.created' => 'Homework set',
			'teacher.queries.title' => 'Questions',
			'teacher.queries.none' => 'No questions about your homework.',
			'teacher.queries.open' => 'Open',
			'teacher.queries.answered' => 'Answered',
			'teacher.queries.resolved' => 'Resolved',
			'teacher.queries.closed' => 'Closed',
			'teacher.queries.fromStudent' => '{name} · {homework}',
			'teacher.queries.fromGuardian' => '{name} (parent) · {homework}',
			'teacher.queries.unread' => 'New',
			'teacher.queries.loadFailed' => 'Couldn\'t load the questions',
			'teacher.queries.threadFailed' => 'Couldn\'t load this question',
			'teacher.queries.replyHint' => 'Write a reply',
			_ => null,
		} ?? switch (path) {
			'teacher.queries.send' => 'Send',
			'teacher.queries.resolve' => 'Mark resolved',
			'teacher.queries.reopen' => 'Reopen',
			'teacher.queries.you' => 'You',
			'teacher.queries.private' => 'Only you and the student see this',
			'teacher.queries.classVisible' => 'The class can see this question',
			'teacher.queries.threadTitle' => 'Question',
			'teacher.queries.listTitle' => 'From your students',
			'teacher.students.title' => 'Students',
			'teacher.students.searchHint' => 'Name or student ID',
			'teacher.students.intro' => 'Students you teach',
			'teacher.students.none' => 'No students match.',
			'teacher.students.failed' => 'Couldn\'t search',
			'teacher.students.profileTitle' => 'Student',
			'teacher.students.profileFailed' => 'Couldn\'t load this student',
			'teacher.students.studentId' => 'Student ID {id}',
			'teacher.students.guardians' => 'Guardians',
			'teacher.students.noGuardians' => 'No guardian on record.',
			'teacher.students.alerts' => 'On the record',
			'teacher.students.primary' => 'Main contact',
			'teacher.students.attendance' => 'Attendance',
			'teacher.students.overallLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Overall {percent}% · {attended} of 1 class', other: 'Overall {percent}% · {attended} of {n} classes', ), 
			'teacher.students.overallNotYet' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Overall · {attended} of 1 class, not counting yet', other: 'Overall · {attended} of {n} classes, not counting yet', ), 
			'teacher.students.required' => '{requirement}% needed in every subject',
			'teacher.me.teachingSection' => 'Teaching',
			'teacher.me.studentsRow' => 'Find a student',
			'teacher.me.noticesRow' => 'Notice board',
			'teacher.me.helpSection' => 'Help & account',
			'teacher.me.helpdeskRow' => 'Portal help',
			'teacher.me.notificationsRow' => 'Notifications',
			'teacher.me.securityRow' => 'Password & security',
			'teacher.me.workSection' => 'Teaching work',
			'teacher.me.marksRow' => 'Marks & quizzes',
			'teacher.me.disciplineRow' => 'Discipline',
			'teacher.me.changesRow' => 'Subject changes',
			'teacher.me.meetingsRow' => 'Parent meetings',
			'teacher.me.peerRow' => 'Peer learning',
			'teacher.me.exemptionsRow' => 'Exemptions',
			'teacher.sync.signOutRegisters' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 register', other: '{n} registers', ), 
			'teacher.sync.signOutSheets' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 sheet of marks', other: '{n} sheets of marks', ), 
			'teacher.sync.signOutBoth' => '{registers} and {sheets} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.',
			'teacher.sync.signOutOne' => '{what} is still on this phone. Signing out deletes it. Connect to the internet and wait a moment to send it first.',
			'teacher.sync.signOutOnePlural' => '{what} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.',
			'teacher.marks.title' => 'Marks',
			'teacher.marks.loadFailed' => 'Couldn\'t load your assessments',
			'teacher.marks.declare' => 'Declare a quiz',
			'teacher.marks.toEnter' => 'Marks to enter',
			'teacher.marks.returned' => 'Returned for correction',
			'teacher.marks.withHoa' => 'Sent to the Head of Academics',
			'teacher.marks.done' => 'Approved',
			'teacher.marks.empty' => 'No assessments for your classes yet.',
			'teacher.marks.rowMeta' => '{subject} · {kind} · out of {max}',
			'teacher.marks.progress' => '{entered} of {total} in',
			'teacher.marks.dueOn' => 'Marks due {date}',
			'teacher.marks.overdue' => 'Marks were due {date}',
			'teacher.marks.sheetNotSent' => 'Not sent',
			'teacher.marks.sheetSubmitted' => 'With the HoA',
			'teacher.marks.sheetApproved' => 'Approved',
			'teacher.marks.sheetReturned' => 'Returned',
			'teacher.marks.sittingLoadFailed' => 'Couldn\'t load this assessment',
			'teacher.marks.outOf' => 'out of {max}',
			'teacher.marks.bandLine' => '{subject} · {kind} · {date}',
			'teacher.marks.enteredFigure' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 of {total} marked', other: '{n} of {total} marked', ), 
			'teacher.marks.cancelled' => 'This assessment was cancelled{reason}. It takes no marks.',
			'teacher.marks.allSections' => 'All my sections',
			'teacher.marks.onlyLeft' => 'Only those left',
			'teacher.marks.locked' => '{section}\'s marks are with the Head of Academics. They can be changed if they are returned.',
			'teacher.marks.approvedNote' => '{section}\'s marks are approved. A mark now only goes up on a raise you sign on the paper (§37).',
			'teacher.marks.returnedNote' => 'Returned by {who}: {reason}',
			'teacher.marks.notYours' => 'You can read this sheet. Its marks are entered by the section\'s teacher or the Academic Manager.',
			'teacher.marks.rules' => 'Marks count as soon as they reach the college. Tap a student, type the mark on the pad, then Next. Absent counts as zero unless the Head of Academics excuses it.',
			'teacher.marks.absent' => 'Absent',
			'teacher.marks.absentOn' => 'counts as zero',
			'teacher.marks.excused' => 'Excused',
			'teacher.marks.excusedBy' => 'Excused by the Head of Academics',
			'teacher.marks.notEntered' => 'Not entered',
			'teacher.marks.next' => 'Next',
			'teacher.marks.done2' => 'Done',
			'teacher.marks.padFor' => 'Marks for {name}',
			'teacher.marks.aboveMax' => 'The most is {max}.',
			'teacher.marks.keyDelete' => 'Delete',
			'teacher.marks.keyPoint' => 'Decimal point',
			'teacher.marks.save' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Send 1 mark', other: 'Send {n} marks', ), 
			'teacher.marks.saveNothing' => 'Nothing new to send',
			'teacher.marks.sending' => 'Sending…',
			'teacher.marks.queued' => 'Saved on this phone. They go when you\'re back online.',
			'teacher.marks.failed' => 'The college didn\'t take these marks: {reason}',
			'teacher.marks.submit' => 'Send to the HoA',
			'teacher.marks.submitLeft' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 student in {section} has no mark yet', other: '{n} students in {section} have no mark yet', ), 
			'teacher.marks.submitUnsent' => 'Send your marks first',
			'teacher.marks.submitted' => '{section}\'s marks are with the Head of Academics.',
			'teacher.marks.submitFailed' => 'Couldn\'t send the section: {reason}',
			'teacher.marks.leaveTitle' => 'Send these marks?',
			'teacher.marks.leaveMessage' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 mark hasn\'t been sent yet. It stays on this phone until it is.', other: '{n} marks haven\'t been sent yet. They stay on this phone until they are.', ), 
			'teacher.marks.leaveSend' => 'Send now',
			'teacher.marks.leaveKeep' => 'Keep on this phone',
			'teacher.marks.ofMarked' => 'of {total} marked',
			'teacher.marks.sent' => 'Sent',
			'teacher.marks.readyToSend' => 'All marks in: send to the Head of Academics',
			'teacher.quiz.title' => 'Declare a quiz',
			'teacher.quiz.intro' => 'A quiz is yours to set for your own sections, declared before the day it is held. The Academic Manager is told; no paper or room is needed.',
			'teacher.quiz.subject' => 'Subject',
			'teacher.quiz.sections' => 'Sections',
			'teacher.quiz.cycle' => 'Assessment cycle',
			'teacher.quiz.date' => 'Held on',
			'teacher.quiz.maxMarks' => 'Total marks',
			'teacher.quiz.titleLabel' => 'Title',
			'teacher.quiz.titleHint' => 'Optional, e.g. Kinematics quiz',
			'teacher.quiz.submit' => 'Declare quiz',
			'teacher.quiz.declared' => 'Quiz declared',
			'teacher.quiz.subjectRequired' => 'Choose the subject.',
			'teacher.quiz.sectionsRequired' => 'Choose at least one section.',
			'teacher.quiz.cycleRequired' => 'Choose the cycle.',
			'teacher.quiz.dateRequired' => 'A quiz is declared before the day: choose a later date.',
			'teacher.quiz.maxRequired' => 'Give the total marks.',
			'teacher.quiz.noQuiz' => 'Quizzes aren\'t set up for this college yet.',
			'teacher.quiz.loadFailed' => 'Couldn\'t load what a quiz needs',
			'teacher.discipline.title' => 'Discipline',
			'teacher.discipline.loadFailed' => 'Couldn\'t load discipline records',
			'teacher.discipline.empty' => 'No discipline records yet.',
			'teacher.discipline.scope' => 'Records you reported, and public records at your campus.',
			'teacher.discipline.open' => 'Open',
			'teacher.discipline.resolved' => 'Resolved',
			'teacher.discipline.public' => 'Public',
			'teacher.discipline.internal' => 'Staff only',
			'teacher.discipline.points' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 point', other: '{n} points', ), 
			'teacher.discipline.reportedBy' => 'Reported by {name}',
			'teacher.discipline.detailTitle' => 'Record',
			'teacher.discipline.student' => 'Student',
			'teacher.discipline.date' => 'Incident date',
			'teacher.discipline.category' => 'Category',
			'teacher.discipline.severity' => 'Severity',
			'teacher.discipline.visibility' => 'Who sees it',
			'teacher.discipline.pointsLabel' => 'Points',
			'teacher.discipline.description' => 'What happened',
			'teacher.discipline.actionTaken' => 'Action taken',
			'teacher.discipline.resolvedBy' => 'Resolved by {name}',
			'teacher.discipline.resolve' => 'Resolve',
			'teacher.discipline.resolveTitle' => 'Resolve this record',
			'teacher.discipline.resolveLabel' => 'What was done',
			'teacher.discipline.resolveRequired' => 'Say what was done.',
			'teacher.discipline.resolvedToast' => 'Record resolved',
			'teacher.discipline.formTitle' => 'New discipline record',
			'teacher.discipline.studentHint' => 'Search your students',
			'teacher.discipline.descriptionHint' => 'What happened, where, and who was there',
			'teacher.discipline.actionHint' => 'Optional',
			'teacher.discipline.visibilityPublic' => 'Student and parents',
			'teacher.discipline.visibilityPublicNote' => 'The student and their guardians see it in the portal, and the guardians are told.',
			'teacher.discipline.visibilityInternal' => 'Staff only',
			'teacher.discipline.visibilityInternalNote' => 'Only college staff see it.',
			'teacher.discipline.submit' => 'Report',
			'teacher.discipline.created' => 'Record reported',
			'teacher.discipline.studentRequired' => 'Choose the student.',
			'teacher.discipline.dateRequired' => 'Choose a date no later than today.',
			'teacher.discipline.descriptionRequired' => 'Describe what happened.',
			'teacher.discipline.pointsInvalid' => 'Give a whole number from 0.',
			'teacher.discipline.cat.behavior' => 'Behaviour',
			'teacher.discipline.cat.academic_dishonesty' => 'Academic dishonesty',
			'teacher.discipline.cat.bullying' => 'Bullying or harassment',
			'teacher.discipline.cat.property_damage' => 'Property damage',
			'teacher.discipline.cat.attendance' => 'Attendance or punctuality',
			'teacher.discipline.cat.dress_code' => 'Dress code',
			'teacher.discipline.cat.other' => 'Other',
			'teacher.discipline.sev.minor' => 'Minor',
			'teacher.discipline.sev.moderate' => 'Moderate',
			'teacher.discipline.sev.major' => 'Major',
			'teacher.discipline.sev.severe' => 'Severe',
			'teacher.discipline.newRecord' => 'New record',
			'teacher.changes.title' => 'Subject changes',
			'teacher.changes.loadFailed' => 'Couldn\'t load your requests',
			'teacher.changes.empty' => 'You haven\'t raised a request yet.',
			'teacher.changes.scope' => 'The requests you raised for students you teach. Counselling hears each one first.',
			'teacher.changes.late' => 'After the window',
			'teacher.changes.raisedOn' => 'Raised {date}',
			'teacher.changes.detailTitle' => 'Request',
			'teacher.changes.stage' => 'Where it is',
			'teacher.changes.outcome' => 'Outcome',
			'teacher.changes.effectiveOn' => 'Takes effect',
			'teacher.changes.placed' => 'Placed in',
			'teacher.changes.fromTo' => '{from} → {to}',
			'teacher.changes.reason' => 'Your reason',
			'teacher.changes.withdrawn' => 'Withdrawn {date}',
			'teacher.changes.gate1Due' => 'Counselling meets the student by {date}',
			'teacher.changes.appeal' => 'Appeal',
			'teacher.changes.appealFiled' => 'Appealed {date} · {outcome}',
			'teacher.changes.appealPending' => 'waiting',
			'teacher.changes.formTitle' => 'Ask for a subject change',
			'teacher.changes.intro' => 'You can ask to withdraw a student you teach from your subject, or to move them to another section of it.',
			'teacher.changes.student' => 'Student',
			'teacher.changes.studentHint' => 'Search the students you teach',
			'teacher.changes.kindDrop' => 'Withdraw from subject',
			'teacher.changes.kindTeacher' => 'Change section',
			'teacher.changes.subject' => 'Subject',
			'teacher.changes.section' => 'Move to',
			'teacher.changes.reasonLabel' => 'Reason',
			'teacher.changes.reasonHint' => 'Optional, for Counselling',
			'teacher.changes.submit' => 'Send to Counselling',
			'teacher.changes.lateNote' => 'The request window has closed, so the Dean decides this first.',
			'teacher.changes.fewSubjects' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'This student takes 1 subject. Fewer than three needs the Dean\'s approval.', other: 'This student takes {n} subjects. Fewer than three needs the Dean\'s approval.', ), 
			'teacher.changes.openRequest' => 'This student already has a request in progress. It is decided as one.',
			'teacher.changes.notEnrolled' => 'This student isn\'t enrolled this year.',
			'teacher.changes.notTaught' => 'You don\'t teach this student a subject that can change.',
			'teacher.changes.noSections' => 'No other section of this subject is open to this class.',
			'teacher.changes.loadingOptions' => 'Checking what can be asked…',
			'teacher.changes.optionsFailed' => 'Couldn\'t check this student',
			'teacher.changes.created' => 'Sent to Counselling',
			'teacher.changes.studentRequired' => 'Choose the student.',
			'teacher.changes.subjectRequired' => 'Choose the subject.',
			'teacher.changes.sectionRequired' => 'Choose the section to move to.',
			'teacher.changes.newRequest' => 'Ask for a change',
			'teacher.changes.yours' => 'Your requests',
			'teacher.meetings.title' => 'Parent meetings',
			'teacher.meetings.loadFailed' => 'Couldn\'t load meeting requests',
			'teacher.meetings.empty' => 'No meeting requests.',
			'teacher.meetings.scope' => 'Requests addressed to you, from guardians and from you.',
			'teacher.meetings.pending' => 'Waiting',
			'teacher.meetings.responded' => 'Answered',
			'teacher.meetings.closed' => 'Closed',
			'teacher.meetings.from' => 'From {name}',
			'teacher.meetings.invited' => 'Invited: {names}',
			'teacher.meetings.proposed' => 'Proposed for {when}',
			'teacher.meetings.detailTitle' => 'Meeting request',
			'teacher.meetings.student' => 'Student',
			'teacher.meetings.about' => 'About',
			'teacher.meetings.message' => 'Message',
			'teacher.meetings.response' => 'Your answer',
			'teacher.meetings.respondedBy' => 'Answered by {name}, {when}',
			'teacher.meetings.respond' => 'Answer',
			'teacher.meetings.close' => 'Close the request',
			'teacher.meetings.respondTitle' => 'Answer this request',
			'teacher.meetings.respondLabel' => 'Your answer',
			'teacher.meetings.respondHint' => 'When and where to meet, or what was agreed',
			'teacher.meetings.respondRequired' => 'Write your answer.',
			'teacher.meetings.respondAs' => 'Then',
			'teacher.meetings.keepOpen' => 'Keep it open',
			'teacher.meetings.closeIt' => 'Close it',
			'teacher.meetings.answered' => 'Answer sent',
			'teacher.meetings.formTitle' => 'Invite parents to a meeting',
			'teacher.meetings.intro' => 'The student\'s guardians are invited and the college office sees the request.',
			'teacher.meetings.studentHint' => 'Search your students',
			'teacher.meetings.guardians' => 'Invite',
			'teacher.meetings.noGuardians' => 'No guardian is linked to this student. The college office can add one.',
			'teacher.meetings.loadingGuardians' => 'Finding the guardians…',
			'teacher.meetings.notYourStudent' => 'You can invite the parents of students you teach. For anyone else, ask the college office.',
			'teacher.meetings.reason' => 'Reason',
			'teacher.meetings.subject' => 'Subject',
			'teacher.meetings.subjectHint' => 'e.g. Physics progress this term',
			'teacher.meetings.messageHint' => 'What you\'d like to talk about',
			'teacher.meetings.when' => 'Proposed time',
			'teacher.meetings.whenHint' => 'Optional',
			'teacher.meetings.submit' => 'Send invitation',
			'teacher.meetings.created' => 'Invitation sent',
			'teacher.meetings.studentRequired' => 'Choose the student.',
			'teacher.meetings.guardiansRequired' => 'Invite at least one guardian.',
			'teacher.meetings.subjectRequired' => 'Give a subject.',
			'teacher.meetings.messageRequired' => 'Write a message.',
			'teacher.meetings.act.general_update' => 'General update',
			'teacher.meetings.act.academic_concern' => 'Academic concern',
			'teacher.meetings.act.attendance' => 'Attendance',
			'teacher.meetings.act.behavioral' => 'Behaviour',
			'teacher.meetings.act.discipline' => 'Discipline',
			'teacher.meetings.invite' => 'Invite parents',
			'teacher.peer.title' => 'Peer learning',
			'teacher.peer.loadFailed' => 'Couldn\'t load peer learning',
			'teacher.peer.intro' => 'Students who want to tutor your subject, the tutors, and the classes they run.',
			'teacher.peer.waiting' => 'Waiting for a decision',
			'teacher.peer.tutors' => 'Tutors',
			'teacher.peer.classes' => 'Classes',
			'teacher.peer.ended' => 'Not going ahead',
			'teacher.peer.none' => 'Nothing here.',
			'teacher.peer.standing' => '{band} · average {avg}% · attendance {att}%',
			'teacher.peer.blocked' => 'Can\'t tutor: {why}',
			'teacher.peer.approve' => 'Approve',
			'teacher.peer.reject' => 'Don\'t approve',
			'teacher.peer.rejectTitle' => 'Don\'t approve this tutor',
			'teacher.peer.rejectLabel' => 'Note for the student',
			'teacher.peer.rejectHint' => 'Optional',
			'teacher.peer.withdraw' => 'Withdraw offer',
			'teacher.peer.revoke' => 'Revoke',
			'teacher.peer.revokeTitle' => 'Revoke this tutor',
			'teacher.peer.revokeLabel' => 'Reason',
			'teacher.peer.reasonRequired' => 'Give the reason.',
			'teacher.peer.notYours' => 'Decided by the student\'s own subject teacher',
			'teacher.peer.thisWeek' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 class this week', other: '{n} classes this week', ), 
			'teacher.peer.noShows' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 no-show', other: '{n} no-shows', ), 
			'teacher.peer.classLine' => '{subject} · {tutor} · {when}',
			'teacher.peer.joined' => '{joined} of {capacity} joined',
			'teacher.peer.next' => 'Next: {when}',
			'teacher.peer.noShow' => 'Tutor didn\'t come',
			'teacher.peer.cancelClass' => 'Cancel class',
			'teacher.peer.cancelTitle' => 'Cancel this class',
			'teacher.peer.cancelLabel' => 'Reason',
			'teacher.peer.done' => 'Done',
			'teacher.peer.weekday."0"' => 'Mondays',
			'teacher.peer.weekday."1"' => 'Tuesdays',
			'teacher.peer.weekday."2"' => 'Wednesdays',
			'teacher.peer.weekday."3"' => 'Thursdays',
			'teacher.peer.weekday."4"' => 'Fridays',
			'teacher.peer.weekday."5"' => 'Saturdays',
			'teacher.peer.weekday."6"' => 'Sundays',
			'teacher.exemptions.title' => 'Exemptions',
			'teacher.exemptions.loadFailed' => 'Couldn\'t load exemptions',
			'teacher.exemptions.empty' => 'No exemptions yet.',
			'teacher.exemptions.intro' => 'Students you pull out of class show as Excused in the register, with the reason.',
			'teacher.exemptions.active' => 'Today and coming',
			'teacher.exemptions.past' => 'Past',
			'teacher.exemptions.cancelled' => 'Cancelled',
			'teacher.exemptions.statusActive' => 'On',
			'teacher.exemptions.statusPast' => 'Ended',
			'teacher.exemptions.statusCancelled' => 'Cancelled',
			'teacher.exemptions.offCampus' => 'Off campus',
			'teacher.exemptions.window' => '{date} · {from}–{to}',
			'teacher.exemptions.students' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 student', other: '{n} students', ), 
			'teacher.exemptions.back' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 back', other: '{n} back', ), 
			'teacher.exemptions.issuedBy' => 'Issued by {name}',
			'teacher.exemptions.detailTitle' => 'Exemption',
			'teacher.exemptions.cameBack' => 'Came back',
			'teacher.exemptions.backAt' => 'Back {time}',
			'teacher.exemptions.out' => 'Out',
			'teacher.exemptions.endEarly' => 'End early',
			'teacher.exemptions.endEarlyTitle' => 'End this exemption now?',
			'teacher.exemptions.endEarlyBody' => 'Everyone still out goes back to their classes, and the register marks them as the gate shows them.',
			'teacher.exemptions.cancel' => 'Cancel exemption',
			'teacher.exemptions.cancelTitle' => 'Cancel this exemption?',
			'teacher.exemptions.cancelBody' => 'The students are no longer excused. Their teachers are told.',
			'teacher.exemptions.released' => 'Marked as back',
			'teacher.exemptions.ended' => 'Exemption ended',
			'teacher.exemptions.cancelledToast' => 'Exemption cancelled',
			'teacher.exemptions.formTitle' => 'Pull students out',
			'teacher.exemptions.department' => 'For',
			'teacher.exemptions.category' => 'Reason',
			'teacher.exemptions.note' => 'Note',
			'teacher.exemptions.noteHint' => 'e.g. Inter-college debate at LUMS',
			'teacher.exemptions.date' => 'Date',
			'teacher.exemptions.from' => 'From',
			'teacher.exemptions.to' => 'Until',
			'teacher.exemptions.offCampusLabel' => 'Off campus (a trip)',
			'teacher.exemptions.offCampusNote' => 'The gate lets them out and back in during the window, and their parents are told.',
			'teacher.exemptions.studentsLabel' => 'Students',
			'teacher.exemptions.addStudent' => 'Add a student',
			'teacher.exemptions.addClass' => 'Add a class',
			'teacher.exemptions.studentHint' => 'Name or student ID',
			'teacher.exemptions.classHint' => 'Search classes',
			'teacher.exemptions.check' => 'Check',
			'teacher.exemptions.checking' => 'Checking classes…',
			'teacher.exemptions.preview' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, zero: 'They miss no classes.', one: 'They miss 1 class.', other: 'They miss {n} classes.', ), 
			'teacher.exemptions.blocked' => 'Not pulled out: {names}',
			'teacher.exemptions.clashes' => 'Has an assessment in that window: {names}',
			'teacher.exemptions.acknowledge' => 'Pull them out anyway',
			'teacher.exemptions.submit' => 'Pull out',
			'teacher.exemptions.created' => 'Students pulled out',
			'teacher.exemptions.reasonRequired' => 'Choose what it\'s for.',
			'teacher.exemptions.noteRequired' => 'Add a note.',
			'teacher.exemptions.dateRequired' => 'Choose today or a later date.',
			'teacher.exemptions.windowRequired' => 'The end has to be after the start.',
			'teacher.exemptions.studentsRequired' => 'Add at least one student.',
			'teacher.exemptions.noDepartment' => 'You aren\'t in a department that issues exemptions.',
			'teacher.exemptions.loadOptionsFailed' => 'Couldn\'t load what you can issue',
			'teacher.exemptions.pullOut' => 'Pull students out',
			'teacher.exemptions.statusToday' => 'Today',
			'teacher.exemptions.studentsHeader' => 'Students',
			'counselling.title' => 'Counselling',
			'counselling.meSection' => 'Counselling',
			'counselling.mySessions' => 'My sessions',
			'counselling.loadFailed' => 'Couldn\'t load your students',
			'counselling.empty' => 'No students are allocated to you this year.',
			'counselling.noMatch' => 'No students match.',
			'counselling.searchLabel' => 'Find a student',
			'counselling.searchHint' => 'Name or student ID',
			'counselling.tallyStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'student', other: 'students', ), 
			'counselling.tallyAttention' => 'need you',
			'counselling.tallyFrozen' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'portal frozen', other: 'portals frozen', ), 
			'counselling.sessionsRow' => 'My sessions',
			'counselling.freezesRow' => 'Portal freezes',
			'counselling.recommendationsRow' => 'Recommendations',
			'counselling.sharedRow' => 'Notes shared with me',
			'counselling.chip' => '{label} · {n}',
			'counselling.filter.all' => 'All',
			'counselling.filter.attention' => 'Need you',
			'counselling.filter.flagged' => 'Flagged',
			'counselling.filter.frozen' => 'Frozen',
			'counselling.shown' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 student', other: '{n} students', ), 
			'counselling.thresholds' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 attendance flag', other: '{n} attendance flags', ), 
			'counselling.recommendedMark' => '{wants} recommended',
			'counselling.frozenPill' => 'Frozen',
			'counselling.flaggedPill' => 'Flagged',
			'counselling.attendance' => 'Attendance {percent}%',
			'counselling.attendanceCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{attended} of 1 class', other: '{attended} of {n} classes', ), 
			'counselling.thresholdLabel' => 'Attendance flags',
			'counselling.overall' => 'Overall',
			'counselling.thresholdLine' => '{course}: {percent}% (below {level}%)',
			'counselling.flagTitle' => 'Counselling flag',
			'counselling.freezeTitle' => 'Portal frozen',
			'counselling.since' => 'Since {date}',
			'counselling.reviewOn' => 'Review on {date}',
			'counselling.clearFlag' => 'Clear the flag',
			'counselling.lift' => 'Lift the freeze',
			'counselling.recommendationOpen' => '{wants} recommended',
			'counselling.recommendationWaiting' => 'With the Head of Academics. You are told when they decide.',
			'counselling.historyFailed' => 'Couldn\'t load the sessions',
			'counselling.history' => 'Counselling history',
			'counselling.noHistory' => 'No counselling sessions yet.',
			'counselling.logSession' => 'Log a session',
			'counselling.proposeSession' => 'Propose a session',
			'counselling.moreActions' => 'Flag, freeze or recommend',
			'counselling.raiseFlag' => 'Flag for attendance',
			'counselling.freezePortal' => 'Freeze the portal',
			'counselling.recommend' => 'Recommend to the Head of Academics',
			'counselling.raiseFlagTitle' => 'Flag for attendance',
			'counselling.flagNote' => 'Why you are flagging them',
			'counselling.flagHint' => 'The Head of Academics is told and reads this.',
			'counselling.flagRequired' => 'Say why you are flagging them.',
			'counselling.clearFlagTitle' => 'Clear the flag',
			'counselling.clearNote' => 'Why the flag is cleared',
			'counselling.clearRequired' => 'Say why the flag is cleared.',
			'counselling.liftTitle' => 'Lift {name}\'s freeze?',
			'counselling.liftNote' => 'Note',
			'counselling.liftHint' => 'Optional. Kept with the freeze; the student does not see it.',
			'counselling.done.flagged' => 'Flagged. The Head of Academics is told.',
			'counselling.done.cleared' => 'Flag cleared',
			'counselling.done.frozen' => 'Portal frozen. The Head of Academics is told.',
			'counselling.done.lifted' => 'Freeze lifted. Their portal is open again.',
			'counselling.done.recommended' => 'Sent to the Head of Academics',
			'counselling.kind.wellness' => 'Wellness',
			'counselling.kind.academic' => 'Academic',
			'counselling.kind.career' => 'Career',
			'counselling.kind.change' => 'Subject change hearing',
			'counselling.status.proposed' => 'Proposed',
			'counselling.status.held' => 'Held',
			'counselling.status.missed' => 'Missed',
			'counselling.status.cancelled' => 'Cancelled',
			'counselling.kindSession' => '{kind} session',
			'counselling.privateHiddenShort' => 'Private note not shared with you',
			'counselling.sessionTitle' => 'Session',
			'counselling.sessionFailed' => 'Couldn\'t load the session',
			'counselling.saved' => 'Saved',
			'counselling.markHeld' => 'Mark held',
			'counselling.markMissed' => 'Mark missed',
			'counselling.cancelSession' => 'Cancel the session',
			'counselling.missedTitle' => 'Mark this session missed?',
			'counselling.missedMessage' => '{name} did not come. You can propose another time.',
			'counselling.cancelTitle' => 'Cancel the session',
			'counselling.cancelReason' => 'Reason',
			'counselling.cancelHint' => 'Optional. The student is told the session is off.',
			'counselling.historyLog' => 'History',
			'counselling.logAction.proposed' => 'Proposed',
			'counselling.logAction.recorded' => 'Recorded',
			'counselling.logAction.moved' => 'Moved',
			'counselling.logAction.held' => 'Held',
			'counselling.logAction.missed' => 'Missed',
			'counselling.logAction.cancelled' => 'Cancelled',
			'counselling.logAction.edited' => 'Edited',
			'counselling.logAction.excused' => 'Classes excused',
			'counselling.logAction.repeated' => 'Repeated',
			'counselling.logAction.shared' => 'Shared',
			'counselling.logAction.unshared' => 'Sharing stopped',
			'counselling.logAction.commitment' => 'Commitment added',
			'counselling.student' => 'Student',
			'counselling.type' => 'Type',
			'counselling.heldOn' => 'Held on',
			'counselling.when' => 'When',
			'counselling.place' => 'Place',
			'counselling.counsellor' => 'Counsellor',
			'counselling.followUp' => 'Follow up on',
			'counselling.excused' => 'Classes excused',
			'counselling.editableUntil' => 'You can change the notes until {date}.',
			'counselling.minutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 minute', other: '{n} minutes', ), 
			'counselling.studentNote' => 'Student note',
			'counselling.studentNoteWho' => 'The student reads this once the session is held.',
			'counselling.studentNoteLater' => 'The student will read this once the session is held.',
			'counselling.noStudentNote' => 'No student note.',
			'counselling.privateNote' => 'Private note',
			'counselling.privateNoteField' => 'Your private note',
			'counselling.privateNoteWho' => 'Only you, the student\'s counsellor, the Dean and anyone you share it with. Never shown to the student or their parents.',
			'counselling.noPrivateNote' => 'No private note.',
			'counselling.privateHidden' => 'There is a private note; it has not been shared with you.',
			'counselling.wellnessNoNotes' => 'A Wellness session records only that it happened, so it keeps no notes.',
			'counselling.commitments' => 'Commitments',
			'counselling.noCommitments' => 'No commitments yet.',
			'counselling.commitmentStatus.awaiting' => 'Waiting for the student',
			'counselling.commitmentStatus.accepted' => 'Accepted',
			'counselling.commitmentStatus.rejected' => 'Rejected',
			'counselling.commitmentStatus.not_answered' => 'Not answered',
			'counselling.commitmentStatus.kept' => 'Kept',
			'counselling.commitmentStatus.broken' => 'Broken',
			'counselling.commitmentStatus.dropped' => 'Dropped',
			'counselling.dueBy' => 'Due {date}',
			'counselling.ifNot' => 'If not: {consequence}',
			'counselling.rejectedBecause' => 'Rejected: {reason}',
			'counselling.closeCommitment' => 'Close',
			'counselling.kept' => 'Kept',
			'counselling.broken' => 'Broken',
			'counselling.dropped' => 'Drop it',
			'counselling.closeTitle' => 'Close the commitment',
			'counselling.closeNote' => 'Note',
			'counselling.optional' => 'Optional',
			'counselling.addCommitment' => 'Add a commitment',
			'counselling.commitTitle' => 'Add a commitment',
			'counselling.commitLead' => 'The student is told and has three days to accept or reject it.',
			'counselling.commitWhat' => 'What the student will do',
			'counselling.commitWhatHint' => 'Hand in both missing Chemistry practicals',
			'counselling.commitWhatRequired' => 'Say what the student will do.',
			'counselling.commitDue' => 'By',
			'counselling.commitDueRequired' => 'Choose a day from today on.',
			'counselling.commitConsequence' => 'If they don\'t',
			'counselling.commitConsequenceHint' => 'A meeting with the Head of Academics and parents',
			'counselling.commitConsequenceRequired' => 'Say what happens if they don\'t.',
			'counselling.committed' => 'Commitment added. The student is told.',
			'counselling.sharedWith' => 'Private note shared with',
			'counselling.shareExplainer' => 'Each reader is told. Sharing can be stopped at any time.',
			'counselling.notShared' => 'Not shared.',
			'counselling.share' => 'Share the private note',
			_ => null,
		} ?? switch (path) {
			'counselling.unshare' => 'Stop sharing',
			'counselling.unshareTitle' => 'Stop sharing with {target}?',
			'counselling.unshareMessage' => 'They no longer read this private note. The record keeps that it was shared.',
			'counselling.shareTitle' => 'Share the private note',
			'counselling.shareLead' => 'Pick departments (everyone HR placed in them at the campus) or named staff.',
			'counselling.shareRequired' => 'Pick a department or a member of staff.',
			'counselling.loadingOptions' => 'Loading who you can share with…',
			'counselling.departments' => 'Departments',
			'counselling.people' => 'People',
			'counselling.searchStaff' => 'Find a member of staff',
			'counselling.sharedToast' => 'Shared. They are told.',
			'counselling.logTitle' => 'Log a session',
			'counselling.proposeTitle' => 'Propose a session',
			'counselling.holdTitle' => 'Mark held',
			'counselling.logSubmit' => 'Log the session',
			'counselling.proposeSubmit' => 'Propose',
			'counselling.logged' => 'Session logged',
			'counselling.proposed' => 'Session proposed. The student is told.',
			'counselling.held' => 'Session marked held',
			'counselling.topic' => 'Topic',
			'counselling.topicHint' => 'Monthly check-in',
			'counselling.day' => 'Day',
			'counselling.time' => 'Time',
			'counselling.timeRequired' => 'Pick a day and a time still to come.',
			'counselling.duration' => 'Length in minutes',
			'counselling.durationInvalid' => 'A session is 5 minutes to 4 hours long.',
			'counselling.placeHint' => 'Counselling room 2',
			'counselling.heldOnHelp' => 'Up to 30 days back.',
			'counselling.heldOnInvalid' => 'Pick a day from the last 30 days, not one still to come.',
			'counselling.checkHint' => 'Pick a day and a time to check them against the student\'s classes.',
			'counselling.checking' => 'Checking the student\'s classes…',
			'counselling.noClash' => 'No classes at that time.',
			'counselling.clashTitle' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'This is during a class', other: 'This is during {n} classes', ), 
			'counselling.clashLine' => '{subject}, {from}–{to}',
			'counselling.assessment' => 'an assessment',
			'counselling.clashConfirm' => 'Tick this to go ahead, or pick another time.',
			'counselling.sunday' => 'That is a Sunday.',
			'counselling.clashGoAhead' => 'Go ahead: the class is excused (with a counsellor)',
			'counselling.flaggedNow' => 'Flagged: {note}',
			'counselling.freezeFormTitle' => 'Freeze the portal',
			'counselling.freezeWhatTitle' => 'What {name} will see',
			'counselling.freezeStudentSees' => 'They can still sign in, but their student portal shows only "Please see your counsellor. Your portal opens again once they lift the freeze." Nothing else opens until you lift it.',
			'counselling.freezeNotAffected' => 'Classes, the gate and the parent portal are not affected. It is not a suspension. The Head of Academics is told.',
			'counselling.freezeReason' => 'Reason',
			'counselling.freezeReasonWho' => 'Read by counselling, the Head of Academics and the Dean. Never shown to the student.',
			'counselling.freezeReasonRequired' => 'Write the reason for the freeze.',
			'counselling.reviewDate' => 'Review on',
			'counselling.reviewHelp' => 'Optional. You are reminded on the day; it never lifts the freeze by itself.',
			'counselling.reviewInvalid' => 'Pick a day still to come.',
			'counselling.freezeConfirmTitle' => 'Freeze {name}\'s portal?',
			'counselling.freezeConfirmMessage' => 'Their student portal closes now and shows only "Please see your counsellor" until you lift it.',
			'counselling.recommendTitle' => 'Recommend to the Head of Academics',
			'counselling.recommendSubmit' => 'Send the recommendation',
			'counselling.recommendLead' => 'You recommend; the Head of Academics decides for {name} and you are told.',
			'counselling.recommendWants' => 'Recommend',
			'counselling.recommendReason' => 'Why',
			'counselling.recommendReasonRequired' => 'Write the reason for the recommendation.',
			'counselling.wants.probation' => 'Probation',
			'counselling.wants.suspension' => 'Suspension',
			'counselling.upcoming' => 'Coming up',
			'counselling.noUpcoming' => 'Nothing proposed.',
			'counselling.past' => 'Held, missed and cancelled',
			'counselling.noPast' => 'No sessions yet.',
			'counselling.freezesTitle' => 'Portal freezes',
			'counselling.freezesFailed' => 'Couldn\'t load the freezes',
			'counselling.freezesScope' => 'Freezes at your campus. Open one to lift it from the student\'s page.',
			'counselling.inForce' => 'In force',
			'counselling.noneInForce' => 'No portal is frozen.',
			'counselling.lifted' => 'Lifted',
			'counselling.noneLifted' => 'None lifted yet.',
			'counselling.liftedOn' => 'Lifted {date}',
			'counselling.recommendationsTitle' => 'Recommendations',
			'counselling.recommendationsFailed' => 'Couldn\'t load the recommendations',
			'counselling.openRecommendations' => 'With the Head of Academics',
			'counselling.noOpenRecommendations' => 'Nothing waiting.',
			'counselling.decided' => 'Decided',
			'counselling.noDecided' => 'Nothing decided yet.',
			'counselling.outcome.open' => 'Open',
			'counselling.outcome.acted' => 'Acted on',
			'counselling.outcome.declined' => 'Declined',
			'counselling.byOn' => '{name}, {date}',
			'counselling.declinedBecause' => 'Declined: {reason}',
			'counselling.decline' => 'Decline',
			'counselling.declineTitle' => 'Decline the recommendation for {name}',
			'counselling.declineReason' => 'Why',
			'counselling.declineHint' => 'The counsellor reads this.',
			'counselling.declineRequired' => 'Tell the counsellor why.',
			'counselling.declined' => 'Declined. The counsellor is told.',
			'counselling.sharedTitle' => 'Notes shared with me',
			'counselling.sharedFailed' => 'Couldn\'t load the shared notes',
			'counselling.sharedScope' => 'Private notes other counsellors shared with you or your department. Keep them to yourself.',
			'counselling.noShared' => 'Nothing has been shared with you.',
			'counselling.stdIdLine' => 'Student ID {id}',
			'counselling.attendanceShort' => 'attendance',
			'counselling.classesAttended' => 'classes attended',
			'counselling.openFlags' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'attendance flag', other: 'attendance flags', ), 
			'staff.me.section' => 'My work',
			'staff.me.leaveRow' => 'My leave',
			'staff.me.payslipsRow' => 'My payslips',
			'staff.me.attendanceRow' => 'My attendance',
			'staff.me.cardRow' => 'My staff card',
			'staff.me.hrRow' => 'HR notices and meetings',
			'staff.me.complaintsRow' => 'Staff complaints',
			'staff.leave.title' => 'My leave',
			'staff.leave.loadFailed' => 'Couldn\'t load your leave',
			'staff.leave.notOnRoster' => 'Not on this campus\'s attendance roster',
			'staff.leave.notOnRosterBody' => 'Leave is requested on the campus whose gate register you are on. Ask HR to add you.',
			'staff.leave.apply' => 'Apply for leave',
			'staff.leave.pending' => 'Waiting for a decision',
			'staff.leave.noPending' => 'Nothing waiting.',
			'staff.leave.decided' => 'Earlier requests',
			'staff.leave.noDecided' => 'No earlier requests.',
			'staff.leave.unspecified' => 'Not specified',
			'staff.leave.halfDay' => 'Half day',
			'staff.leave.withdraw' => 'Withdraw',
			'staff.leave.withdrawTitle' => 'Withdraw this request?',
			'staff.leave.withdrawMessage' => 'Your request for {dates} is withdrawn before anyone decides it.',
			'staff.leave.withdrawn' => 'Request withdrawn',
			'staff.leave.noBalances' => 'No leave balances are set up for you this year.',
			'staff.leave.leftOf' => 'left of {total}',
			'staff.leave.notCounted' => 'not counted against a quota',
			'staff.leave.formTitle' => 'Apply for leave',
			'staff.leave.submit' => 'Send the request',
			'staff.leave.submitted' => 'Request sent. You are told when it is decided.',
			'staff.leave.type' => 'Leave type',
			'staff.leave.from' => 'From',
			'staff.leave.to' => 'To',
			'staff.leave.datesRequired' => 'Pick the first and last day.',
			'staff.leave.orderInvalid' => 'The last day cannot be before the first.',
			'staff.leave.tooLong' => 'One request covers at most {n} days.',
			'staff.leave.halfDayNote' => 'Only for a single day.',
			'staff.leave.reason' => 'Reason',
			'staff.leave.reasonHint' => 'What it is for',
			'staff.leave.reasonRequired' => 'Give a reason.',
			'staff.leave.leftLine' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{left} of {total} day left', other: '{left} of {total} days left', ), 
			'staff.leave.chargedNote' => 'Only days you were rostered to work are charged: weekends, off-days and closures are free.',
			'staff.leave.notCountedNote' => 'This type does not use up your quota.',
			'staff.leave.days' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 day', other: '{shown} days', ), 
			'staff.leave.covers' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'This request covers 1 day', other: 'This request covers {shown} days', ), 
			'staff.leave.status.pending' => 'Pending',
			'staff.leave.status.approved' => 'Approved',
			'staff.leave.status.rejected' => 'Rejected',
			'staff.leave.status.cancelled' => 'Withdrawn',
			'staff.leave.status.voided' => 'Voided',
			'staff.payslips.title' => 'My payslips',
			'staff.payslips.loadFailed' => 'Couldn\'t load your payslips',
			'staff.payslips.empty' => 'No payslips yet',
			'staff.payslips.emptyBody' => 'They appear here once the college releases them.',
			'staff.payslips.months' => 'Months',
			'staff.payslips.fullMonth' => 'Full month',
			'staff.payslips.netPay' => 'Net pay',
			'staff.payslips.latest' => '{period}',
			'staff.payslips.open' => 'Open the payslip',
			'staff.payslips.summary' => 'This month',
			'staff.payslips.gross' => 'Gross',
			'staff.payslips.deductions' => 'Total deductions',
			'staff.payslips.employerNote' => 'Paid by the college on top of your pay; not taken from it.',
			'staff.payslips.openPdf' => 'Open as PDF',
			'staff.payslips.unpaidDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 unpaid day', other: '{shown} unpaid days', ), 
			'staff.payslips.paidDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 of {of} days paid', other: '{shown} of {of} days paid', ), 
			'staff.payslips.group.earning' => 'Earnings',
			'staff.payslips.group.deduction' => 'Deductions',
			'staff.payslips.group.statutory' => 'Tax and statutory',
			'staff.payslips.group.correction' => 'Backdated corrections',
			'staff.payslips.group.employer_contribution' => 'Paid by the college for you',
			'staff.attendance.title' => 'My attendance',
			'staff.attendance.loadFailed' => 'Couldn\'t load your attendance',
			'staff.attendance.earlier' => 'Earlier month',
			'staff.attendance.later' => 'Later month',
			'staff.attendance.notStaff' => 'This is for college staff.',
			'staff.attendance.present' => 'present',
			'staff.attendance.late' => 'late',
			'staff.attendance.absent' => 'absent',
			'staff.attendance.missing' => 'missing checkouts',
			'staff.attendance.scanOut' => 'Scan out at the gate when you leave. HR reviews missing checkouts.',
			'staff.attendance.days' => 'Day by day',
			'staff.attendance.noDays' => 'No gate records this month.',
			'staff.attendance.inAt' => 'In {time}',
			'staff.attendance.outAt' => 'Out {time}',
			'staff.attendance.noCheckout' => 'No check-out',
			'staff.attendance.lateBy' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 minute late', other: '{n} minutes late', ), 
			'staff.attendance.status.present' => 'Present',
			'staff.attendance.status.late' => 'Late',
			'staff.attendance.status.absent' => 'Absent',
			'staff.attendance.status.excused' => 'On leave',
			'staff.attendance.status.half_day' => 'Half day',
			'staff.attendance.status.early_out' => 'Left early',
			'staff.attendance.status.incomplete' => 'Incomplete',
			'staff.attendance.status.no_class' => 'Not required',
			'staff.card.title' => 'My staff card',
			'staff.card.loadFailed' => 'Couldn\'t load your card',
			'staff.card.staff' => 'Staff',
			'staff.card.code' => 'Staff {code}',
			'staff.card.barcodeMissing' => 'No barcode yet. Ask the ID card office.',
			'staff.card.gateNote' => 'Show this at the gate. It is kept on your phone, so it works without signal.',
			'staff.card.noPhoto' => 'No photo on file. HR adds it to your record.',
			'staff.hr.title' => 'HR notices and meetings',
			'staff.hr.loadFailed' => 'Couldn\'t load your HR notices',
			'staff.hr.meetings' => 'HR meetings coming up',
			'staff.hr.noMeetings' => 'No HR meetings coming up.',
			'staff.hr.callIn' => 'Please come to the HR office',
			'staff.hr.sittingIn' => 'you are sitting in',
			'staff.hr.notices' => 'Notices from HR',
			'staff.hr.noNotices' => 'No notices from HR.',
			'staff.hr.sentOn' => 'Sent {date}',
			'staff.complaints.title' => 'Staff complaints',
			'staff.complaints.loadFailed' => 'Couldn\'t load the complaints',
			'staff.complaints.scope' => 'Complaints at your campus, for HR.',
			'staff.complaints.file' => 'File a complaint',
			'staff.complaints.open' => 'Open',
			'staff.complaints.noOpen' => 'No open complaints.',
			'staff.complaints.closed' => 'Closed',
			'staff.complaints.noClosed' => 'None closed yet.',
			'staff.complaints.from' => 'From {name}',
			'staff.complaints.detailTitle' => 'Complaint',
			'staff.complaints.complainant' => 'Made by',
			'staff.complaints.about' => 'About',
			'staff.complaints.incidentOn' => 'Incident on',
			'staff.complaints.filed' => 'Filed',
			'staff.complaints.description' => 'What happened',
			'staff.complaints.outcome' => 'Outcome',
			'staff.complaints.history' => 'History',
			'staff.complaints.manageOnWeb' => 'Reviewing, resolving or dismissing a complaint is done on the HR portal.',
			'staff.complaints.formTitle' => 'File a complaint',
			'staff.complaints.filedToast' => 'Complaint filed',
			'staff.complaints.loadingPeople' => 'Loading staff…',
			'staff.complaints.addPerson' => 'Add someone',
			'staff.complaints.remove' => 'Remove',
			'staff.complaints.category' => 'Category',
			'staff.complaints.complainantRequired' => 'Pick who is making the complaint.',
			'staff.complaints.subjectsRequired' => 'Pick who it is about (not the person making it).',
			'staff.complaints.descriptionRequired' => 'Describe the complaint.',
			'staff.complaints.dateInvalid' => 'Pick a day no later than today.',
			'staff.complaints.optional' => 'Optional',
			'staff.complaints.status.open' => 'Open',
			'staff.complaints.status.under_review' => 'Under review',
			'staff.complaints.status.resolved' => 'Resolved',
			'staff.complaints.status.dismissed' => 'Dismissed',
			'staff.complaints.pickPerson' => 'Pick a member of staff',
			'staffPortal.today.dateLine' => '{date} · {campus}',
			'staffPortal.today.inNow' => 'in college now',
			'staffPortal.today.ofStudents' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'of {total} student', other: 'of {total} students', ), 
			'staffPortal.today.figureLabel' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{inNow} of 1 student is in college now', other: '{inNow} of {n} students are in college now', ), 
			'staffPortal.today.waitingFigure' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'decision waiting on you', other: 'decisions waiting on you', ), 
			'staffPortal.today.nothingFigure' => 'Nothing is waiting on you',
			'staffPortal.today.asOf' => 'Counted at {time}',
			'staffPortal.today.boardTitle' => 'By programme',
			'staffPortal.today.boardHint' => 'Tap a figure to see who.',
			'staffPortal.today.waitingTitle' => 'Waiting on you',
			'staffPortal.today.nothingWaiting' => 'Nothing is waiting on you right now.',
			'staffPortal.today.registerTitle' => 'Registers so far',
			'staffPortal.today.registerPercent' => '{percent}% attended',
			'staffPortal.today.registerNone' => 'No class marked yet',
			'staffPortal.today.registerMarked' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{marked} of 1 class marked', other: '{marked} of {n} classes marked', ), 
			'staffPortal.today.admissionsTitle' => 'Admissions today',
			'staffPortal.today.pipeline' => 'in the pipeline',
			'staffPortal.today.interviews' => 'interviews today',
			'staffPortal.today.offers' => 'offers to approve',
			'staffPortal.today.toEnrol' => 'ready to enrol',
			'staffPortal.today.findStudent' => 'Find a student',
			'staffPortal.today.loadFailed' => 'Couldn\'t load today',
			'staffPortal.today.refreshFailed' => 'Couldn\'t refresh. Showing what was loaded last.',
			'staffPortal.today.openOffice' => 'Open',
			'staffPortal.bucket.inNow' => 'In',
			'staffPortal.bucket.out' => 'Left',
			'staffPortal.bucket.late' => 'Late',
			'staffPortal.bucket.absent' => 'Not in',
			'staffPortal.bucket.leave' => 'On leave',
			'staffPortal.waiting.leave' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 leave request', other: '{n} leave requests', ), 
			'staffPortal.waiting.tutor' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 Peer Learning tutor', other: '{n} Peer Learning tutors', ), 
			'staffPortal.waiting.crpAppeal' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 CRP appeal', other: '{n} CRP appeals', ), 
			'staffPortal.waiting.staffLeave' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 staff leave request', other: '{n} staff leave requests', ), 
			'staffPortal.waiting.admOffer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 offer to approve', other: '{n} offers to approve', ), 
			'staffPortal.waiting.admPlan' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 instalment plan', other: '{n} instalment plans', ), 
			'staffPortal.waiting.admRejection' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 proposed rejection', other: '{n} proposed rejections', ), 
			'staffPortal.waiting.admInterviewer' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 interviewer request', other: '{n} interviewer requests', ), 
			'staffPortal.waiting.other' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 other request', other: '{n} other requests', ), 
			'staffPortal.board.titleIn' => 'In college now',
			'staffPortal.board.titleOut' => 'Left today',
			'staffPortal.board.titleLate' => 'Marked late today',
			'staffPortal.board.titleAbsent' => 'Not in today',
			'staffPortal.board.titleLeave' => 'On leave today',
			'staffPortal.board.everyone' => 'All students',
			'staffPortal.board.empty' => 'No one right now.',
			'staffPortal.board.atIn' => 'In since {time}',
			'staffPortal.board.atOut' => 'Left at {time}',
			'staffPortal.board.count' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '{total} student', other: '{total} students', ), 
			'staffPortal.board.loadFailed' => 'Couldn\'t load the list',
			'staffPortal.approvals.title' => 'Approvals',
			'staffPortal.approvals.all' => 'All',
			'staffPortal.approvals.kindLeave' => 'Leave',
			'staffPortal.approvals.kindTutor' => 'Peer tutors',
			'staffPortal.approvals.kindCrp' => 'CRP appeals',
			'staffPortal.approvals.kindStaffLeave' => 'Staff leave',
			'staffPortal.approvals.empty' => 'Nothing waiting on you',
			'staffPortal.approvals.emptyBody' => 'Requests you decide show up here as they come in.',
			'staffPortal.approvals.noneToDecide' => 'You don\'t decide requests',
			'staffPortal.approvals.noneToDecideBody' => 'Leave, Peer Learning, CRP and admissions decisions belong to other roles.',
			'staffPortal.approvals.loadFailed' => 'Couldn\'t load approvals',
			'staffPortal.approvals.days' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 day', other: '{n} days', ), 
			'staffPortal.approvals.halfDay' => 'half a day',
			'staffPortal.approvals.tutorLine' => 'Wants to tutor {subject}',
			'staffPortal.approvals.asked' => 'Asked {when}',
			'staffPortal.approvals.viaParentEmail' => 'by email from a parent',
			'staffPortal.approvals.viaGuardian' => 'by a guardian',
			'staffPortal.approvals.viaStudent' => 'by the student',
			'staffPortal.approvals.missedAssessment' => 'Missed assessment',
			'staffPortal.approvals.staffAudience' => 'Staff',
			'staffPortal.approvals.studentAudience' => 'Student',
			'staffPortal.approvals.unknownKind' => 'Decide this one on the web portal.',
			'staffPortal.approvals.rowLeave' => 'Leave',
			'staffPortal.approvals.rowTutor' => 'Peer tutor',
			'staffPortal.approvals.rowCrp' => 'CRP appeal',
			'staffPortal.approvals.rowStaffLeave' => 'Staff leave',
			'staffPortal.approvals.kindAdmOffer' => 'Offers',
			'staffPortal.approvals.kindAdmPlan' => 'Instalment plans',
			'staffPortal.approvals.kindAdmRejection' => 'Rejections',
			'staffPortal.approvals.kindAdmInterviewer' => 'Interviewers',
			'staffPortal.approvals.rowAdmOffer' => 'Offer',
			'staffPortal.approvals.rowAdmPlan' => 'Instalment plan',
			'staffPortal.approvals.rowAdmRejection' => 'Proposed rejection',
			'staffPortal.approvals.rowAdmInterviewer' => 'Wants to interview',
			'staffPortal.approvals.onHold' => 'On hold',
			'staffPortal.approvals.scholarshipLine' => '{pct} in scholarships',
			'staffPortal.approvals.noScholarshipLine' => 'No scholarship',
			'staffPortal.approvals.customPlan' => 'Custom plan',
			'staffPortal.decide.titleLeave' => 'Leave request',
			'staffPortal.decide.titleTutor' => 'Peer Learning tutor',
			'staffPortal.decide.titleCrp' => 'CRP appeal',
			'staffPortal.decide.titleStaffLeave' => 'Staff leave request',
			'staffPortal.decide.student' => 'Student',
			'staffPortal.decide.staffMember' => 'Staff member',
			'staffPortal.decide.dates' => 'Dates',
			'staffPortal.decide.reason' => 'Reason given',
			'staffPortal.decide.asked' => 'Asked',
			'staffPortal.decide.subject' => 'Subject',
			'staffPortal.decide.route' => 'How it came',
			'staffPortal.decide.programme' => 'Programme',
			'staffPortal.decide.group' => 'Group',
			'staffPortal.decide.withdrawnOn' => 'Withdrawn on',
			'staffPortal.decide.withdrawalReason' => 'Why they were withdrawn',
			'staffPortal.decide.grounds' => 'Grounds of appeal',
			'staffPortal.decide.filedBy' => 'Filed by',
			'staffPortal.decide.filedByStudent' => 'The student',
			'staffPortal.decide.filedByGuardian' => 'A guardian',
			'staffPortal.decide.leaveType' => 'Leave type',
			'staffPortal.decide.document' => 'A supporting document is attached. Open it on the web portal.',
			'staffPortal.decide.late' => 'Asked on or after the first day',
			'staffPortal.decide.band' => 'Band',
			'staffPortal.decide.average' => 'Running average',
			'staffPortal.decide.attendance' => 'Attendance in the subject',
			'staffPortal.decide.blocks' => 'Rules them out',
			'staffPortal.decide.noFigure' => 'Not yet',
			'staffPortal.decide.ifApprove' => 'If you approve',
			'staffPortal.decide.ifUphold' => 'If you uphold it',
			'staffPortal.decide.ifDecline' => 'If you decline',
			'staffPortal.decide.ifReject' => 'If you don\'t uphold it',
			'staffPortal.decide.effectLeave' => 'Their classes on these days are marked Excused (on leave), so the days don\'t count against their attendance. The student and their guardians are told.',
			'staffPortal.decide.effectLeaveAssessment' => 'An assessment falls on these days, so approving also excuses the missed assessment. Only the Head of Academics decides this.',
			'staffPortal.decide.effectTutor' => '{name} can set up Peer Learning classes in {subject}. The student is told.',
			'staffPortal.decide.effectCrp' => '{name} is back in {group}, and the classes missed before the withdrawal stay missed. The family is told by email. Finance\'s refund to-do is not undone: tell them.',
			'staffPortal.decide.effectStaffLeave' => 'These days are marked Excused for {name} and the working days come off their {type} balance. They are told.',
			'staffPortal.decide.declineLeave' => 'The days stay as they are marked. The student and their guardians are told.',
			'staffPortal.decide.declineTutor' => 'The student is told it wasn\'t approved.',
			'staffPortal.decide.declineCrp' => 'The withdrawal stands. The family is told by email.',
			'staffPortal.decide.declineStaffLeave' => 'Their attendance stays as it is. They are told.',
			'staffPortal.decide.noteLeave' => 'Note for the office (optional)',
			'staffPortal.decide.noteLeaveHint' => 'Never shown to the family',
			'staffPortal.decide.noteOptional' => 'Note (optional)',
			'staffPortal.decide.noteCrp' => 'Your decision',
			'staffPortal.decide.noteCrpHint' => 'The family reads this, whichever way you decide.',
			'staffPortal.decide.noteCrpRequired' => 'Write your decision before sending it.',
			'staffPortal.decide.approve' => 'Approve',
			'staffPortal.decide.decline' => 'Decline',
			'staffPortal.decide.uphold' => 'Uphold',
			'staffPortal.decide.reject' => 'Don\'t uphold',
			'staffPortal.decide.approved' => 'Approved',
			'staffPortal.decide.declined' => 'Declined',
			'staffPortal.decide.upheld' => 'Appeal upheld',
			'staffPortal.decide.rejected' => 'Appeal not upheld',
			'staffPortal.decide.shortTitle' => 'Their balance is short',
			'staffPortal.decide.approveAnyway' => 'Approve anyway',
			'staffPortal.decide.keepPending' => 'Not now',
			'staffPortal.decide.titleAdmOffer' => 'Admissions offer',
			'staffPortal.decide.titleAdmPlan' => 'Instalment plan',
			'staffPortal.decide.titleAdmRejection' => 'Proposed rejection',
			'staffPortal.decide.titleAdmInterviewer' => 'Interviewer request',
			'staffPortal.decide.applicant' => 'Applicant',
			'staffPortal.decide.applyingFor' => 'Applying for',
			'staffPortal.decide.version' => 'Version',
			'staffPortal.decide.sentForApproval' => 'Sent for approval',
			'staffPortal.decide.scholarships' => 'Scholarships',
			'staffPortal.decide.scholarshipTotal' => 'In scholarships',
			'staffPortal.decide.noScholarship' => 'None',
			'staffPortal.decide.dueNow' => 'Due now',
			'staffPortal.decide.monthly' => 'Monthly',
			'staffPortal.decide.fees' => 'Fees after scholarships',
			'staffPortal.decide.feeLine' => '{net} (from {gross})',
			'staffPortal.decide.condition' => 'Condition',
			'staffPortal.decide.replyBy' => 'Reply by',
			'staffPortal.decide.noDeadline' => 'No deadline',
			'staffPortal.decide.heldNote' => 'You put it on hold',
			'staffPortal.decide.askedAgain' => 'Asked again by the Admission Manager',
			'staffPortal.decide.plan' => 'Plan',
			'staffPortal.decide.proposedReason' => 'Why it was proposed',
			'staffPortal.decide.noReason' => 'No reason given',
			'staffPortal.decide.email' => 'Email',
			'staffPortal.decide.requestNote' => 'What they said',
			'staffPortal.decide.interviewerFallback' => 'Asked to interview applicants',
			'staffPortal.decide.editOnWeb' => 'To change the scholarships, conditions or subjects, edit the offer on the web portal.',
			'staffPortal.decide.ifHold' => 'If you hold it',
			'staffPortal.decide.ifConfirm' => 'If you confirm it',
			'staffPortal.decide.ifOverturn' => 'If you overturn it',
			'staffPortal.decide.effectAdmOffer' => 'The offer goes back to the Admission Manager, who sends it to {name}\'s family. Until it\'s sent you can undo the approval on the web portal.',
			'staffPortal.decide.declineAdmOffer' => 'The offer stays with you, not approved and not returned. The Admission Manager sees your reason and can ask you again.',
			'staffPortal.decide.effectAdmPlan' => '{name}\'s amount due now is split as the plan says. The family is told.',
			'staffPortal.decide.declineAdmPlan' => 'The plan is dropped and the amount stays due at once. The family is told.',
			'staffPortal.decide.effectAdmRejection' => '{name}\'s application is rejected and the family is sent the outcome.',
			'staffPortal.decide.declineAdmRejection' => 'The rejection is overturned and the application carries on.',
			'staffPortal.decide.effectAdmInterviewer' => '{name} can interview applicants. They are told.',
			'staffPortal.decide.declineAdmInterviewer' => 'They are told the request was declined.',
			'staffPortal.decide.noteHold' => 'Why you\'re holding it',
			'staffPortal.decide.noteHoldHint' => 'The Admission Manager is told. Needed only to hold the offer.',
			'staffPortal.decide.noteHoldRequired' => 'Say why you\'re holding the offer.',
			'staffPortal.decide.hold' => 'Hold',
			'staffPortal.decide.confirmRejection' => 'Confirm rejection',
			'staffPortal.decide.overturn' => 'Overturn',
			'staffPortal.decide.held' => 'Offer on hold',
			'staffPortal.decide.rejectionConfirmed' => 'Rejection confirmed',
			'staffPortal.decide.overturned' => 'Rejection overturned',
			'staffPortal.find.title' => 'Find',
			'staffPortal.find.searchHint' => 'Name or student ID',
			'staffPortal.find.prompt' => 'Search by a student\'s name or student ID.',
			'staffPortal.find.noResults' => 'No student matches “{query}”.',
			'staffPortal.find.failed' => 'Couldn\'t search',
			'staffPortal.find.notAllowed' => 'Finding students isn\'t part of your role.',
			'staffPortal.student.title' => 'Student',
			'staffPortal.student.idLine' => '{id} · {status}',
			'staffPortal.student.contact' => 'Contact',
			'staffPortal.student.noContact' => 'No phone or email on record.',
			'staffPortal.student.guardians' => 'Guardians',
			'staffPortal.student.noGuardians' => 'No guardian on record.',
			'staffPortal.student.primary' => 'Primary contact',
			'staffPortal.student.attendance' => 'Overall attendance',
			'staffPortal.student.discipline' => 'Discipline',
			'staffPortal.student.disciplineNone' => 'No discipline records.',
			'staffPortal.student.disciplineCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 record', other: '{n} records', ), 
			'staffPortal.student.disciplineOpen' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 still open', other: '{n} still open', ), 
			'staffPortal.student.fees' => 'Fees',
			'staffPortal.student.outstanding' => 'Outstanding',
			'staffPortal.student.billed' => 'Billed',
			'staffPortal.student.paid' => 'Paid',
			'staffPortal.student.alerts' => 'Alerts',
			'staffPortal.student.loadFailed' => 'Couldn\'t load the student',
			'staffPortal.student.classesAttended' => 'classes attended',
			'staffPortal.student.required' => '{requirement}% needed in every subject',
			'staffPortal.me.helpSection' => 'Help & account',
			'staffPortal.me.helpdeskRow' => 'Portal help',
			'staffPortal.me.notificationsRow' => 'Notifications',
			'staffPortal.me.securityRow' => 'Password & security',
			'staffPortal.me.officeSection' => 'Office',
			'staffPortal.me.announcementsRow' => 'Announcements',
			'staffPortal.me.admissionsRow' => 'Admissions office',
			'staffPortal.me.helpdeskQueueRow' => 'Helpdesk queue',
			'announcements.title' => 'Announcements',
			'announcements.write' => 'Write an announcement',
			'announcements.filterAll' => 'All',
			'announcements.filterSent' => 'Sent',
			'announcements.filterDrafts' => 'Drafts',
			'announcements.filterScheduled' => 'Scheduled',
			'announcements.statusDraft' => 'Draft',
			'announcements.statusScheduled' => 'Scheduled',
			'announcements.statusSent' => 'Sent',
			'announcements.statusExpired' => 'Expired',
			'announcements.statusArchived' => 'Archived',
			'announcements.priorityNormal' => 'Normal',
			'announcements.priorityHigh' => 'High',
			'announcements.priorityUrgent' => 'Urgent',
			'announcements.noAudience' => 'No one chosen yet',
			'announcements.to' => 'To {who}',
			'announcements.loadFailed' => 'Couldn\'t load announcements',
			'announcements.empty' => 'No announcements here',
			'announcements.noDrafts' => 'No drafts',
			'announcements.emptyReader' => 'Announcements sent to you show up here.',
			'announcements.emptyWriter' => 'Write one with the pencil above, or start it on the web.',
			'announcements.more' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Show 1 more', other: 'Show {n} more', ), 
			'announcements.readTitle' => 'Announcement',
			'announcements.readFailed' => 'Couldn\'t load this announcement',
			'announcements.by' => 'By {name}',
			'announcements.noMessage' => 'No message, just the title.',
			'announcements.attachments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 attachment', other: '{n} attachments', ), 
			'announcements.attachment' => 'Attachment',
			'announcements.newTitle' => 'New announcement',
			'announcements.editTitle' => 'Finish draft',
			'announcements.titleField' => 'Title',
			'announcements.needTitle' => 'Give it a title.',
			'announcements.titleTooLong' => 'Keep the title under 255 characters.',
			'announcements.bodyField' => 'Message',
			'announcements.bodyHint' => 'What do people need to know? Leave a blank line between paragraphs.',
			'announcements.needBody' => 'Write the message.',
			'announcements.importance' => 'How important is it?',
			'announcements.normalHint' => 'Arrives in the app and as a phone notification.',
			'announcements.highHint' => 'Marked high priority in the app and the notification.',
			'announcements.urgentHint' => 'Goes out as an emergency notice. Keep this for real emergencies.',
			'announcements.whoTitle' => 'Who it reaches',
			'announcements.nobodyYet' => 'No one chosen yet.',
			'announcements.needAudience' => 'Choose who it goes to.',
			'announcements.everyRole' => 'Everyone who is {role}',
			'announcements.counting' => 'Counting who that is…',
			'announcements.reaches' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Reaches 1 person', other: 'Reaches {n} people', ), 
			'announcements.pick' => 'Choose who it goes to',
			'announcements.changeWho' => 'Change who',
			_ => null,
		} ?? switch (path) {
			'announcements.alsoEmail' => 'Also send by email',
			'announcements.alsoEmailHint' => 'On top of the app and the phone notification.',
			'announcements.saveDraft' => 'Save draft',
			'announcements.send' => 'Send',
			'announcements.savedToast' => 'Draft saved. You can finish it here or on the web.',
			'announcements.sentToast' => 'Announcement sent.',
			'announcements.reachesNobody' => 'This reaches no one. Choose who it goes to first.',
			'announcements.waitForCount' => 'Still counting who this reaches. Try again in a moment.',
			'announcements.pickTitle' => 'Who it goes to',
			'announcements.tabPeople' => 'People',
			'announcements.tabRoles' => 'Roles',
			'announcements.searchPeople' => 'Search by name or email',
			'announcements.searchHint' => 'Type at least two letters of a name.',
			'announcements.nobodyFound' => 'No one by that name.',
			'announcements.rolesHint' => 'Everyone who holds the role gets it, within the campuses you can send to.',
			'announcements.pickDone' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Done · 1 chosen', other: 'Done · {n} chosen', ), 
			'announcements.confirmTitle' => 'Send this announcement?',
			'announcements.confirmReach' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'It goes to 1 person now:', other: 'It goes to {n} people now, including:', ), 
			'announcements.andMore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'and 1 more', other: 'and {n} more', ), 
			'announcements.confirmHow' => 'They get it in the app and as a phone notification.',
			'announcements.confirmHowEmail' => 'They get it in the app, as a phone notification and by email.',
			'announcements.confirmUrgent' => 'It goes out as an emergency notice.',
			'announcements.confirmFinal' => 'Once sent it can\'t be taken back or edited.',
			'announcements.confirmSend' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Send to 1 person', other: 'Send to {n} people', ), 
			'announcements.discardTitle' => 'Throw away your changes?',
			'announcements.discardBody' => 'What you\'ve written since you opened it isn\'t saved. Save a draft to keep it.',
			'announcements.discard' => 'Throw away',
			'announcements.keepEditing' => 'Keep writing',
			'announcements.personOnDraft' => 'Someone on the draft',
			'admissionsOffice.title' => 'Admissions office',
			'admissionsOffice.loadFailed' => 'Couldn\'t load the admissions office',
			'admissionsOffice.allApplications' => 'Applications',
			'admissionsOffice.waitingTitle' => 'Waiting for your decision',
			'admissionsOffice.rejectionProposed' => 'Rejection proposed',
			'admissionsOffice.decide' => 'Decide',
			'admissionsOffice.offerVersion' => 'Offer v{n}',
			'admissionsOffice.offerOnWeb' => 'Approve or return it on the web, where the figures are.',
			'admissionsOffice.offerHeld' => 'On hold',
			'admissionsOffice.offerWaiting' => 'To approve',
			'admissionsOffice.todayTitle' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Today · 1 session', other: 'Today · {n} sessions', ), 
			'admissionsOffice.noSessions' => 'No interviews or trials today.',
			'admissionsOffice.interview' => 'Interview',
			'admissionsOffice.trial' => '{sport} trial',
			'admissionsOffice.withWho' => 'With {name}',
			'admissionsOffice.noInterviewer' => 'No interviewer yet',
			'admissionsOffice.webNote' => 'Reviewing documents, booking, offers, payments and enrolment are on the web.',
			'admissionsOffice.bucketUpcoming' => 'Booked',
			'admissionsOffice.bucketUnassigned' => 'No interviewer',
			'admissionsOffice.bucketEval' => 'To write up',
			'admissionsOffice.bucketDone' => 'Done',
			'admissionsOffice.bucketNoShow' => 'No-show',
			'admissionsOffice.bucketCancelled' => 'Cancelled',
			'admissionsOffice.stateUpcoming' => 'Booked',
			'admissionsOffice.stateDelayed' => 'Running late',
			'admissionsOffice.stateHeld' => 'Attended',
			'admissionsOffice.stateNoShow' => 'No-show',
			'admissionsOffice.stateCancelled' => 'Cancelled',
			'admissionsOffice.stateCompleted' => 'Completed',
			'admissionsOffice.outcomeRecommend' => 'Recommended',
			'admissionsOffice.outcomeConditional' => 'Recommended with conditions',
			'admissionsOffice.outcomeWaitlist' => 'Waiting list',
			'admissionsOffice.outcomeNotRecommend' => 'Not recommended',
			'admissionsOffice.docApproved' => 'Approved',
			'admissionsOffice.docPending' => 'To review',
			'admissionsOffice.docRejected' => 'Sent back',
			'admissionsOffice.docLater' => 'Later',
			'admissionsOffice.docMissing' => 'Not uploaded',
			'admissionsOffice.applicationsTitle' => 'Applications',
			'admissionsOffice.searchHint' => 'Name, reference or email',
			'admissionsOffice.everyStatus' => 'Every status',
			'admissionsOffice.listFailed' => 'Couldn\'t load applications',
			'admissionsOffice.noneFound' => 'No applications found',
			'admissionsOffice.noneFoundBody' => 'Try another name or status.',
			'admissionsOffice.count' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 application', other: '{n} applications', ), 
			'admissionsOffice.submitted' => 'Sent {date}',
			'admissionsOffice.statusReceived' => 'Received',
			'admissionsOffice.statusUnderReview' => 'Under review',
			'admissionsOffice.statusInterviewScheduled' => 'Interview scheduled',
			'admissionsOffice.statusInterviewed' => 'Interviewed',
			'admissionsOffice.statusSportsTrial' => 'Sports trial',
			'admissionsOffice.statusOfferInProgress' => 'Ready to offer',
			'admissionsOffice.statusOffered' => 'Offered',
			'admissionsOffice.statusFinancial' => 'Financial verification',
			'admissionsOffice.statusReadyToEnrol' => 'Ready to enrol',
			'admissionsOffice.statusEnrolled' => 'Enrolled',
			'admissionsOffice.statusNotOffered' => 'Not offered',
			'admissionsOffice.statusClosed' => 'Closed',
			'admissionsOffice.statusWithdrawn' => 'Withdrawn',
			'admissionsOffice.applicationFailed' => 'Couldn\'t load this application',
			'admissionsOffice.officer' => 'Officer: {name}',
			'admissionsOffice.noOfficer' => 'No officer yet',
			'admissionsOffice.doneToast' => 'Done.',
			'admissionsOffice.rejectionTitle' => 'Rejection proposed',
			'admissionsOffice.rejectionReason' => 'The Admission Manager\'s reason: {reason}',
			'admissionsOffice.rejectionNoReason' => 'The Admission Manager proposed not offering a place.',
			'admissionsOffice.rejectionNotYours' => 'The Head of Admissions or the Head of Academics decides this.',
			'admissionsOffice.confirmRejection' => 'Confirm the rejection',
			'admissionsOffice.overturnRejection' => 'Overturn it',
			'admissionsOffice.confirmTitle' => 'Not offer {name} a place?',
			'admissionsOffice.confirmBody' => 'The application becomes Not offered and any interview or trial booking is freed. The family is not told yet: the Admission Manager is asked to send them the Not offered message. This can\'t be undone on the phone.',
			'admissionsOffice.overturnTitle' => 'Overturn the rejection for {name}?',
			'admissionsOffice.overturnBody' => 'The application carries on where it was. Your note goes on its history for the Admission Manager. The family is not told.',
			'admissionsOffice.noteLabel' => 'Note',
			'admissionsOffice.noteHint' => 'Optional. Seen by the admissions office, not the family.',
			'admissionsOffice.interviewTitle' => 'Interview',
			'admissionsOffice.when' => 'When',
			'admissionsOffice.notBooked' => 'Not booked',
			'admissionsOffice.interviewer' => 'Interviewer',
			'admissionsOffice.recommendation' => 'Recommendation',
			'admissionsOffice.markHeld' => 'Mark as attended',
			'admissionsOffice.markNoShow' => 'Mark as no-show',
			'admissionsOffice.markUndo' => 'Put back to booked',
			'admissionsOffice.heldTitle' => '{name} came to the interview?',
			'admissionsOffice.heldBody' => 'It shows as attended and the interviewer writes it up as usual. No message goes to the family, though the step shows on their application.',
			'admissionsOffice.noShowTitle' => '{name} didn\'t come?',
			'admissionsOffice.noShowBody' => 'It shows as a no-show and the office is reminded to call the family. No message goes to the family, though the step shows on their application. You can put it back.',
			'admissionsOffice.undoTitle' => 'Put {name}\'s interview back to booked?',
			'admissionsOffice.undoBody' => 'It shows as booked again. The earlier mark stays in the application\'s history.',
			'admissionsOffice.documentsTitle' => 'Documents',
			'admissionsOffice.noDocuments' => 'No documents uploaded yet.',
			'admissionsOffice.docsApproved' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 approved', other: '{n} approved', ), 
			'admissionsOffice.docsPending' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 to review', other: '{n} to review', ), 
			'admissionsOffice.docsMissing' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 missing or sent back', other: '{n} missing or sent back', ), 
			'admissionsOffice.docsCleared' => 'Cleared for interview',
			'admissionsOffice.familyTitle' => 'Applicant and family',
			'admissionsOffice.email' => 'Email',
			'admissionsOffice.mobile' => 'Mobile',
			'admissionsOffice.school' => 'School',
			'admissionsOffice.guardian' => 'Guardian ({relation})',
			'admissionsOffice.parent' => 'parent',
			'admissionsOffice.offersTitle' => 'Offers and payments',
			'admissionsOffice.deadline' => 'reply by {date}',
			'admissionsOffice.instalment' => 'Payment {n}',
			'admissionsOffice.paid' => '{amount} paid',
			'admissionsOffice.due' => '{amount} due {date}',
			_ => null,
		};
	}
}
