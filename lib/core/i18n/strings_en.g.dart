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
		  );

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);
	late final Translations$appearance$en appearance = Translations$appearance$en.internal(_root);
	late final Translations$auth$en auth = Translations$auth$en.internal(_root);
	late final Translations$shell$en shell = Translations$shell$en.internal(_root);
	late final Translations$profile$en profile = Translations$profile$en.internal(_root);
	late final Translations$applications$en applications = Translations$applications$en.internal(_root);
	late final Translations$notifications$en notifications = Translations$notifications$en.internal(_root);
	late final Translations$form$en form = Translations$form$en.internal(_root);
	late final Translations$documents$en documents = Translations$documents$en.internal(_root);
	late final Translations$tracker$en tracker = Translations$tracker$en.internal(_root);
	late final Translations$lock$en lock = Translations$lock$en.internal(_root);
	late final Translations$student$en student = Translations$student$en.internal(_root);
	late final Translations$gallery$en gallery = Translations$gallery$en.internal(_root);
	late final Translations$security$en security = Translations$security$en.internal(_root);
	late final Translations$helpdesk$en helpdesk = Translations$helpdesk$en.internal(_root);
	late final Translations$parent$en parent = Translations$parent$en.internal(_root);
	late final Translations$teacher$en teacher = Translations$teacher$en.internal(_root);
	late final Translations$counselling$en counselling = Translations$counselling$en.internal(_root);
	late final Translations$staff$en staff = Translations$staff$en.internal(_root);
	late final Translations$staffPortal$en staffPortal = Translations$staffPortal$en.internal(_root);
	late final Translations$announcements$en announcements = Translations$announcements$en.internal(_root);
	late final Translations$admissionsOffice$en admissionsOffice = Translations$admissionsOffice$en.internal(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Heuser'
	String get name => 'Heuser';

	/// en: 'Where learning knows no limits'
	String get tagline => 'Where learning knows no limits';
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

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
	Translations$errors$en.internal(this._root);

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
	Translations$appearance$en.internal(this._root);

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
	Translations$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your next step toward excellence'
	String get welcomeTitle => 'Your next step toward excellence';

	/// en: 'Apply to {name}, track your application and stay in touch with admissions.'
	String welcomeBody({required Object name}) => 'Apply to ${name}, track your application and stay in touch with admissions.';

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
	String noAccount({required Object name}) => 'New to ${name}?';

	/// en: 'Already have an account?'
	String get haveAccount => 'Already have an account?';

	/// en: 'By continuing you agree to the admissions terms of {name}.'
	String termsNote({required Object name}) => 'By continuing you agree to the admissions terms of ${name}.';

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
	String verifyBody({required Object email}) => 'We sent a 6-character code to ${email}. Enter it below.';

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
	String loginCodeConfirmBody({required Object email}) => 'Type the code we emailed to ${email}.';

	/// en: 'Reset your password'
	String get forgotTitle => 'Reset your password';

	/// en: 'Enter your email and we'll send you a link to set a new password.'
	String get forgotBody => 'Enter your email and we\'ll send you a link to set a new password.';

	/// en: 'Send reset link'
	String get forgotSend => 'Send reset link';

	/// en: 'Check your inbox'
	String get forgotSentTitle => 'Check your inbox';

	/// en: 'If an account exists for {email}, a reset link is on its way.'
	String forgotSentBody({required Object email}) => 'If an account exists for ${email}, a reset link is on its way.';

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
	String choiceTitle({required Object name}) => 'Welcome, ${name}';

	/// en: 'We don't have an account for {email} yet. Would you like to apply for admission to {college}?'
	String choiceBody({required Object email, required Object college}) => 'We don\'t have an account for ${email} yet. Would you like to apply for admission to ${college}?';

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
	Translations$shell$en.internal(this._root);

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

	late final Translations$shell$portal$en portal = Translations$shell$portal$en.internal(_root);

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
	Translations$profile$en.internal(this._root);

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
	String version({required Object version}) => 'Version ${version}';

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
	Translations$applications$en.internal(this._root);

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
	String copyFamilyFrom({required Object name}) => 'Copy from ${name}';

	/// en: 'Start fresh'
	String get copyFamilyNone => 'Start fresh';

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Continue'
	String get continueDraft => 'Continue';

	/// en: 'Track'
	String get track => 'Track';

	/// en: 'Step {step} of 3'
	String stepOf({required Object step}) => 'Step ${step} of 3';

	/// en: 'Updated {when}'
	String updated({required Object when}) => 'Updated ${when}';

	/// en: 'just now'
	String get justNow => 'just now';

	/// en: '{n} min ago'
	String minutesAgo({required Object n}) => '${n} min ago';

	/// en: '{n} h ago'
	String hoursAgo({required Object n}) => '${n} h ago';

	/// en: '{n} d ago'
	String daysAgo({required Object n}) => '${n} d ago';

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
	Translations$notifications$en.internal(this._root);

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

	late final Translations$notifications$prefs$en prefs = Translations$notifications$prefs$en.internal(_root);
}

// Path: form
class Translations$form$en {
	Translations$form$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$form$steps$en steps = Translations$form$steps$en.internal(_root);
	late final Translations$form$meta$en meta = Translations$form$meta$en.internal(_root);
	late final Translations$form$lede$en lede = Translations$form$lede$en.internal(_root);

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

	late final Translations$form$about$en about = Translations$form$about$en.internal(_root);
	late final Translations$form$address$en address = Translations$form$address$en.internal(_root);
	late final Translations$form$parents$en parents = Translations$form$parents$en.internal(_root);
	late final Translations$form$emergency$en emergency = Translations$form$emergency$en.internal(_root);
	late final Translations$form$siblings$en siblings = Translations$form$siblings$en.internal(_root);
	late final Translations$form$school$en school = Translations$form$school$en.internal(_root);
	late final Translations$form$grades$en grades = Translations$form$grades$en.internal(_root);
	late final Translations$form$subjects$en subjects = Translations$form$subjects$en.internal(_root);
	late final Translations$form$referee$en referee = Translations$form$referee$en.internal(_root);
	late final Translations$form$beyond$en beyond = Translations$form$beyond$en.internal(_root);
	late final Translations$form$statement$en statement = Translations$form$statement$en.internal(_root);
	late final Translations$form$documentsBlock$en documentsBlock = Translations$form$documentsBlock$en.internal(_root);
	late final Translations$form$review$en review = Translations$form$review$en.internal(_root);
	late final Translations$form$declaration$en declaration = Translations$form$declaration$en.internal(_root);
	late final Translations$form$errors$en errors = Translations$form$errors$en.internal(_root);
}

// Path: documents
class Translations$documents$en {
	Translations$documents$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$documents$groups$en groups = Translations$documents$groups$en.internal(_root);
	late final Translations$documents$pills$en pills = Translations$documents$pills$en.internal(_root);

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
	String earlierMany({required Object n}) => '${n} earlier copies kept on your record';

	/// en: 'was verified'
	String get wasVerified => 'was verified';

	/// en: 'replacement requested'
	String get replacementRequested => 'replacement requested';

	/// en: 'replaced before checking'
	String get replacedBefore => 'replaced before checking';

	/// en: 'File'
	String get file => 'File';

	late final Translations$documents$resultTitle$en resultTitle = Translations$documents$resultTitle$en.internal(_root);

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
	String added({required Object name}) => '${name} added.';

	/// en: '{name} removed.'
	String removed({required Object name}) => '${name} removed.';

	/// en: 'Could not upload the file.'
	String get uploadFailed => 'Could not upload the file.';

	/// en: 'Could not remove the file.'
	String get removeFailed => 'Could not remove the file.';

	/// en: '{name} certificate'
	String certificateFor({required Object name}) => '${name} certificate';

	/// en: 'Result'
	String get result => 'Result';

	/// en: 'View'
	String get open => 'View';
}

// Path: tracker
class Translations$tracker$en {
	Translations$tracker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hi {name}, here's where you are.'
	String hi({required Object name}) => 'Hi ${name}, here\'s where you are.';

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

	late final Translations$tracker$tabs$en tabs = Translations$tracker$tabs$en.internal(_root);

	/// en: 'Nothing left to do on this application.'
	String get nothingLeft => 'Nothing left to do on this application.';

	/// en: 'Every file is checked by the admissions office. If they need a clearer copy, an upload button appears here. You can send a newer result slip at any time before your offer; earlier copies stay on your record.'
	String get docsHint => 'Every file is checked by the admissions office. If they need a clearer copy, an upload button appears here. You can send a newer result slip at any time before your offer; earlier copies stay on your record.';

	/// en: 'A read-only copy of what you sent, exactly as the admissions office sees it. Contact the office if something needs correcting.'
	String get formHint => 'A read-only copy of what you sent, exactly as the admissions office sees it. Contact the office if something needs correcting.';

	/// en: 'Nothing yet.'
	String get historyEmpty => 'Nothing yet.';

	late final Translations$tracker$status$en status = Translations$tracker$status$en.internal(_root);
	late final Translations$tracker$docsTask$en docsTask = Translations$tracker$docsTask$en.internal(_root);
	late final Translations$tracker$interview$en interview = Translations$tracker$interview$en.internal(_root);
	late final Translations$tracker$slots$en slots = Translations$tracker$slots$en.internal(_root);
	late final Translations$tracker$trials$en trials = Translations$tracker$trials$en.internal(_root);
	late final Translations$tracker$aid$en aid = Translations$tracker$aid$en.internal(_root);
	late final Translations$tracker$enrolled$en enrolled = Translations$tracker$enrolled$en.internal(_root);
	late final Translations$tracker$results$en results = Translations$tracker$results$en.internal(_root);
	late final Translations$tracker$offer$en offer = Translations$tracker$offer$en.internal(_root);
	late final Translations$tracker$payment$en payment = Translations$tracker$payment$en.internal(_root);

	/// en: 'Stage {n} of {total}: {stage}'
	String stageSummary({required Object n, required Object total, required Object stage}) => 'Stage ${n} of ${total}: ${stage}';

	/// en: 'All {total} stages complete'
	String stagesDone({required Object total}) => 'All ${total} stages complete';

	/// en: 'This application has ended'
	String get stagesEnded => 'This application has ended';

	late final Translations$tracker$taskState$en taskState = Translations$tracker$taskState$en.internal(_root);

	/// en: '{day} at {time}'
	String slotAt({required Object day, required Object time}) => '${day} at ${time}';
}

// Path: lock
class Translations$lock$en {
	Translations$lock$en.internal(this._root);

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
	Translations$student$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overall attendance'
	String get overall => 'Overall attendance';

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String ofClasses({required num n, required Object attended}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${attended} of 1 class',
		other: '${attended} of ${n} classes',
	);

	/// en: 'Overall attendance {percent} percent'
	String percentSemantics({required Object percent}) => 'Overall attendance ${percent} percent';

	/// en: 'Your percentage counts after {n} more classes'
	String notCounting({required Object n}) => 'Your percentage counts after ${n} more classes';

	/// en: 'Attendance figures will show here once term starts.'
	String get noStanding => 'Attendance figures will show here once term starts.';

	/// en: 'until {time}'
	String until({required Object time}) => 'until ${time}';

	/// en: 'No classes today'
	String get noClasses => 'No classes today';

	/// en: 'Next: {day} · {time} · {subject}'
	String nextClass({required Object day, required Object time, required Object subject}) => 'Next: ${day} · ${time} · ${subject}';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'No more classes today'
	String get dayDone => 'No more classes today';

	/// en: '{subject} · {room}'
	String classPlace({required Object subject, required Object room}) => '${subject} · ${room}';

	/// en: 'Changed'
	String get changed => 'Changed';

	/// en: 'Extra'
	String get extra => 'Extra';

	/// en: 'Online'
	String get online => 'Online';

	/// en: 'In at {time}'
	String gateIn({required Object time}) => 'In at ${time}';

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
	String heldPresent({required Object held, required Object present}) => '${held} held · ${present} present';

	/// en: 'Below {requirement}%'
	String belowLine({required Object requirement}) => 'Below ${requirement}%';

	/// en: 'Flag · {level}%'
	String flagOpen({required Object level}) => 'Flag · ${level}%';

	/// en: 'Flags'
	String get flagsTitle => 'Flags';

	/// en: '{level}%: {action}'
	String flagNote({required Object level, required Object action}) => '${level}%: ${action}';

	/// en: 'What the lines mean'
	String get linesTitle => 'What the lines mean';

	/// en: '{level}% (requirement): {action}'
	String lineNoteRequirement({required Object level, required Object action}) => '${level}% (requirement): ${action}';

	/// en: '(one) {Counts after 1 more class} (other) {Counts after {n} more classes}'
	String countsAfter({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Counts after 1 more class',
		other: 'Counts after ${n} more classes',
	);

	/// en: '{subject} is below {requirement}%. Attend every class to recover.'
	String belowHint({required Object subject, required Object requirement}) => '${subject} is below ${requirement}%. Attend every class to recover.';

	/// en: 'Don't miss the next {subject} class: one more absence takes it below {threshold}%.'
	String canMissNone({required Object subject, required Object threshold}) => 'Don\'t miss the next ${subject} class: one more absence takes it below ${threshold}%.';

	/// en: '(one) {You can miss 1 more {subject} class and stay at {threshold}% or above.} (other) {You can miss {n} more {subject} classes and stay at {threshold}% or above.}'
	String canMiss({required num n, required Object subject, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 more ${subject} class and stay at ${threshold}% or above.',
		other: 'You can miss ${n} more ${subject} classes and stay at ${threshold}% or above.',
	);

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	/// en: 'Couldn't load today'
	String get loadFailedTitle => 'Couldn\'t load today';

	late final Translations$student$restriction$en restriction = Translations$student$restriction$en.internal(_root);

	/// en: '–'
	String get noFigure => '–';

	late final Translations$student$timetable$en timetable = Translations$student$timetable$en.internal(_root);
	late final Translations$student$results$en results = Translations$student$results$en.internal(_root);
	late final Translations$student$fees$en fees = Translations$student$fees$en.internal(_root);
	late final Translations$student$idCard$en idCard = Translations$student$idCard$en.internal(_root);
	late final Translations$student$leave$en leave = Translations$student$leave$en.internal(_root);
	late final Translations$student$counselling$en counselling = Translations$student$counselling$en.internal(_root);

	/// en: 'Beyond class'
	String get beyondClass => 'Beyond class';

	late final Translations$student$crp$en crp = Translations$student$crp$en.internal(_root);
	late final Translations$student$peer$en peer = Translations$student$peer$en.internal(_root);

	/// en: 'Help & account'
	String get helpAccount => 'Help & account';

	/// en: 'Open attendance'
	String get openAttendance => 'Open attendance';

	late final Translations$student$attendance$en attendance = Translations$student$attendance$en.internal(_root);

	/// en: 'Studies'
	String get studies => 'Studies';

	late final Translations$student$homework$en homework = Translations$student$homework$en.internal(_root);
	late final Translations$student$question$en question = Translations$student$question$en.internal(_root);
	late final Translations$student$guided$en guided = Translations$student$guided$en.internal(_root);
	late final Translations$student$records$en records = Translations$student$records$en.internal(_root);
	late final Translations$student$overview$en overview = Translations$student$overview$en.internal(_root);
	late final Translations$student$appeals$en appeals = Translations$student$appeals$en.internal(_root);
	late final Translations$student$changes$en changes = Translations$student$changes$en.internal(_root);

	/// en: 'Around college'
	String get aroundCollege => 'Around college';

	late final Translations$student$profileEdit$en profileEdit = Translations$student$profileEdit$en.internal(_root);
	late final Translations$student$appealReminder$en appealReminder = Translations$student$appealReminder$en.internal(_root);
	late final Translations$student$discipline$en discipline = Translations$student$discipline$en.internal(_root);
	late final Translations$student$library$en library = Translations$student$library$en.internal(_root);
}

// Path: gallery
class Translations$gallery$en {
	Translations$gallery$en.internal(this._root);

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
		other: '${n} photos',
	);

	/// en: 'Couldn't load this album'
	String get albumFailedTitle => 'Couldn\'t load this album';

	/// en: 'No photos yet'
	String get noPhotosTitle => 'No photos yet';

	/// en: 'Photos appear here once they are ready.'
	String get noPhotosMessage => 'Photos appear here once they are ready.';

	/// en: 'Photo {n}'
	String photoN({required Object n}) => 'Photo ${n}';

	/// en: '{p} of {n}'
	String counter({required Object p, required Object n}) => '${p} of ${n}';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'The photo was downloaded but nothing on this phone could open it.'
	String get couldNotOpen => 'The photo was downloaded but nothing on this phone could open it.';

	/// en: 'Video: play it on the web portal'
	String get videoOnWeb => 'Video: play it on the web portal';
}

// Path: security
class Translations$security$en {
	Translations$security$en.internal(this._root);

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
	String onSince({required Object date}) => 'On since ${date}';

	/// en: 'Recovery codes'
	String get recoveryCodes => 'Recovery codes';

	/// en: '(one) {1 left} (other) {{n} left}'
	String codesLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 left',
		other: '${n} left',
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
	String clientOn({required Object client, required Object platform}) => '${client} on ${platform}';

	/// en: 'Unknown device'
	String get unknownDevice => 'Unknown device';

	/// en: 'Active {when}'
	String lastActive({required Object when}) => 'Active ${when}';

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
		other: '${n} other devices will need your password to sign in again.',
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
	String codesLeftOf({required Object n, required Object total}) => '${n} of ${total} unused';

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
	Translations$helpdesk$en.internal(this._root);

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
	String reference({required Object id}) => 'Ticket ${id}';

	/// en: 'Sent. Your ticket is {id}; replies come by email and notification.'
	String sent({required Object id}) => 'Sent. Your ticket is ${id}; replies come by email and notification.';

	/// en: 'Couldn't load your tickets'
	String get loadFailed => 'Couldn\'t load your tickets';

	/// en: 'Couldn't load this ticket'
	String get threadFailed => 'Couldn\'t load this ticket';

	/// en: 'Helpdesk is unavailable right now'
	String get unavailable => 'Helpdesk is unavailable right now';

	/// en: 'Please try again later, or speak to the college office.'
	String get unavailableBody => 'Please try again later, or speak to the college office.';

	/// en: 'Opened {date}'
	String opened({required Object date}) => 'Opened ${date}';

	/// en: 'Resolved {date}'
	String resolved({required Object date}) => 'Resolved ${date}';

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
	String admissionNo({required Object id}) => 'Sent with your admission number ${id}';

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
		other: '${n} tickets',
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
	Translations$parent$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$parent$ward$en ward = Translations$parent$ward$en.internal(_root);

	/// en: 'academics@heusercollege.com'
	String get academicsEmail => 'academics@heusercollege.com';

	late final Translations$parent$today$en today = Translations$parent$today$en.internal(_root);
	late final Translations$parent$attendance$en attendance = Translations$parent$attendance$en.internal(_root);
	late final Translations$parent$leave$en leave = Translations$parent$leave$en.internal(_root);

	/// en: 'Couldn't refresh. Showing what we had.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what we had.';

	late final Translations$parent$records$en records = Translations$parent$records$en.internal(_root);
	late final Translations$parent$college$en college = Translations$parent$college$en.internal(_root);
	late final Translations$parent$me$en me = Translations$parent$me$en.internal(_root);
}

// Path: teacher
class Translations$teacher$en {
	Translations$teacher$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	late final Translations$teacher$today$en today = Translations$teacher$today$en.internal(_root);
	late final Translations$teacher$register$en register = Translations$teacher$register$en.internal(_root);
	late final Translations$teacher$classes$en classes = Translations$teacher$classes$en.internal(_root);
	late final Translations$teacher$homework$en homework = Translations$teacher$homework$en.internal(_root);
	late final Translations$teacher$queries$en queries = Translations$teacher$queries$en.internal(_root);
	late final Translations$teacher$students$en students = Translations$teacher$students$en.internal(_root);
	late final Translations$teacher$me$en me = Translations$teacher$me$en.internal(_root);
	late final Translations$teacher$sync$en sync = Translations$teacher$sync$en.internal(_root);
	late final Translations$teacher$marks$en marks = Translations$teacher$marks$en.internal(_root);
	late final Translations$teacher$quiz$en quiz = Translations$teacher$quiz$en.internal(_root);
	late final Translations$teacher$discipline$en discipline = Translations$teacher$discipline$en.internal(_root);
	late final Translations$teacher$changes$en changes = Translations$teacher$changes$en.internal(_root);
	late final Translations$teacher$meetings$en meetings = Translations$teacher$meetings$en.internal(_root);
	late final Translations$teacher$peer$en peer = Translations$teacher$peer$en.internal(_root);
	late final Translations$teacher$exemptions$en exemptions = Translations$teacher$exemptions$en.internal(_root);
}

// Path: counselling
class Translations$counselling$en {
	Translations$counselling$en.internal(this._root);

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
	String chip({required Object label, required Object n}) => '${label} · ${n}';

	Map<String, String> get filter => {
		'all': 'All',
		'attention': 'Need you',
		'flagged': 'Flagged',
		'frozen': 'Frozen',
	};

	/// en: '(one) {1 student} (other) {{n} students}'
	String shown({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '${n} students',
	);

	/// en: '(one) {1 attendance flag} (other) {{n} attendance flags}'
	String thresholds({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 attendance flag',
		other: '${n} attendance flags',
	);

	/// en: '{wants} recommended'
	String recommendedMark({required Object wants}) => '${wants} recommended';

	/// en: 'Frozen'
	String get frozenPill => 'Frozen';

	/// en: 'Flagged'
	String get flaggedPill => 'Flagged';

	/// en: 'Attendance {percent}%'
	String attendance({required Object percent}) => 'Attendance ${percent}%';

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String attendanceCount({required num n, required Object attended}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${attended} of 1 class',
		other: '${attended} of ${n} classes',
	);

	/// en: 'Attendance flags'
	String get thresholdLabel => 'Attendance flags';

	/// en: 'Overall'
	String get overall => 'Overall';

	/// en: '{course}: {percent}% (below {level}%)'
	String thresholdLine({required Object course, required Object percent, required Object level}) => '${course}: ${percent}% (below ${level}%)';

	/// en: 'Counselling flag'
	String get flagTitle => 'Counselling flag';

	/// en: 'Portal frozen'
	String get freezeTitle => 'Portal frozen';

	/// en: 'Since {date}'
	String since({required Object date}) => 'Since ${date}';

	/// en: 'Review on {date}'
	String reviewOn({required Object date}) => 'Review on ${date}';

	/// en: 'Clear the flag'
	String get clearFlag => 'Clear the flag';

	/// en: 'Lift the freeze'
	String get lift => 'Lift the freeze';

	/// en: '{wants} recommended'
	String recommendationOpen({required Object wants}) => '${wants} recommended';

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
	String liftTitle({required Object name}) => 'Lift ${name}\'s freeze?';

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
	String kindSession({required Object kind}) => '${kind} session';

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
	String missedMessage({required Object name}) => '${name} did not come. You can propose another time.';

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
	String editableUntil({required Object date}) => 'You can change the notes until ${date}.';

	/// en: '(one) {1 minute} (other) {{n} minutes}'
	String minutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 minute',
		other: '${n} minutes',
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
	String dueBy({required Object date}) => 'Due ${date}';

	/// en: 'If not: {consequence}'
	String ifNot({required Object consequence}) => 'If not: ${consequence}';

	/// en: 'Rejected: {reason}'
	String rejectedBecause({required Object reason}) => 'Rejected: ${reason}';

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
	String unshareTitle({required Object target}) => 'Stop sharing with ${target}?';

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
		other: 'This is during ${n} classes',
	);

	/// en: '{subject}, {from}–{to}'
	String clashLine({required Object subject, required Object from, required Object to}) => '${subject}, ${from}–${to}';

	/// en: 'an assessment'
	String get assessment => 'an assessment';

	/// en: 'Tick this to go ahead, or pick another time.'
	String get clashConfirm => 'Tick this to go ahead, or pick another time.';

	/// en: 'That is a Sunday.'
	String get sunday => 'That is a Sunday.';

	/// en: 'Go ahead: the class is excused (with a counsellor)'
	String get clashGoAhead => 'Go ahead: the class is excused (with a counsellor)';

	/// en: 'Flagged: {note}'
	String flaggedNow({required Object note}) => 'Flagged: ${note}';

	/// en: 'Freeze the portal'
	String get freezeFormTitle => 'Freeze the portal';

	/// en: 'What {name} will see'
	String freezeWhatTitle({required Object name}) => 'What ${name} will see';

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
	String freezeConfirmTitle({required Object name}) => 'Freeze ${name}\'s portal?';

	/// en: 'Their student portal closes now and shows only "Please see your counsellor" until you lift it.'
	String get freezeConfirmMessage => 'Their student portal closes now and shows only "Please see your counsellor" until you lift it.';

	/// en: 'Recommend to the Head of Academics'
	String get recommendTitle => 'Recommend to the Head of Academics';

	/// en: 'Send the recommendation'
	String get recommendSubmit => 'Send the recommendation';

	/// en: 'You recommend; the Head of Academics decides for {name} and you are told.'
	String recommendLead({required Object name}) => 'You recommend; the Head of Academics decides for ${name} and you are told.';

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
	String liftedOn({required Object date}) => 'Lifted ${date}';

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
	String byOn({required Object name, required Object date}) => '${name}, ${date}';

	/// en: 'Declined: {reason}'
	String declinedBecause({required Object reason}) => 'Declined: ${reason}';

	/// en: 'Decline'
	String get decline => 'Decline';

	/// en: 'Decline the recommendation for {name}'
	String declineTitle({required Object name}) => 'Decline the recommendation for ${name}';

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
	String stdIdLine({required Object id}) => 'Student ID ${id}';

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
	Translations$staff$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$staff$me$en me = Translations$staff$me$en.internal(_root);
	late final Translations$staff$leave$en leave = Translations$staff$leave$en.internal(_root);
	late final Translations$staff$payslips$en payslips = Translations$staff$payslips$en.internal(_root);
	late final Translations$staff$attendance$en attendance = Translations$staff$attendance$en.internal(_root);
	late final Translations$staff$card$en card = Translations$staff$card$en.internal(_root);
	late final Translations$staff$hr$en hr = Translations$staff$hr$en.internal(_root);
	late final Translations$staff$complaints$en complaints = Translations$staff$complaints$en.internal(_root);
}

// Path: staffPortal
class Translations$staffPortal$en {
	Translations$staffPortal$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$staffPortal$today$en today = Translations$staffPortal$today$en.internal(_root);
	late final Translations$staffPortal$bucket$en bucket = Translations$staffPortal$bucket$en.internal(_root);
	late final Translations$staffPortal$waiting$en waiting = Translations$staffPortal$waiting$en.internal(_root);
	late final Translations$staffPortal$board$en board = Translations$staffPortal$board$en.internal(_root);
	late final Translations$staffPortal$approvals$en approvals = Translations$staffPortal$approvals$en.internal(_root);
	late final Translations$staffPortal$decide$en decide = Translations$staffPortal$decide$en.internal(_root);
	late final Translations$staffPortal$find$en find = Translations$staffPortal$find$en.internal(_root);
	late final Translations$staffPortal$student$en student = Translations$staffPortal$student$en.internal(_root);
	late final Translations$staffPortal$me$en me = Translations$staffPortal$me$en.internal(_root);
}

// Path: announcements
class Translations$announcements$en {
	Translations$announcements$en.internal(this._root);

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
	String to({required Object who}) => 'To ${who}';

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
		other: 'Show ${n} more',
	);

	/// en: 'Announcement'
	String get readTitle => 'Announcement';

	/// en: 'Couldn't load this announcement'
	String get readFailed => 'Couldn\'t load this announcement';

	/// en: 'By {name}'
	String by({required Object name}) => 'By ${name}';

	/// en: 'No message, just the title.'
	String get noMessage => 'No message, just the title.';

	/// en: '(one) {1 attachment} (other) {{n} attachments}'
	String attachments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 attachment',
		other: '${n} attachments',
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
	String everyRole({required Object role}) => 'Everyone who is ${role}';

	/// en: 'Counting who that is…'
	String get counting => 'Counting who that is…';

	/// en: '(one) {Reaches 1 person} (other) {Reaches {n} people}'
	String reaches({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Reaches 1 person',
		other: 'Reaches ${n} people',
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
		other: 'Done · ${n} chosen',
	);

	/// en: 'Send this announcement?'
	String get confirmTitle => 'Send this announcement?';

	/// en: '(one) {It goes to 1 person now:} (other) {It goes to {n} people now, including:}'
	String confirmReach({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'It goes to 1 person now:',
		other: 'It goes to ${n} people now, including:',
	);

	/// en: '(one) {and 1 more} (other) {and {n} more}'
	String andMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'and 1 more',
		other: 'and ${n} more',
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
		other: 'Send to ${n} people',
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
	Translations$admissionsOffice$en.internal(this._root);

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
	String offerVersion({required Object n}) => 'Offer v${n}';

	/// en: 'Approve or return it on the web, where the figures are.'
	String get offerOnWeb => 'Approve or return it on the web, where the figures are.';

	/// en: 'On hold'
	String get offerHeld => 'On hold';

	/// en: 'To approve'
	String get offerWaiting => 'To approve';

	/// en: '(one) {Today · 1 session} (other) {Today · {n} sessions}'
	String todayTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Today · 1 session',
		other: 'Today · ${n} sessions',
	);

	/// en: 'No interviews or trials today.'
	String get noSessions => 'No interviews or trials today.';

	/// en: 'Interview'
	String get interview => 'Interview';

	/// en: '{sport} trial'
	String trial({required Object sport}) => '${sport} trial';

	/// en: 'With {name}'
	String withWho({required Object name}) => 'With ${name}';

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
		other: '${n} applications',
	);

	/// en: 'Sent {date}'
	String submitted({required Object date}) => 'Sent ${date}';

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
	String officer({required Object name}) => 'Officer: ${name}';

	/// en: 'No officer yet'
	String get noOfficer => 'No officer yet';

	/// en: 'Done.'
	String get doneToast => 'Done.';

	/// en: 'Rejection proposed'
	String get rejectionTitle => 'Rejection proposed';

	/// en: 'The Admission Manager's reason: {reason}'
	String rejectionReason({required Object reason}) => 'The Admission Manager\'s reason: ${reason}';

	/// en: 'The Admission Manager proposed not offering a place.'
	String get rejectionNoReason => 'The Admission Manager proposed not offering a place.';

	/// en: 'The Head of Admissions or the Head of Academics decides this.'
	String get rejectionNotYours => 'The Head of Admissions or the Head of Academics decides this.';

	/// en: 'Confirm the rejection'
	String get confirmRejection => 'Confirm the rejection';

	/// en: 'Overturn it'
	String get overturnRejection => 'Overturn it';

	/// en: 'Not offer {name} a place?'
	String confirmTitle({required Object name}) => 'Not offer ${name} a place?';

	/// en: 'The application becomes Not offered and any interview or trial booking is freed. The family is not told yet: the Admission Manager is asked to send them the Not offered message. This can't be undone on the phone.'
	String get confirmBody => 'The application becomes Not offered and any interview or trial booking is freed. The family is not told yet: the Admission Manager is asked to send them the Not offered message. This can\'t be undone on the phone.';

	/// en: 'Overturn the rejection for {name}?'
	String overturnTitle({required Object name}) => 'Overturn the rejection for ${name}?';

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
	String heldTitle({required Object name}) => '${name} came to the interview?';

	/// en: 'It shows as attended and the interviewer writes it up as usual. No message goes to the family, though the step shows on their application.'
	String get heldBody => 'It shows as attended and the interviewer writes it up as usual. No message goes to the family, though the step shows on their application.';

	/// en: '{name} didn't come?'
	String noShowTitle({required Object name}) => '${name} didn\'t come?';

	/// en: 'It shows as a no-show and the office is reminded to call the family. No message goes to the family, though the step shows on their application. You can put it back.'
	String get noShowBody => 'It shows as a no-show and the office is reminded to call the family. No message goes to the family, though the step shows on their application. You can put it back.';

	/// en: 'Put {name}'s interview back to booked?'
	String undoTitle({required Object name}) => 'Put ${name}\'s interview back to booked?';

	/// en: 'It shows as booked again. The earlier mark stays in the application's history.'
	String get undoBody => 'It shows as booked again. The earlier mark stays in the application\'s history.';

	/// en: 'Documents'
	String get documentsTitle => 'Documents';

	/// en: 'No documents uploaded yet.'
	String get noDocuments => 'No documents uploaded yet.';

	/// en: '(one) {1 approved} (other) {{n} approved}'
	String docsApproved({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 approved',
		other: '${n} approved',
	);

	/// en: '(one) {1 to review} (other) {{n} to review}'
	String docsPending({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 to review',
		other: '${n} to review',
	);

	/// en: '(one) {1 missing or sent back} (other) {{n} missing or sent back}'
	String docsMissing({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 missing or sent back',
		other: '${n} missing or sent back',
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
	String guardian({required Object relation}) => 'Guardian (${relation})';

	/// en: 'parent'
	String get parent => 'parent';

	/// en: 'Offers and payments'
	String get offersTitle => 'Offers and payments';

	/// en: 'reply by {date}'
	String deadline({required Object date}) => 'reply by ${date}';

	/// en: 'Payment {n}'
	String instalment({required Object n}) => 'Payment ${n}';

	/// en: '{amount} paid'
	String paid({required Object amount}) => '${amount} paid';

	/// en: '{amount} due {date}'
	String due({required Object amount, required Object date}) => '${amount} due ${date}';
}

// Path: shell.portal
class Translations$shell$portal$en {
	Translations$shell$portal$en.internal(this._root);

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
	String alsoHave({required Object portals}) => 'Also on this account: ${portals}';

	/// en: 'Portal'
	String get section => 'Portal';

	/// en: 'Teacher portal'
	String get teacher => 'Teacher portal';

	/// en: 'Staff portal'
	String get staff => 'Staff portal';
}

// Path: notifications.prefs
class Translations$notifications$prefs$en {
	Translations$notifications$prefs$en.internal(this._root);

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
	Translations$form$steps$en.internal(this._root);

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
	Translations$form$meta$en.internal(this._root);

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
	Translations$form$lede$en.internal(this._root);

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
	Translations$form$about$en.internal(this._root);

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
	Translations$form$address$en.internal(this._root);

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
	Translations$form$parents$en.internal(this._root);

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
	Translations$form$emergency$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Emergency contact'
	String get title => 'Emergency contact';

	/// en: 'Who we call if we can't reach you during the day.'
	String get note => 'Who we call if we can\'t reach you during the day.';

	/// en: 'Same as my {relation}'
	String sameAs({required Object relation}) => 'Same as my ${relation}';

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
	Translations$form$siblings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A brother or sister studies or studied at {name}'
	String toggle({required Object name}) => 'A brother or sister studies or studied at ${name}';

	/// en: 'Optional. It helps us link your family's records.'
	String get sub => 'Optional. It helps us link your family\'s records.';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Year or class at {name}'
	String year({required Object name}) => 'Year or class at ${name}';

	/// en: 'e.g. A2, 2025'
	String get yearHint => 'e.g. A2, 2025';

	/// en: 'Add another'
	String get addAnother => 'Add another';
}

// Path: form.school
class Translations$form$school$en {
	Translations$form$school$en.internal(this._root);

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
	Translations$form$grades$en.internal(this._root);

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
	String alreadyListed({required Object name}) => '${name} is already in this list.';

	/// en: '{name} added. Now tap its grade.'
	String addedGrade({required Object name}) => '${name} added. Now tap its grade.';

	/// en: '{name} added. Now add its sitting.'
	String addedSitting({required Object name}) => '${name} added. Now add its sitting.';

	/// en: 'Remove {name}'
	String removeSubject({required Object name}) => 'Remove ${name}';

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
	Translations$form$subjects$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'A-Level subjects you'd like'
	String get title => 'A-Level subjects you\'d like';

	/// en: 'Pick 3 to 5. You can change them after your counselling session.'
	String get note => 'Pick 3 to 5. You can change them after your counselling session.';

	/// en: '{n} of {min}–{max}'
	String counter({required Object n, required Object min, required Object max}) => '${n} of ${min}–${max}';

	/// en: '{n} of {max} · the maximum'
	String counterMax({required Object n, required Object max}) => '${n} of ${max} · the maximum';

	/// en: '{n} teachers'
	String teachers({required Object n}) => '${n} teachers';

	/// en: 'No subjects are open for this level yet.'
	String get noneOpen => 'No subjects are open for this level yet.';

	/// en: 'Where a subject has more than one teacher, pick the one you'd prefer. We'll place you with them if their class has a seat. You can switch later in the add/drop window.'
	String get teacherNote => 'Where a subject has more than one teacher, pick the one you\'d prefer. We\'ll place you with them if their class has a seat. You can switch later in the add/drop window.';

	/// en: 'Teacher for {subject}'
	String teacherFor({required Object subject}) => 'Teacher for ${subject}';

	/// en: 'Taught by {name}'
	String taughtBy({required Object name}) => 'Taught by ${name}';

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
	Translations$form$referee$en.internal(this._root);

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
	Translations$form$beyond$en.internal(this._root);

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
	String level({required Object name}) => '${name} level';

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
	String alreadyListed({required Object name}) => '${name} is already on the list, so we selected it.';

	/// en: '{name} added. Add a line about it below.'
	String added({required Object name}) => '${name} added. Add a line about it below.';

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
	Translations$form$statement$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your statement'
	String get title => 'Your statement';

	/// en: 'Why {name}, and what you want from your A-Levels. Your interviewer reads this first.'
	String note({required Object name}) => 'Why ${name}, and what you want from your A-Levels. Your interviewer reads this first.';

	/// en: '{n} words · 80–300'
	String words({required Object n}) => '${n} words · 80–300';

	/// en: '1 word · 80–300'
	String get word => '1 word · 80–300';

	/// en: 'I want to study at {name} because…'
	String prompt1({required Object name}) => 'I want to study at ${name} because…';

	/// en: 'The subject I enjoy most is…'
	String get prompt2 => 'The subject I enjoy most is…';

	/// en: 'After A-Levels, I hope to…'
	String get prompt3 => 'After A-Levels, I hope to…';
}

// Path: form.documentsBlock
class Translations$form$documentsBlock$en {
	Translations$form$documentsBlock$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: '{n} marked "Before interview" are needed before your interview. Everything else can follow.'
	String needed({required Object n}) => '${n} marked "Before interview" are needed before your interview. Everything else can follow.';

	/// en: 'One, marked "Before interview", is needed before your interview. Everything else can follow.'
	String get neededOne => 'One, marked "Before interview", is needed before your interview. Everything else can follow.';

	/// en: 'You can book your interview without these. Add them when you can.'
	String get none => 'You can book your interview without these. Add them when you can.';
}

// Path: form.review
class Translations$form$review$en {
	Translations$form$review$en.internal(this._root);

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
	String sameAs({required Object relation}) => 'Same as ${relation}';

	/// en: 'Siblings at {name}'
	String siblings({required Object name}) => 'Siblings at ${name}';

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
	String expected({required Object grade}) => 'expected ${grade}';

	/// en: 'A-Level choices'
	String get choices => 'A-Level choices';

	/// en: '{subject} with {teacher}'
	String kWith({required Object subject, required Object teacher}) => '${subject} with ${teacher}';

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
	Translations$form$declaration$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'I confirm the details are correct. I understand {name} may ask for original documents at enrollment, and that expected grades will be checked against final results.'
	String text({required Object name}) => 'I confirm the details are correct. I understand ${name} may ask for original documents at enrollment, and that expected grades will be checked against final results.';

	/// en: 'Please confirm before sending.'
	String get missing => 'Please confirm before sending.';

	/// en: 'Tick the declaration first'
	String get tickFirst => 'Tick the declaration first';
}

// Path: form.errors
class Translations$form$errors$en {
	Translations$form$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$form$errors$req$en req = Translations$form$errors$req$en.internal(_root);
	late final Translations$form$errors$format$en format = Translations$form$errors$format$en.internal(_root);

	/// en: 'Pick a teacher for {subject}.'
	String teacher({required Object subject}) => 'Pick a teacher for ${subject}.';

	/// en: 'Pick a teacher for this subject.'
	String get teacherGeneric => 'Pick a teacher for this subject.';

	/// en: 'Write at least 80 words. A few honest lines are better than a polished essay.'
	String get statementShort => 'Write at least 80 words. A few honest lines are better than a polished essay.';

	/// en: 'That's over 300 words. Trim it to the parts that matter most.'
	String get statementLong => 'That\'s over 300 words. Trim it to the parts that matter most.';
}

// Path: documents.groups
class Translations$documents$groups$en {
	Translations$documents$groups$en.internal(this._root);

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
	Translations$documents$pills$en.internal(this._root);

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
	Translations$documents$resultTitle$en.internal(this._root);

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
	Translations$tracker$tabs$en.internal(this._root);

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
	Translations$tracker$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Application withdrawn'
	String get withdrawnTitle => 'Application withdrawn';

	/// en: 'You withdrew this application on {date}. The admissions office has been told. To apply again, start a new application.'
	String withdrawnBody({required Object date}) => 'You withdrew this application on ${date}. The admissions office has been told. To apply again, start a new application.';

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
	String enrolledTitle({required Object name}) => 'Welcome to ${name}';

	/// en: 'You're enrolled. The college's Registration office will send your college login.'
	String get enrolledBody => 'You\'re enrolled. The college\'s Registration office will send your college login.';

	/// en: 'You're registered. Your college login is {collegeEmail}; the link to set its password went to {personalEmail}.'
	String registeredBody({required Object collegeEmail, required Object personalEmail}) => 'You\'re registered. Your college login is ${collegeEmail}; the link to set its password went to ${personalEmail}.';

	/// en: 'You're enrolled for {intake}. The college will register you when that year starts.'
	String deferredBody({required Object intake}) => 'You\'re enrolled for ${intake}. The college will register you when that year starts.';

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
	String bookedBody({required Object when}) => 'See you on ${when}. A reminder goes to you and your parent the day before.';

	/// en: 'Book your interview'
	String get bookTitle => 'Book your interview';

	/// en: 'Pick a time that suits you and a parent.'
	String get bookBody => 'Pick a time that suits you and a parent.';

	/// en: 'We're reviewing your application'
	String get reviewingTitle => 'We\'re reviewing your application';

	/// en: 'Add your {docs} so the office can check them before your interview.'
	String reviewingMissing({required Object docs}) => 'Add your ${docs} so the office can check them before your interview.';

	/// en: 'The admissions office is checking your details and documents. You can book your interview once they're cleared.'
	String get reviewingBody => 'The admissions office is checking your details and documents. You can book your interview once they\'re cleared.';

	/// en: ' and '
	String get and => ' and ';
}

// Path: tracker.docsTask
class Translations$tracker$docsTask$en {
	Translations$tracker$docsTask$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: 'The office asked for a clearer copy of one document'
	String get replace => 'The office asked for a clearer copy of one document';

	/// en: '{n} needed before your interview'
	String blocking({required Object n}) => '${n} needed before your interview';

	/// en: 'Still to send: {names}'
	String toSend({required Object names}) => 'Still to send: ${names}';

	/// en: '{names} and {n} more'
	String andMore({required Object names, required Object n}) => '${names} and ${n} more';

	/// en: 'Everything needed for now is in. Results-dependent ones can follow.'
	String get allIn => 'Everything needed for now is in. Results-dependent ones can follow.';

	/// en: 'Upload'
	String get upload => 'Upload';

	/// en: 'View'
	String get view => 'View';
}

// Path: tracker.interview
class Translations$tracker$interview$en {
	Translations$tracker$interview$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interview'
	String get title => 'Interview';

	/// en: 'In progress, {when}'
	String inProgress({required Object when}) => 'In progress, ${when}';

	/// en: 'Done, {when}'
	String done({required Object when}) => 'Done, ${when}';

	/// en: 'Missed. Contact the admissions office to arrange another time.'
	String get missed => 'Missed. Contact the admissions office to arrange another time.';

	/// en: 'Your documents are checked. We'll email you when interview times open.'
	String get waitingTimes => 'Your documents are checked. We\'ll email you when interview times open.';

	/// en: 'You'll be able to book once your documents are checked'
	String get waitingDocs => 'You\'ll be able to book once your documents are checked';

	/// en: 'Booked: {when}'
	String booked({required Object when}) => 'Booked: ${when}';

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
	String keep({required Object time}) => 'Keep ${time}';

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
	String confirmBookBody({required Object when}) => '${when}. A parent should come with you. You can move it once later if you need to.';

	/// en: '{when} instead of {old}. This uses your one change. After this, the office moves it for you.'
	String confirmMoveBody({required Object when, required Object old}) => '${when} instead of ${old}. This uses your one change. After this, the office moves it for you.';

	/// en: 'Booked. See you then.'
	String get bookedToast => 'Booked. See you then.';

	/// en: 'Interview moved.'
	String get movedToast => 'Interview moved.';
}

// Path: tracker.slots
class Translations$tracker$slots$en {
	Translations$tracker$slots$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today · {date}'
	String today({required Object date}) => 'Today · ${date}';

	/// en: 'Tomorrow · {date}'
	String tomorrow({required Object date}) => 'Tomorrow · ${date}';

	/// en: '{n} slots available'
	String available({required Object n}) => '${n} slots available';

	/// en: '1 slot available'
	String get availableOne => '1 slot available';

	/// en: 'Fully booked'
	String get full => 'Fully booked';

	/// en: '{booked} of {total} booked · {left} left'
	String places({required Object booked, required Object total, required Object left}) => '${booked} of ${total} booked · ${left} left';

	/// en: '{n} left'
	String left({required Object n}) => '${n} left';

	/// en: 'Last selected'
	String get lastSelected => 'Last selected';
}

// Path: tracker.trials
class Translations$tracker$trials$en {
	Translations$tracker$trials$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sports trial'
	String get title => 'Sports trial';

	/// en: 'For the sports scholarship'
	String get forScholarship => 'For the sports scholarship';

	/// en: 'Trial skipped by the admissions office'
	String get skipped => 'Trial skipped by the admissions office';

	/// en: 'Booked: {list}'
	String booked({required Object list}) => 'Booked: ${list}';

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
	String confirmTitle({required Object sport}) => 'Book the ${sport} trial?';

	/// en: '{when}. Bring your sports kit.'
	String confirmBody({required Object when}) => '${when}. Bring your sports kit.';

	/// en: 'Trial booked.'
	String get bookedToast => 'Trial booked.';
}

// Path: tracker.aid
class Translations$tracker$aid$en {
	Translations$tracker$aid$en.internal(this._root);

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
	Translations$tracker$enrolled$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enrolled'
	String get title => 'Enrolled';

	/// en: 'The college will be in touch about orientation'
	String get sub => 'The college will be in touch about orientation';

	/// en: 'Still to add before classes start: {docs}.'
	String left({required Object docs}) => 'Still to add before classes start: ${docs}.';

	/// en: 'Nothing left to add. You're all set.'
	String get none => 'Nothing left to add. You\'re all set.';
}

// Path: tracker.results
class Translations$tracker$results$en {
	Translations$tracker$results$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Results still to come'
	String get waitingTitle => 'Results still to come';

	/// en: 'Your results'
	String get title => 'Your results';

	/// en: 'When a result is out, tap the grade you got, then upload the result below. If a grade you sent is wrong, change it; the office checks it again and keeps the old one on record.'
	String get hint => 'When a result is out, tap the grade you got, then upload the result below. If a grade you sent is wrong, change it; the office checks it again and keeps the old one on record.';

	/// en: 'expected {grade}'
	String expected({required Object grade}) => 'expected ${grade}';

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
	Translations$tracker$offer$en.internal(this._root);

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
	String summary({required Object level, required Object cycle}) => '${level}, ${cycle}';

	/// en: '{summary}, with {list}'
	String withScholarships({required Object summary, required Object list}) => '${summary}, with ${list}';

	/// en: '{summary} · conditional'
	String conditional({required Object summary}) => '${summary} · conditional';

	/// en: 'Respond and pay by {date}'
	String respondBy({required Object date}) => 'Respond and pay by ${date}';

	/// en: 'Deadline passed'
	String get deadlinePassed => 'Deadline passed';

	/// en: '{label} (monthly)'
	String monthly({required Object label}) => '${label} (monthly)';

	/// en: 'Scholarship on {label}'
	String scholarshipOn({required Object label}) => 'Scholarship on ${label}';

	/// en: 'Due now'
	String get dueNow => 'Due now';

	/// en: 'Monthly'
	String get monthlyTotal => 'Monthly';

	/// en: 'Accept offer'
	String get accept => 'Accept offer';

	/// en: 'Accept this offer?'
	String get acceptTitle => 'Accept this offer?';

	/// en: 'You'll then pay {amount} and upload proof of payment to secure your place.'
	String acceptBody({required Object amount}) => 'You\'ll then pay ${amount} and upload proof of payment to secure your place.';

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
	String kWith({required Object course, required Object teacher}) => '${course} with ${teacher}';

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
	Translations$tracker$payment$en.internal(this._root);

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
	String tuitionPeriod({required Object period}) => 'Tuition voucher · ${period}';

	/// en: 'Instalment {n}'
	String instalment({required Object n}) => 'Instalment ${n}';

	/// en: 'Admission fee voucher'
	String get admission => 'Admission fee voucher';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Pay by'
	String get payBy => 'Pay by';

	/// en: 'We've received {paid}. {left} is still due: pay it and upload the proof.'
	String partly({required Object paid, required Object left}) => 'We\'ve received ${paid}. ${left} is still due: pay it and upload the proof.';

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
	Translations$tracker$taskState$en.internal(this._root);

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
	Translations$student$restriction$en.internal(this._root);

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
	Translations$student$timetable$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Timetable'
	String get title => 'Timetable';

	/// en: 'Previous week'
	String get previousWeek => 'Previous week';

	/// en: 'Next week'
	String get nextWeek => 'Next week';

	/// en: '{from} – {to}'
	String weekRange({required Object from, required Object to}) => '${from} – ${to}';

	/// en: '{day}'
	String daySemantics({required Object day}) => '${day}';

	/// en: '{day}, has classes'
	String daySemanticsClasses({required Object day}) => '${day}, has classes';

	/// en: 'No classes on {day}'
	String noClasses({required Object day}) => 'No classes on ${day}';

	/// en: 'Next classes: {day}'
	String nextDay({required Object day}) => 'Next classes: ${day}';

	/// en: 'No more classes this week.'
	String get noMoreThisWeek => 'No more classes this week.';

	/// en: '{room} · {teacher}'
	String roomTeacher({required Object room, required Object teacher}) => '${room} · ${teacher}';

	/// en: 'until {time}'
	String ends({required Object time}) => 'until ${time}';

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
	Translations$student$results$en.internal(this._root);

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
	String seat({required Object room, required Object seat}) => '${room} · Seat ${seat}';

	/// en: '{from}–{to}'
	String time({required Object from, required Object to}) => '${from}–${to}';

	/// en: '{marks} / {max}'
	String outOf({required Object marks, required Object max}) => '${marks} / ${max}';

	/// en: '{percent}%'
	String percent({required Object percent}) => '${percent}%';

	/// en: 'Re-marked'
	String get remarked => 'Re-marked';

	/// en: 'Excused'
	String get excused => 'Excused';

	/// en: 'Zero'
	String get zero => 'Zero';

	/// en: 'Not marked'
	String get notMarked => 'Not marked';

	/// en: '{period} · issued {date}'
	String issued({required Object period, required Object date}) => '${period} · issued ${date}';

	/// en: 'Open PDF'
	String get openPdf => 'Open PDF';

	/// en: 'Couldn't load results'
	String get loadFailedTitle => 'Couldn\'t load results';
}

// Path: student.fees
class Translations$student$fees$en {
	Translations$student$fees$en.internal(this._root);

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
	String overdue({required Object amount}) => 'Overdue ${amount}';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Billed'
	String get billed => 'Billed';

	/// en: 'Issued {date}'
	String issued({required Object date}) => 'Issued ${date}';

	/// en: 'Due {date}'
	String due({required Object date}) => 'Due ${date}';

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
	String paymentLine({required Object date, required Object method}) => '${date} · ${method}';

	/// en: 'Receipt {number}'
	String receipt({required Object number}) => 'Receipt ${number}';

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
	String account({required Object number}) => 'Account ${number}';
}

// Path: student.idCard
class Translations$student$idCard$en {
	Translations$student$idCard$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student ID'
	String get title => 'Student ID';

	/// en: 'Show at the gate'
	String get showAtGate => 'Show at the gate';

	/// en: 'Open the ID card full screen'
	String get open => 'Open the ID card full screen';

	/// en: 'ID {id}'
	String stdId({required Object id}) => 'ID ${id}';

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
	Translations$student$leave$en.internal(this._root);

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
		other: '${n} days',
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
	String documentsOn({required Object date}) => 'Documents received ${date}';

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
	String runningCount({required Object n}) => 'Uninformed absence no. ${n} this year';

	/// en: 'Sent {name} · {date}'
	String documentSent({required Object name, required Object date}) => 'Sent ${name} · ${date}';

	/// en: 'Documents by {date}'
	String documentsDue({required Object date}) => 'Documents by ${date}';

	/// en: 'Send documents'
	String get sendDocuments => 'Send documents';

	/// en: 'Asked by: {who}'
	String askedBy({required Object who}) => 'Asked by: ${who}';
}

// Path: student.counselling
class Translations$student$counselling$en {
	Translations$student$counselling$en.internal(this._root);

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
	String ifNot({required Object consequence}) => 'If not: ${consequence}';

	/// en: 'From your {type} session · {date}'
	String fromSession({required Object type, required Object date}) => 'From your ${type} session · ${date}';

	/// en: 'From your {type} session on {topic} · {date}'
	String fromSessionTopic({required Object type, required Object topic, required Object date}) => 'From your ${type} session on ${topic} · ${date}';

	/// en: 'Due {date}'
	String due({required Object date}) => 'Due ${date}';

	/// en: 'The time to answer has passed. Your counsellor will be in touch.'
	String get answerPassed => 'The time to answer has passed. Your counsellor will be in touch.';

	/// en: 'Answer by {date}'
	String answerBy({required Object date}) => 'Answer by ${date}';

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
	String rejectedBecause({required Object reason}) => 'You said: ${reason}';

	/// en: '{type} · {topic}'
	String sessionLine({required Object type, required Object topic}) => '${type} · ${topic}';

	/// en: '{time} · {place}'
	String place({required Object time, required Object place}) => '${time} · ${place}';

	/// en: 'Held {date}'
	String heldOn({required Object date}) => 'Held ${date}';

	/// en: 'Couldn't load counselling'
	String get loadFailedTitle => 'Couldn\'t load counselling';
}

// Path: student.crp
class Translations$student$crp$en {
	Translations$student$crp$en.internal(this._root);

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
		other: 'Counts after ${n} more classes',
	);

	/// en: '(one) {{attended} of 1 class} (other) {{attended} of {n} classes}'
	String attendedOf({required num n, required Object attended}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${attended} of 1 class',
		other: '${attended} of ${n} classes',
	);

	/// en: 'Fee {amount}'
	String feeDue({required Object amount}) => 'Fee ${amount}';

	/// en: 'Pay the challan by {date} to keep the seat'
	String payBy({required Object date}) => 'Pay the challan by ${date} to keep the seat';

	/// en: 'Leave'
	String get leave => 'Leave';

	/// en: 'Only a CRP Head can take you off now: two classes have been held.'
	String get leaveClosed => 'Only a CRP Head can take you off now: two classes have been held.';

	/// en: 'Leave {crp}?'
	String leaveTitle({required Object crp}) => 'Leave ${crp}?';

	/// en: 'You can leave before the group's second class. Refunds follow the CRP's rules.'
	String get leaveBody => 'You can leave before the group\'s second class. Refunds follow the CRP\'s rules.';

	/// en: 'You left {crp}.'
	String leftToast({required Object crp}) => 'You left ${crp}.';

	/// en: 'Withdrawn by the CRP Head'
	String get withdrawn => 'Withdrawn by the CRP Head';

	/// en: 'Appeal by {date}'
	String appealBy({required Object date}) => 'Appeal by ${date}';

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
	String startsOn({required Object date}) => 'Starts ${date}';

	/// en: 'Sign-up closes {date}'
	String closesOn({required Object date}) => 'Sign-up closes ${date}';

	/// en: '(zero) {Full} (one) {1 seat left} (other) {{n} seats left}'
	String seatsLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		zero: 'Full',
		one: '1 seat left',
		other: '${n} seats left',
	);

	/// en: 'Sign-up isn't open'
	String get notOpenYet => 'Sign-up isn\'t open';

	/// en: 'Checking your timetable…'
	String get checking => 'Checking your timetable…';

	/// en: 'No clash with your classes.'
	String get allowed => 'No clash with your classes.';

	/// en: 'The fee is {amount}. Your seat is held until you pay the challan.'
	String joinFee({required Object amount}) => 'The fee is ${amount}. Your seat is held until you pay the challan.';

	/// en: 'Join {group}'
	String join({required Object group}) => 'Join ${group}';

	/// en: 'You joined {crp}. Pay the challan to keep your seat.'
	String joinedToast({required Object crp}) => 'You joined ${crp}. Pay the challan to keep your seat.';

	/// en: 'Try another group'
	String get tryAnother => 'Try another group';

	/// en: 'Couldn't load Career Readiness'
	String get loadFailedTitle => 'Couldn\'t load Career Readiness';
}

// Path: student.peer
class Translations$student$peer$en {
	Translations$student$peer$en.internal(this._root);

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
	String byTutor({required Object subject, required Object tutor}) => '${subject} · with ${tutor}';

	/// en: '{day}s, {time} · {from} – {to}'
	String weekly({required Object day, required Object time, required Object from, required Object to}) => '${day}s, ${time} · ${from} – ${to}';

	/// en: '{day} {from}, {time}'
	String once({required Object day, required Object from, required Object time}) => '${day} ${from}, ${time}';

	/// en: '{joined} of {capacity} joined'
	String places({required Object joined, required Object capacity}) => '${joined} of ${capacity} joined';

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
	String join({required Object title}) => 'Join ${title}';

	/// en: 'You joined {title}. It's in your timetable.'
	String joinedToast({required Object title}) => 'You joined ${title}. It\'s in your timetable.';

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
	String cancelledBecause({required Object reason}) => 'Cancelled: ${reason}';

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
	String editTitle({required Object title}) => 'Edit ${title}';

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
	String roomSeats({required Object room, required Object n}) => '${room} · seats ${n}';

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
	Translations$student$attendance$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: 'Back'
	String get back => 'Back';

	/// en: '{requirement}% needed in every subject'
	String required({required Object requirement}) => '${requirement}% needed in every subject';

	/// en: '(one) {You can miss 1 class and stay at {threshold}% overall.} (other) {You can miss {n} classes in a row and stay at {threshold}% overall.}'
	String canMiss({required num n, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 class and stay at ${threshold}% overall.',
		other: 'You can miss ${n} classes in a row and stay at ${threshold}% overall.',
	);

	/// en: 'One more absence takes you below {threshold}% overall.'
	String canMissNone({required Object threshold}) => 'One more absence takes you below ${threshold}% overall.';

	/// en: '(one) {{subject}: attend the next class to get back to {requirement}%.} (other) {{subject}: attend the next {n} classes to get back to {requirement}%.}'
	String recover({required num n, required Object subject, required Object requirement}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${subject}: attend the next class to get back to ${requirement}%.',
		other: '${subject}: attend the next ${n} classes to get back to ${requirement}%.',
	);

	/// en: '{subject} can no longer reach {requirement}% this year.'
	String outOfReach({required Object subject, required Object requirement}) => '${subject} can no longer reach ${requirement}% this year.';

	/// en: '(one) {You can miss 1 more class and stay at {threshold}%.} (other) {You can miss {n} more classes in a row and stay at {threshold}%.}'
	String subjectCanMiss({required num n, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'You can miss 1 more class and stay at ${threshold}%.',
		other: 'You can miss ${n} more classes in a row and stay at ${threshold}%.',
	);

	/// en: 'Don't miss the next class: one more absence takes it below {threshold}%.'
	String subjectCanMissNone({required Object threshold}) => 'Don\'t miss the next class: one more absence takes it below ${threshold}%.';

	/// en: '(one) {Attend the next class to get back to {requirement}%.} (other) {Attend the next {n} classes to get back to {requirement}%.}'
	String subjectRecover({required num n, required Object requirement}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Attend the next class to get back to ${requirement}%.',
		other: 'Attend the next ${n} classes to get back to ${requirement}%.',
	);

	/// en: '{requirement}% can no longer be reached this year.'
	String subjectOutOfReach({required Object requirement}) => '${requirement}% can no longer be reached this year.';

	/// en: 'Best still possible: {percent}%'
	String bestPossible({required Object percent}) => 'Best still possible: ${percent}%';

	/// en: '(one) {1 class left this year} (other) {{n} classes left this year}'
	String remaining({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 class left this year',
		other: '${n} classes left this year',
	);

	/// en: '{attended} of {delivered}'
	String attendedOf({required Object attended, required Object delivered}) => '${attended} of ${delivered}';

	/// en: 'can miss {n}'
	String rowCanMiss({required Object n}) => 'can miss ${n}';

	/// en: 'attend the next {n}'
	String rowRecover({required Object n}) => 'attend the next ${n}';

	/// en: 'Your subjects'
	String get subjectsTitle => 'Your subjects';

	/// en: '{subject}, {percent} percent'
	String openSubject({required Object subject, required Object percent}) => '${subject}, ${percent} percent';

	/// en: '{subject}, not counting yet'
	String openSubjectPending({required Object subject}) => '${subject}, not counting yet';

	/// en: 'Support classes: {attended} of {delivered}'
	String support({required Object attended, required Object delivered}) => 'Support classes: ${attended} of ${delivered}';

	/// en: 'Peer Learning: {attended} of {delivered}'
	String peer({required Object attended, required Object delivered}) => 'Peer Learning: ${attended} of ${delivered}';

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
		other: 'Counts after ${n} more classes',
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
	String daySemantics({required Object day, required Object state}) => '${day}, ${state}';

	/// en: '{day}'
	String dayEmptySemantics({required Object day}) => '${day}';

	/// en: 'Couldn't load this month.'
	String get loadMonthFailed => 'Couldn\'t load this month.';

	late final Translations$student$attendance$marks$en marks = Translations$student$attendance$marks$en.internal(_root);

	/// en: 'Leave · {dates}'
	String excusedLeave({required Object dates}) => 'Leave · ${dates}';

	/// en: 'Approved leave'
	String get excusedLeaveUnknown => 'Approved leave';

	/// en: '{department} — {reason}'
	String excusedExemption({required Object department, required Object reason}) => '${department} — ${reason}';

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
	String step({required Object level, required Object date, required Object action}) => 'Step ${level} on ${date}: ${action}';

	/// en: 'Uninformed absences: step {level} · {action}'
	String absenceStep({required Object level, required Object action}) => 'Uninformed absences: step ${level} · ${action}';

	/// en: 'No step reached for uninformed absences.'
	String get noAbsences => 'No step reached for uninformed absences.';

	/// en: 'Suspension and probation'
	String get conductTitle => 'Suspension and probation';

	/// en: 'In force'
	String get inForce => 'In force';

	/// en: 'Lifted {date}'
	String lifted({required Object date}) => 'Lifted ${date}';

	/// en: 'Since {date}'
	String since({required Object date}) => 'Since ${date}';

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
	String trendSemantics({required Object first, required Object from, required Object last, required Object to}) => '${first}% in the week of ${from}, ${last}% in the week of ${to}';

	/// en: 'Every class'
	String get everyClass => 'Every class';

	late final Translations$student$attendance$filter$en filter = Translations$student$attendance$filter$en.internal(_root);

	/// en: '{label} {n}'
	String filterCount({required Object label, required Object n}) => '${label} ${n}';

	/// en: 'Nothing here.'
	String get noMarks => 'Nothing here.';

	/// en: 'Not counted'
	String get notCounted => 'Not counted';

	/// en: 'Show all {n}'
	String showAll({required Object n}) => 'Show all ${n}';

	/// en: 'Steps reached'
	String get stepsTitle => 'Steps reached';

	/// en: 'Couldn't load this subject'
	String get subjectLoadFailed => 'Couldn\'t load this subject';

	/// en: 'Couldn't refresh. Showing what was loaded last.'
	String get refreshFailed => 'Couldn\'t refresh. Showing what was loaded last.';

	/// en: 'Bunks in {subject}'
	String bunksIn({required Object subject}) => 'Bunks in ${subject}';

	/// en: 'Probation'
	String get probation => 'Probation';

	/// en: 'Probation in {subject}'
	String probationIn({required Object subject}) => 'Probation in ${subject}';

	/// en: '(one) {1 week} (other) {{n} weeks}'
	String weeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 week',
		other: '${n} weeks',
	);

	late final Translations$student$attendance$probationStatus$en probationStatus = Translations$student$attendance$probationStatus$en.internal(_root);

	/// en: 'Conditions'
	String get conditions => 'Conditions';

	/// en: 'Exit requirements'
	String get exitRequirements => 'Exit requirements';

	/// en: 'Letter'
	String get letter => 'Letter';

	/// en: 'probation-letter.pdf'
	String get letterFile => 'probation-letter.pdf';

	/// en: 'Suspended since {date}'
	String suspendedSince({required Object date}) => 'Suspended since ${date}';

	/// en: 'Not admitted to classes or activities while in force; only the Academics Office may be visited. Lifted by: {who}.'
	String suspensionInForce({required Object who}) => 'Not admitted to classes or activities while in force; only the Academics Office may be visited. Lifted by: ${who}.';

	/// en: 'Suspension {dates}'
	String pastSuspension({required Object dates}) => 'Suspension ${dates}';

	/// en: 'Appeals'
	String get appealsLink => 'Appeals';

	/// en: 'Notices sent'
	String get notices => 'Notices sent';

	/// en: 'Email to {who}'
	String noticeTo({required Object who}) => 'Email to ${who}';

	/// en: 'you'
	String get noticeToStudent => 'you';

	/// en: 'parent ({name})'
	String noticeToParent({required Object name}) => 'parent (${name})';

	/// en: 'sent {date}'
	String noticeSent({required Object date}) => 'sent ${date}';

	/// en: 'waiting to send'
	String get noticeQueued => 'waiting to send';

	/// en: 'no email address on file'
	String get noticeNoAddress => 'no email address on file';

	/// en: 'not delivered'
	String get noticeFailed => 'not delivered';

	/// en: 'Under {rule}'
	String stepRule({required Object rule}) => 'Under ${rule}';
}

// Path: student.homework
class Translations$student$homework$en {
	Translations$student$homework$en.internal(this._root);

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
		other: '${n} overdue',
	);

	/// en: 'Next: {title}'
	String nextDue({required Object title}) => 'Next: ${title}';

	/// en: '{subject} · {when}'
	String nextDueWhen({required Object subject, required Object when}) => '${subject} · ${when}';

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
	String subjectCount({required Object name, required Object n}) => '${name} · ${n}';

	/// en: 'Overdue'
	String get groupOverdue => 'Overdue';

	/// en: 'Due this week'
	String get groupThisWeek => 'Due this week';

	/// en: 'Later'
	String get groupLater => 'Later';

	/// en: 'No deadline'
	String get groupNoDeadline => 'No deadline';

	/// en: 'Due {when}'
	String dueOn({required Object when}) => 'Due ${when}';

	/// en: 'Was due {when}'
	String wasDue({required Object when}) => 'Was due ${when}';

	/// en: 'No deadline'
	String get noDeadline => 'No deadline';

	/// en: 'today, {time}'
	String today({required Object time}) => 'today, ${time}';

	/// en: 'tomorrow, {time}'
	String tomorrow({required Object time}) => 'tomorrow, ${time}';

	/// en: '{day}, {time}'
	String dayTime({required Object day, required Object time}) => '${day}, ${time}';

	/// en: 'Handed in {when}'
	String handedInOn({required Object when}) => 'Handed in ${when}';

	/// en: 'Handed in late · {when}'
	String handedInLateOn({required Object when}) => 'Handed in late · ${when}';

	/// en: 'Marked {when}'
	String markedOn({required Object when}) => 'Marked ${when}';

	/// en: 'Marked'
	String get marked => 'Marked';

	/// en: '{got}/{max}'
	String score({required Object got, required Object max}) => '${got}/${max}';

	/// en: '{got} out of {max}'
	String scoreSemantics({required Object got, required Object max}) => '${got} out of ${max}';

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
	String byTeacher({required Object subject, required Object teacher}) => '${subject} · ${teacher}';

	/// en: 'Set {date}'
	String setOn({required Object date}) => 'Set ${date}';

	/// en: 'Due'
	String get dueLabel => 'Due';

	/// en: 'Marks'
	String get marksLabel => 'Marks';

	/// en: 'Out of {max}'
	String outOf({required Object max}) => 'Out of ${max}';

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
	String feedback({required Object teacher}) => 'Feedback from ${teacher}';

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
	String questionsEmpty({required Object teacher}) => 'No questions yet. If something isn\'t clear, ask ${teacher}. Classmates see the answer too.';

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
		other: '${n} replies',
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
		other: '${n} students have the same question',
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
		other: '${n} more to hand in',
	);

	/// en: '{n} KB'
	String sizeKb({required Object n}) => '${n} KB';

	/// en: '{n} MB'
	String sizeMb({required Object n}) => '${n} MB';

	/// en: 'Choose a file'
	String get pickDocument => 'Choose a file';
}

// Path: student.question
class Translations$student$question$en {
	Translations$student$question$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Question'
	String get title => 'Question';

	/// en: 'Asked to {teacher}'
	String askedTo({required Object teacher}) => 'Asked to ${teacher}';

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
	String askTo({required Object teacher}) => 'Your question goes to ${teacher}.';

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
	Translations$student$guided$en.internal(this._root);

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
	String since({required Object date}) => 'Since ${date}';

	/// en: 'Class'
	String get classLabel => 'Class';

	/// en: 'Every week'
	String get everyWeek => 'Every week';

	/// en: '{weekday}, {start}–{end}'
	String slot({required Object weekday, required Object start, required Object end}) => '${weekday}, ${start}–${end}';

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
	Translations$student$records$en.internal(this._root);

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
		other: '${n} to appeal',
	);
}

// Path: student.overview
class Translations$student$overview$en {
	Translations$student$overview$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get title => 'Overview';

	/// en: 'Couldn't load your overview'
	String get loadFailedTitle => 'Couldn\'t load your overview';

	/// en: 'Student ID {id}'
	String studentId({required Object id}) => 'Student ID ${id}';

	/// en: 'Your subjects'
	String get subjectsTitle => 'Your subjects';

	/// en: '(one) {1 subject} (other) {{n} subjects}'
	String subjectCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 subject',
		other: '${n} subjects',
	);

	/// en: 'You are not enrolled in any subject this year.'
	String get noSubjects => 'You are not enrolled in any subject this year.';

	/// en: 'Teacher: {name}'
	String teacher({required Object name}) => 'Teacher: ${name}';

	/// en: 'Section: {name}'
	String section({required Object name}) => 'Section: ${name}';

	/// en: 'Not placed in a section yet'
	String get noSection => 'Not placed in a section yet';

	/// en: 'Lab group: {name}'
	String labGroup({required Object name}) => 'Lab group: ${name}';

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
	String emergencyWith({required Object phone, required Object relation}) => '${phone} (${relation})';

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
	Translations$student$appeals$en.internal(this._root);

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
	String appealBy({required Object authority, required Object date}) => 'To the ${authority} by ${date}';

	/// en: 'The three working days have passed. An appeal now is recorded but not heard.'
	String get outOfTime => 'The three working days have passed. An appeal now is recorded but not heard.';

	/// en: 'Appeal this'
	String get appealThis => 'Appeal this';

	/// en: 'Your appeals'
	String get yoursTitle => 'Your appeals';

	/// en: 'You have not appealed anything.'
	String get noAppeals => 'You have not appealed anything.';

	/// en: 'Filed {date}'
	String filed({required Object date}) => 'Filed ${date}';

	/// en: 'Filed {date}, received by the academic office'
	String filedByOffice({required Object date}) => 'Filed ${date}, received by the academic office';

	/// en: 'To the {authority}'
	String toAuthority({required Object authority}) => 'To the ${authority}';

	/// en: 'Decision by {date}'
	String decisionBy({required Object date}) => 'Decision by ${date}';

	/// en: 'Decided {date}'
	String decided({required Object date}) => 'Decided ${date}';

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
	String filedToast({required Object authority, required Object date}) => 'Filed. The ${authority} decides by ${date}.';

	/// en: 'Recorded. It was filed after the deadline, so it will not be heard.'
	String get recordedLate => 'Recorded. It was filed after the deadline, so it will not be heard.';

	late final Translations$student$appeals$status$en status = Translations$student$appeals$status$en.internal(_root);
}

// Path: student.changes
class Translations$student$changes$en {
	Translations$student$changes$en.internal(this._root);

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
	String window({required Object opens, required Object closes, required Object decision, required Object effective, required Object appealBy}) => 'Window: ${opens} to ${closes}. Decisions on ${decision}; you move on ${effective}. Appeals to the Dean by ${appealBy}.';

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
	String sent({required Object date}) => 'Sent ${date}';

	/// en: 'Raised by {who}'
	String raisedBy({required Object who}) => 'Raised by ${who}';

	/// en: 'From {date}'
	String effective({required Object date}) => 'From ${date}';

	/// en: 'From {date} in {group}'
	String effectiveIn({required Object date, required Object group}) => 'From ${date} in ${group}';

	/// en: 'Issued under {rule}.'
	String issuedUnder({required Object rule}) => 'Issued under ${rule}.';

	/// en: 'Issued under {rule}. You stay on your current timetable.'
	String refusedStay({required Object rule}) => 'Issued under ${rule}. You stay on your current timetable.';

	/// en: 'Appeal filed {date}: {outcome}'
	String appealFiled({required Object date, required Object outcome}) => 'Appeal filed ${date}: ${outcome}';

	/// en: 'with the Dean'
	String get appealWithDean => 'with the Dean';

	/// en: '{outcome}, placed'
	String appealPlaced({required Object outcome}) => '${outcome}, placed';

	/// en: '{outcome}, no place was free'
	String appealNoPlace({required Object outcome}) => '${outcome}, no place was free';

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

	late final Translations$student$changes$form$en form = Translations$student$changes$form$en.internal(_root);
	late final Translations$student$changes$state$en state = Translations$student$changes$state$en.internal(_root);
}

// Path: student.profileEdit
class Translations$student$profileEdit$en {
	Translations$student$profileEdit$en.internal(this._root);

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
	Translations$student$appealReminder$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You can still appeal until {date}'
	String title({required Object date}) => 'You can still appeal until ${date}';

	/// en: '(one) {And 1 more decision.} (other) {And {n} more decisions.}'
	String more({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'And 1 more decision.',
		other: 'And ${n} more decisions.',
	);

	/// en: 'Open Appeals'
	String get open => 'Open Appeals';
}

// Path: student.discipline
class Translations$student$discipline$en {
	Translations$student$discipline$en.internal(this._root);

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
		other: '${n} points',
	);

	/// en: 'Reported by'
	String get reportedBy => 'Reported by';

	/// en: 'Resolved by'
	String get resolvedBy => 'Resolved by';

	/// en: '{name}, {date}'
	String resolvedByOn({required Object name, required Object date}) => '${name}, ${date}';

	/// en: 'If you think a record is wrong, speak to your Head of Year or the Academics Office.'
	String get questionsNote => 'If you think a record is wrong, speak to your Head of Year or the Academics Office.';
}

// Path: student.library
class Translations$student$library$en {
	Translations$student$library$en.internal(this._root);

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
		other: '${n} books',
	);

	/// en: '(one) {1 book is overdue} (other) {{n} books are overdue}'
	String overdueTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 book is overdue',
		other: '${n} books are overdue',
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
		other: 'Due in ${n} days',
	);

	/// en: '(one) {Overdue by 1 day} (other) {Overdue by {n} days}'
	String overdueBy({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overdue by 1 day',
		other: 'Overdue by ${n} days',
	);

	/// en: 'Due {date}'
	String dueOn({required Object date}) => 'Due ${date}';

	/// en: 'Fine {amount}, unpaid'
	String fine({required Object amount}) => 'Fine ${amount}, unpaid';

	/// en: 'Fine {amount}, paid'
	String finePaid({required Object amount}) => 'Fine ${amount}, paid';

	/// en: 'Returned'
	String get returnedTitle => 'Returned';

	/// en: 'Returned {date}'
	String returnedOn({required Object date}) => 'Returned ${date}';

	/// en: 'Returned late, {date}'
	String returnedLate({required Object date}) => 'Returned late, ${date}';

	/// en: 'Loans are renewed and returned at the library desk.'
	String get loansNote => 'Loans are renewed and returned at the library desk.';

	/// en: 'Search title, author or shelf mark'
	String get searchHint => 'Search title, author or shelf mark';

	/// en: 'The catalogue'
	String get catalogTitle => 'The catalogue';

	/// en: 'Results for “{query}”'
	String resultsFor({required Object query}) => 'Results for “${query}”';

	/// en: 'The catalogue is empty.'
	String get catalogEmpty => 'The catalogue is empty.';

	/// en: 'No books match your search.'
	String get noMatches => 'No books match your search.';

	/// en: '(one) {1 title} (other) {{n} titles}'
	String titles({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 title',
		other: '${n} titles',
	);

	/// en: '{n} of {total} on the shelf'
	String available({required Object n, required Object total}) => '${n} of ${total} on the shelf';

	/// en: 'All copies out'
	String get allOut => 'All copies out';

	/// en: '(one) {Show 1 more} (other) {Show {n} more}'
	String showMore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Show 1 more',
		other: 'Show ${n} more',
	);

	/// en: 'Couldn't load the catalogue'
	String get catalogFailed => 'Couldn\'t load the catalogue';
}

// Path: parent.ward
class Translations$parent$ward$en {
	Translations$parent$ward$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Switch child'
	String get switchHint => 'Switch child';

	/// en: 'Show a child'
	String get chooseTitle => 'Show a child';

	/// en: 'Every screen follows the child you pick.'
	String get chooseMessage => 'Every screen follows the child you pick.';

	/// en: '{program} · {year}'
	String caption({required Object program, required Object year}) => '${program} · ${year}';

	/// en: 'Left college · read only'
	String get leftCaption => 'Left college · read only';

	/// en: '{name} (left college)'
	String leftOption({required Object name}) => '${name} (left college)';

	/// en: 'No children to show'
	String get noneTitle => 'No children to show';

	/// en: 'Your account isn't linked to a student you have custody of, or their records have closed. If that's wrong, write to the Academics Office at {email}.'
	String noneBody({required Object email}) => 'Your account isn\'t linked to a student you have custody of, or their records have closed. If that\'s wrong, write to the Academics Office at ${email}.';

	/// en: 'Couldn't load your children'
	String get loadFailedTitle => 'Couldn\'t load your children';

	/// en: 'These records have closed'
	String get closedTitle => 'These records have closed';

	/// en: 'A child's records stay open for 90 days after they leave college. Pull down to refresh your children.'
	String get closedBody => 'A child\'s records stay open for 90 days after they leave college. Pull down to refresh your children.';

	/// en: '{name} has left the college'
	String readOnlyTitle({required Object name}) => '${name} has left the college';

	/// en: 'Their records stay readable for 90 days after leaving. Leave, documents and appeals can no longer be sent.'
	String get readOnlyBody => 'Their records stay readable for 90 days after leaving. Leave, documents and appeals can no longer be sent.';
}

// Path: parent.today
class Translations$parent$today$en {
	Translations$parent$today$en.internal(this._root);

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
	String docsDueTitle({required Object date}) => 'Absent on ${date}';

	/// en: 'Send a medical note or other documents by {due}, or it stays an uninformed absence.'
	String docsDueBody({required Object due}) => 'Send a medical note or other documents by ${due}, or it stays an uninformed absence.';

	/// en: 'Send a medical note or other documents within 2 working days, or it stays an uninformed absence.'
	String get docsDueNoDate => 'Send a medical note or other documents within 2 working days, or it stays an uninformed absence.';

	/// en: '{kind}'
	String meetingTitle({required Object kind}) => '${kind}';

	/// en: '{when} · {purpose}'
	String meetingWhen({required Object when, required Object purpose}) => '${when} · ${purpose}';

	/// en: 'To be arranged · {purpose}'
	String meetingToSchedule({required Object purpose}) => 'To be arranged · ${purpose}';

	/// en: 'A signed undertaking is needed at this meeting.'
	String get undertaking => 'A signed undertaking is needed at this meeting.';

	/// en: 'Leave for {dates}'
	String leaveWaitingTitle({required Object dates}) => 'Leave for ${dates}';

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
	String gateSemantics({required Object inAt, required Object out}) => 'Came in at ${inAt}. ${out}';

	/// en: 'Went out at {time}.'
	String wentOut({required Object time}) => 'Went out at ${time}.';

	/// en: 'Not out yet.'
	String get notOut => 'Not out yet.';

	/// en: 'On a college trip'
	String get onTrip => 'On a college trip';

	/// en: '{department} · {category}'
	String tripLine({required Object department, required Object category}) => '${department} · ${category}';

	/// en: '{from}–{to}'
	String tripTimes({required Object from, required Object to}) => '${from}–${to}';

	/// en: 'Back at {time}'
	String tripReleased({required Object time}) => 'Back at ${time}';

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
	String belowHint({required Object subject, required Object requirement, required Object name}) => '${subject} is below ${requirement}%. ${name} needs every class from now on to recover.';

	/// en: 'One more {subject} absence takes {name} below {threshold}%.'
	String canMissNone({required Object subject, required Object name, required Object threshold}) => 'One more ${subject} absence takes ${name} below ${threshold}%.';

	/// en: '(one) {{name} can miss 1 more {subject} class and stay at {threshold}% or above.} (other) {{name} can miss {n} more {subject} classes and stay at {threshold}% or above.}'
	String canMiss({required num n, required Object name, required Object subject, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name} can miss 1 more ${subject} class and stay at ${threshold}% or above.',
		other: '${name} can miss ${n} more ${subject} classes and stay at ${threshold}% or above.',
	);
}

// Path: parent.attendance
class Translations$parent$attendance$en {
	Translations$parent$attendance$en.internal(this._root);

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
	String canMiss({required num n, required Object name, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name} can miss 1 class and stay at ${threshold}% overall.',
		other: '${name} can miss ${n} classes in a row and stay at ${threshold}% overall.',
	);

	/// en: 'One more absence takes {name} below {threshold}% overall.'
	String canMissNone({required Object name, required Object threshold}) => 'One more absence takes ${name} below ${threshold}% overall.';

	/// en: '(one) {{name} can miss 1 more class and stay at {threshold}%.} (other) {{name} can miss {n} more classes in a row and stay at {threshold}%.}'
	String subjectCanMiss({required num n, required Object name, required Object threshold}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${name} can miss 1 more class and stay at ${threshold}%.',
		other: '${name} can miss ${n} more classes in a row and stay at ${threshold}%.',
	);

	/// en: 'One more absence takes {name} below {threshold}% in this subject.'
	String subjectCanMissNone({required Object name, required Object threshold}) => 'One more absence takes ${name} below ${threshold}% in this subject.';

	/// en: 'Subjects'
	String get subjectsTitle => 'Subjects';

	/// en: 'Leave & absences'
	String get leaveTitle => 'Leave & absences';

	/// en: 'Ask for leave for {name}, or send documents for an absence.'
	String leaveHint({required Object name}) => 'Ask for leave for ${name}, or send documents for an absence.';

	/// en: 'See past leave and absences.'
	String get leaveHintReadOnly => 'See past leave and absences.';
}

// Path: parent.leave
class Translations$parent$leave$en {
	Translations$parent$leave$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave & absences'
	String get title => 'Leave & absences';

	/// en: 'Why {name} needs the leave'
	String reasonHint({required Object name}) => 'Why ${name} needs the leave';

	/// en: 'Documents sent. The Academics Office will decide.'
	String get docsSent => 'Documents sent. The Academics Office will decide.';

	/// en: 'Couldn't send the document.'
	String get docsFailed => 'Couldn\'t send the document.';
}

// Path: parent.records
class Translations$parent$records$en {
	Translations$parent$records$en.internal(this._root);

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
	String heldOn({required Object date}) => 'Held ${date}';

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
	String filedOn({required Object date, required Object authority}) => 'Filed ${date} · to the ${authority}';

	/// en: 'Decision due {date}'
	String decisionBy({required Object date}) => 'Decision due ${date}';

	/// en: 'Decided {date}'
	String decidedOn({required Object date}) => 'Decided ${date}';

	/// en: 'Subject changes'
	String get changesTitle => 'Subject changes';

	/// en: 'Couldn't load subject changes'
	String get changesFailed => 'Couldn\'t load subject changes';

	/// en: 'No subject or teacher change requests.'
	String get changesNone => 'No subject or teacher change requests.';

	/// en: 'Requests are made by the student. You see where each stands and the outcome with its rule; the college copies you on every decision.'
	String get changesNote => 'Requests are made by the student. You see where each stands and the outcome with its rule; the college copies you on every decision.';

	/// en: 'Asked {date}'
	String submittedOn({required Object date}) => 'Asked ${date}';

	/// en: 'From {date}'
	String effectiveOn({required Object date}) => 'From ${date}';

	/// en: 'Withdrawn {date}'
	String withdrawnOn({required Object date}) => 'Withdrawn ${date}';

	/// en: 'Appeal: {outcome}'
	String appealOutcome({required Object outcome}) => 'Appeal: ${outcome}';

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
	String homeworkDue({required Object date}) => 'Due ${date}';

	/// en: 'No deadline'
	String get homeworkNoDue => 'No deadline';

	/// en: '{got} / {max}'
	String homeworkMarks({required Object got, required Object max}) => '${got} / ${max}';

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
	String examTime({required Object from, required Object to}) => '${from}–${to}';

	/// en: 'Room {room}'
	String examRoom({required Object room}) => 'Room ${room}';

	/// en: 'In the usual lesson'
	String get examInLesson => 'In the usual lesson';

	/// en: '{n} min'
	String examMinutes({required Object n}) => '${n} min';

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
	String weekTitle({required Object name}) => '${name}\'s week';

	/// en: 'Back'
	String get back => 'Back';
}

// Path: parent.college
class Translations$parent$college$en {
	Translations$parent$college$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Career Readiness'
	String get crpTitle => 'Career Readiness';

	/// en: 'Couldn't load Career Readiness'
	String get crpFailed => 'Couldn\'t load Career Readiness';

	/// en: '{name} isn't in a Career Readiness programme.'
	String crpNone({required Object name}) => '${name} isn\'t in a Career Readiness programme.';

	/// en: 'The CRP Head has blocked {name} from joining a programme for now.'
	String crpBlocked({required Object name}) => 'The CRP Head has blocked ${name} from joining a programme for now.';

	/// en: 'Why the withdrawal should be reconsidered'
	String get crpAppealHint => 'Why the withdrawal should be reconsidered';

	/// en: 'Appeal sent to the CRP Head.'
	String get crpAppealSent => 'Appeal sent to the CRP Head.';

	/// en: 'Fee challans'
	String get challansTitle => 'Fee challans';

	/// en: 'Couldn't load the challans'
	String get challansFailed => 'Couldn\'t load the challans';

	/// en: 'No printed challans for {name}.'
	String challansNone({required Object name}) => 'No printed challans for ${name}.';

	/// en: 'Due {date}'
	String challanDue({required Object date}) => 'Due ${date}';

	/// en: 'PKR {amount}'
	String challanAmount({required Object amount}) => 'PKR ${amount}';

	/// en: 'Not printed yet'
	String get challanNoPdf => 'Not printed yet';

	/// en: 'Open the challan for {voucher}'
	String challanOpen({required Object voucher}) => 'Open the challan for ${voucher}';

	/// en: 'challan-{voucher}.pdf'
	String challanFile({required Object voucher}) => 'challan-${voucher}.pdf';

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
	String contactLead({required Object name}) => 'Everything for the family goes to the Office of the Head of Academics: questions, meetings, a change of contact details, or anything about ${name}.';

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
	String childTitle({required Object name}) => 'About ${name}';

	/// en: 'Couldn't load {name}'s details'
	String childFailed({required Object name}) => 'Couldn\'t load ${name}\'s details';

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
	String teacherGroup({required Object section}) => '${section}';

	/// en: 'Places'
	String get crpPlaces => 'Places';
}

// Path: parent.me
class Translations$parent$me$en {
	Translations$parent$me$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About {name}'
	String about({required Object name}) => 'About ${name}';

	/// en: '{name}'
	String wardSection({required Object name}) => '${name}';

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
	Translations$teacher$today$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get title => 'Today';

	/// en: '{date} · {campus}'
	String dateLine({required Object date, required Object campus}) => '${date} · ${campus}';

	/// en: '(one) {of 1 class left} (other) {of {n} classes left}'
	String classesLeft({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'of 1 class left',
		other: 'of ${n} classes left',
	);

	/// en: 'No classes today'
	String get noClassesToday => 'No classes today';

	/// en: '(one) {{left} of 1 class left today} (other) {{left} of {n} classes left today}'
	String figureLabel({required num n, required Object left}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${left} of 1 class left today',
		other: '${left} of ${n} classes left today',
	);

	/// en: '(one) {class done today} (other) {classes done today}'
	String classesDone({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'class done today',
		other: 'classes done today',
	);

	/// en: '(one) {1 class done today} (other) {{n} classes done today}'
	String doneLabel({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 class done today',
		other: '${n} classes done today',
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
	String notSentLine({required Object classes}) => '${classes} · sent when you\'re back online';

	/// en: 'Homework to mark'
	String get toMark => 'Homework to mark';

	/// en: 'Questions about homework'
	String get questions => 'Questions about homework';

	/// en: 'Today's classes'
	String get classesTitle => 'Today\'s classes';

	/// en: 'Classes on {day}'
	String classesOn({required Object day}) => 'Classes on ${day}';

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
		other: '${n} of today\'s classes still to mark',
	);

	/// en: '(one) {1 hand-in waiting} (other) {{n} hand-ins waiting}'
	String toMarkLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 hand-in waiting',
		other: '${n} hand-ins waiting',
	);

	/// en: '(one) {1 waiting for your answer} (other) {{n} waiting for your answer}'
	String questionsLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 waiting for your answer',
		other: '${n} waiting for your answer',
	);

	/// en: '(one) {1 student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '${n} students',
	);

	/// en: 'Marks to enter'
	String get marksToEnter => 'Marks to enter';

	/// en: '(one) {1 assessment still needs marks} (other) {{n} assessments still need marks}'
	String marksToEnterLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 assessment still needs marks',
		other: '${n} assessments still need marks',
	);

	/// en: 'Marks returned'
	String get marksReturned => 'Marks returned';

	/// en: '(one) {1 section came back for correction} (other) {{n} sections came back for correction}'
	String marksReturnedLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 section came back for correction',
		other: '${n} sections came back for correction',
	);

	/// en: 'Marks not sent yet'
	String get marksNotSent => 'Marks not sent yet';

	/// en: '{sittings} · sent when you're back online'
	String marksNotSentLine({required Object sittings}) => '${sittings} · sent when you\'re back online';

	/// en: 'Meeting requests'
	String get meetings => 'Meeting requests';

	/// en: '(one) {1 waiting for your answer} (other) {{n} waiting for your answer}'
	String meetingsLine({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 waiting for your answer',
		other: '${n} waiting for your answer',
	);

	/// en: '{what} · open it to see why it wasn't taken'
	String refusedLine({required Object what}) => '${what} · open it to see why it wasn\'t taken';
}

// Path: teacher.register
class Translations$teacher$register$en {
	Translations$teacher$register$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Register'
	String get title => 'Register';

	/// en: 'Today'
	String get back => 'Today';

	/// en: '{date} · {time}'
	String caption({required Object date, required Object time}) => '${date} · ${time}';

	/// en: 'Room {room}'
	String room({required Object room}) => 'Room ${room}';

	/// en: 'present'
	String get present => 'present';

	/// en: 'of {n} on the list'
	String ofStudents({required Object n}) => 'of ${n} on the list';

	/// en: '{n} of {total} present'
	String figureLabel({required Object n, required Object total}) => '${n} of ${total} present';

	/// en: '{n} late'
	String tallyLate({required Object n}) => '${n} late';

	/// en: '{n} bunk'
	String tallyBunk({required Object n}) => '${n} bunk';

	/// en: '{n} not in college'
	String tallyAbsent({required Object n}) => '${n} not in college';

	/// en: '{n} excused'
	String tallyExcused({required Object n}) => '${n} excused';

	/// en: '{n} with staff or suspended'
	String tallyOther({required Object n}) => '${n} with staff or suspended';

	/// en: '{n} still to mark'
	String tallyToMark({required Object n}) => '${n} still to mark';

	/// en: '{n} in college, not marked present'
	String tallyWaiting({required Object n}) => '${n} in college, not marked present';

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
	String readOnlyFuture({required Object day}) => 'This class is on ${day}. A class can\'t be marked before it happens.';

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
	String gateIn({required Object time}) => 'In ${time}';

	/// en: 'No gate entry'
	String get noGate => 'No gate entry';

	/// en: '{reason}. Can't be marked into this class.'
	String lockedLine({required Object reason}) => '${reason}. Can\'t be marked into this class.';

	/// en: 'On leave'
	String get onLeave => 'On leave';

	/// en: '{label} · {from}–{to}{offCampus}, by {by}. Not in the %.'
	String exemptionLine({required Object label, required Object from, required Object to, required Object offCampus, required Object by}) => '${label} · ${from}–${to}${offCampus}, by ${by}. Not in the %.';

	/// en: ', off campus'
	String get offCampus => ', off campus';

	/// en: 'Called to {office}'
	String holdTitle({required Object office}) => 'Called to ${office}';

	/// en: 'By {by}. With staff, not in the %; can't be marked until it is lifted.'
	String holdLine({required Object by}) => 'By ${by}. With staff, not in the %; can\'t be marked until it is lifted.';

	/// en: 'Bunk flag with floor staff'
	String get bunkFlagOpen => 'Bunk flag with floor staff';

	/// en: 'Bunk explained'
	String get bunkFlagDone => 'Bunk explained';

	/// en: 'Mark for {name}'
	String markFor({required Object name}) => 'Mark for ${name}';

	/// en: 'Rest present'
	String get restPresent => 'Rest present';

	/// en: 'Send marks'
	String get save => 'Send marks';

	/// en: '(one) {Send 1 mark} (other) {Send {n} marks}'
	String saveCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Send 1 mark',
		other: 'Send ${n} marks',
	);

	/// en: 'All marks sent'
	String get nothingToSend => 'All marks sent';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Sent at {time}'
	String sent({required Object time}) => 'Sent at ${time}';

	/// en: 'Sent at {time}. {n} bunk flags went to floor staff.'
	String sentFlags({required Object time, required Object n}) => 'Sent at ${time}. ${n} bunk flags went to floor staff.';

	/// en: 'Saved on this phone. Sends when you're back online.'
	String get queued => 'Saved on this phone. Sends when you\'re back online.';

	/// en: 'Send now'
	String get queuedRetry => 'Send now';

	/// en: 'Not sent: {reason}'
	String failed({required Object reason}) => 'Not sent: ${reason}';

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
	String doorHint({required Object from, required Object to}) => 'Between ${from} and ${to}';

	/// en: 'By {to}'
	String endHint({required Object to}) => 'By ${to}';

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
		other: 'You\'ve marked ${n} students since the last send.',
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
	Translations$teacher$classes$en.internal(this._root);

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
	Translations$teacher$homework$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Homework'
	String get title => 'Homework';

	/// en: 'Set homework'
	String get setHomework => 'Set homework';

	/// en: 'Questions'
	String get questionsRow => 'Questions';

	/// en: '{n} open'
	String questionsOpen({required Object n}) => '${n} open';

	/// en: 'Waiting to be marked'
	String get toMarkSection => 'Waiting to be marked';

	/// en: 'All homework'
	String get allSection => 'All homework';

	/// en: 'You haven't set any homework this year.'
	String get none => 'You haven\'t set any homework this year.';

	/// en: 'Due {date}'
	String dueOn({required Object date}) => 'Due ${date}';

	/// en: 'No deadline'
	String get noDue => 'No deadline';

	/// en: '{n} to mark'
	String toMark({required Object n}) => '${n} to mark';

	/// en: '{n} of {total} handed in'
	String handedIn({required Object n, required Object total}) => '${n} of ${total} handed in';

	/// en: '{n} marked'
	String marked({required Object n}) => '${n} marked';

	/// en: 'Couldn't load your homework'
	String get loadFailed => 'Couldn\'t load your homework';

	/// en: 'Homework'
	String get detailTitle => 'Homework';

	/// en: 'Out of {n}'
	String maxMarks({required Object n}) => 'Out of ${n}';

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
	String submittedAt({required Object date}) => 'Handed in ${date}';

	/// en: 'Late'
	String get late => 'Late';

	/// en: '{marks}/{max}'
	String markOf({required Object marks, required Object max}) => '${marks}/${max}';

	/// en: 'Feedback given'
	String get feedbackOnly => 'Feedback given';

	/// en: 'Couldn't load this homework'
	String get detailFailed => 'Couldn\'t load this homework';

	/// en: 'Mark {name}'s work'
	String gradeTitle({required Object name}) => 'Mark ${name}\'s work';

	/// en: 'Their answer'
	String get theirAnswer => 'Their answer';

	/// en: 'Nothing written; check the files.'
	String get noAnswer => 'Nothing written; check the files.';

	/// en: 'Marks out of {max}'
	String marksLabel({required Object max}) => 'Marks out of ${max}';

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
	String marksTooHigh({required Object max}) => 'At most ${max}';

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
	Translations$teacher$queries$en.internal(this._root);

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
	String fromStudent({required Object name, required Object homework}) => '${name} · ${homework}';

	/// en: '{name} (parent) · {homework}'
	String fromGuardian({required Object name, required Object homework}) => '${name} (parent) · ${homework}';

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
	Translations$teacher$students$en.internal(this._root);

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
	String studentId({required Object id}) => 'Student ID ${id}';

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
	String overallLine({required num n, required Object percent, required Object attended}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overall ${percent}% · ${attended} of 1 class',
		other: 'Overall ${percent}% · ${attended} of ${n} classes',
	);

	/// en: '(one) {Overall · {attended} of 1 class, not counting yet} (other) {Overall · {attended} of {n} classes, not counting yet}'
	String overallNotYet({required num n, required Object attended}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Overall · ${attended} of 1 class, not counting yet',
		other: 'Overall · ${attended} of ${n} classes, not counting yet',
	);

	/// en: '{requirement}% needed in every subject'
	String required({required Object requirement}) => '${requirement}% needed in every subject';
}

// Path: teacher.me
class Translations$teacher$me$en {
	Translations$teacher$me$en.internal(this._root);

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
	Translations$teacher$sync$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 register} (other) {{n} registers}'
	String signOutRegisters({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 register',
		other: '${n} registers',
	);

	/// en: '(one) {1 sheet of marks} (other) {{n} sheets of marks}'
	String signOutSheets({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 sheet of marks',
		other: '${n} sheets of marks',
	);

	/// en: '{registers} and {sheets} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.'
	String signOutBoth({required Object registers, required Object sheets}) => '${registers} and ${sheets} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.';

	/// en: '{what} is still on this phone. Signing out deletes it. Connect to the internet and wait a moment to send it first.'
	String signOutOne({required Object what}) => '${what} is still on this phone. Signing out deletes it. Connect to the internet and wait a moment to send it first.';

	/// en: '{what} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.'
	String signOutOnePlural({required Object what}) => '${what} are still on this phone. Signing out deletes them. Connect to the internet and wait a moment to send them first.';
}

// Path: teacher.marks
class Translations$teacher$marks$en {
	Translations$teacher$marks$en.internal(this._root);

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
	String rowMeta({required Object subject, required Object kind, required Object max}) => '${subject} · ${kind} · out of ${max}';

	/// en: '{entered} of {total} in'
	String progress({required Object entered, required Object total}) => '${entered} of ${total} in';

	/// en: 'Marks due {date}'
	String dueOn({required Object date}) => 'Marks due ${date}';

	/// en: 'Marks were due {date}'
	String overdue({required Object date}) => 'Marks were due ${date}';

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
	String outOf({required Object max}) => 'out of ${max}';

	/// en: '{subject} · {kind} · {date}'
	String bandLine({required Object subject, required Object kind, required Object date}) => '${subject} · ${kind} · ${date}';

	/// en: '(one) {1 of {total} marked} (other) {{n} of {total} marked}'
	String enteredFigure({required num n, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 of ${total} marked',
		other: '${n} of ${total} marked',
	);

	/// en: 'This assessment was cancelled{reason}. It takes no marks.'
	String cancelled({required Object reason}) => 'This assessment was cancelled${reason}. It takes no marks.';

	/// en: 'All my sections'
	String get allSections => 'All my sections';

	/// en: 'Only those left'
	String get onlyLeft => 'Only those left';

	/// en: '{section}'s marks are with the Head of Academics. They can be changed if they are returned.'
	String locked({required Object section}) => '${section}\'s marks are with the Head of Academics. They can be changed if they are returned.';

	/// en: '{section}'s marks are approved. A mark now only goes up on a raise you sign on the paper (§37).'
	String approvedNote({required Object section}) => '${section}\'s marks are approved. A mark now only goes up on a raise you sign on the paper (§37).';

	/// en: 'Returned by {who}: {reason}'
	String returnedNote({required Object who, required Object reason}) => 'Returned by ${who}: ${reason}';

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
	String padFor({required Object name}) => 'Marks for ${name}';

	/// en: 'The most is {max}.'
	String aboveMax({required Object max}) => 'The most is ${max}.';

	/// en: 'Delete'
	String get keyDelete => 'Delete';

	/// en: 'Decimal point'
	String get keyPoint => 'Decimal point';

	/// en: '(one) {Send 1 mark} (other) {Send {n} marks}'
	String save({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Send 1 mark',
		other: 'Send ${n} marks',
	);

	/// en: 'Nothing new to send'
	String get saveNothing => 'Nothing new to send';

	/// en: 'Sending…'
	String get sending => 'Sending…';

	/// en: 'Saved on this phone. They go when you're back online.'
	String get queued => 'Saved on this phone. They go when you\'re back online.';

	/// en: 'The college didn't take these marks: {reason}'
	String failed({required Object reason}) => 'The college didn\'t take these marks: ${reason}';

	/// en: 'Send to the HoA'
	String get submit => 'Send to the HoA';

	/// en: '(one) {1 student in {section} has no mark yet} (other) {{n} students in {section} have no mark yet}'
	String submitLeft({required num n, required Object section}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student in ${section} has no mark yet',
		other: '${n} students in ${section} have no mark yet',
	);

	/// en: 'Send your marks first'
	String get submitUnsent => 'Send your marks first';

	/// en: '{section}'s marks are with the Head of Academics.'
	String submitted({required Object section}) => '${section}\'s marks are with the Head of Academics.';

	/// en: 'Couldn't send the section: {reason}'
	String submitFailed({required Object reason}) => 'Couldn\'t send the section: ${reason}';

	/// en: 'Send these marks?'
	String get leaveTitle => 'Send these marks?';

	/// en: '(one) {1 mark hasn't been sent yet. It stays on this phone until it is.} (other) {{n} marks haven't been sent yet. They stay on this phone until they are.}'
	String leaveMessage({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 mark hasn\'t been sent yet. It stays on this phone until it is.',
		other: '${n} marks haven\'t been sent yet. They stay on this phone until they are.',
	);

	/// en: 'Send now'
	String get leaveSend => 'Send now';

	/// en: 'Keep on this phone'
	String get leaveKeep => 'Keep on this phone';

	/// en: 'of {total} marked'
	String ofMarked({required Object total}) => 'of ${total} marked';

	/// en: 'Sent'
	String get sent => 'Sent';

	/// en: 'All marks in: send to the Head of Academics'
	String get readyToSend => 'All marks in: send to the Head of Academics';
}

// Path: teacher.quiz
class Translations$teacher$quiz$en {
	Translations$teacher$quiz$en.internal(this._root);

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
	Translations$teacher$discipline$en.internal(this._root);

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
		other: '${n} points',
	);

	/// en: 'Reported by {name}'
	String reportedBy({required Object name}) => 'Reported by ${name}';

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
	String resolvedBy({required Object name}) => 'Resolved by ${name}';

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
	Translations$teacher$changes$en.internal(this._root);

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
	String raisedOn({required Object date}) => 'Raised ${date}';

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
	String fromTo({required Object from, required Object to}) => '${from} → ${to}';

	/// en: 'Your reason'
	String get reason => 'Your reason';

	/// en: 'Withdrawn {date}'
	String withdrawn({required Object date}) => 'Withdrawn ${date}';

	/// en: 'Counselling meets the student by {date}'
	String gate1Due({required Object date}) => 'Counselling meets the student by ${date}';

	/// en: 'Appeal'
	String get appeal => 'Appeal';

	/// en: 'Appealed {date} · {outcome}'
	String appealFiled({required Object date, required Object outcome}) => 'Appealed ${date} · ${outcome}';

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
		other: 'This student takes ${n} subjects. Fewer than three needs the Dean\'s approval.',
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
	Translations$teacher$meetings$en.internal(this._root);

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
	String from({required Object name}) => 'From ${name}';

	/// en: 'Invited: {names}'
	String invited({required Object names}) => 'Invited: ${names}';

	/// en: 'Proposed for {when}'
	String proposed({required Object when}) => 'Proposed for ${when}';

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
	String respondedBy({required Object name, required Object when}) => 'Answered by ${name}, ${when}';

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
	Translations$teacher$peer$en.internal(this._root);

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
	String standing({required Object band, required Object avg, required Object att}) => '${band} · average ${avg}% · attendance ${att}%';

	/// en: 'Can't tutor: {why}'
	String blocked({required Object why}) => 'Can\'t tutor: ${why}';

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
		other: '${n} classes this week',
	);

	/// en: '(one) {1 no-show} (other) {{n} no-shows}'
	String noShows({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 no-show',
		other: '${n} no-shows',
	);

	/// en: '{subject} · {tutor} · {when}'
	String classLine({required Object subject, required Object tutor, required Object when}) => '${subject} · ${tutor} · ${when}';

	/// en: '{joined} of {capacity} joined'
	String joined({required Object joined, required Object capacity}) => '${joined} of ${capacity} joined';

	/// en: 'Next: {when}'
	String next({required Object when}) => 'Next: ${when}';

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
	Translations$teacher$exemptions$en.internal(this._root);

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
	String window({required Object date, required Object from, required Object to}) => '${date} · ${from}–${to}';

	/// en: '(one) {1 student} (other) {{n} students}'
	String students({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 student',
		other: '${n} students',
	);

	/// en: '(one) {1 back} (other) {{n} back}'
	String back({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 back',
		other: '${n} back',
	);

	/// en: 'Issued by {name}'
	String issuedBy({required Object name}) => 'Issued by ${name}';

	/// en: 'Exemption'
	String get detailTitle => 'Exemption';

	/// en: 'Came back'
	String get cameBack => 'Came back';

	/// en: 'Back {time}'
	String backAt({required Object time}) => 'Back ${time}';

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
		other: 'They miss ${n} classes.',
	);

	/// en: 'Not pulled out: {names}'
	String blocked({required Object names}) => 'Not pulled out: ${names}';

	/// en: 'Has an assessment in that window: {names}'
	String clashes({required Object names}) => 'Has an assessment in that window: ${names}';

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
	Translations$staff$me$en.internal(this._root);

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
	Translations$staff$leave$en.internal(this._root);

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
	String withdrawMessage({required Object dates}) => 'Your request for ${dates} is withdrawn before anyone decides it.';

	/// en: 'Request withdrawn'
	String get withdrawn => 'Request withdrawn';

	/// en: 'No leave balances are set up for you this year.'
	String get noBalances => 'No leave balances are set up for you this year.';

	/// en: 'left of {total}'
	String leftOf({required Object total}) => 'left of ${total}';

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
	String tooLong({required Object n}) => 'One request covers at most ${n} days.';

	/// en: 'Only for a single day.'
	String get halfDayNote => 'Only for a single day.';

	/// en: 'Reason'
	String get reason => 'Reason';

	/// en: 'What it is for'
	String get reasonHint => 'What it is for';

	/// en: 'Give a reason.'
	String get reasonRequired => 'Give a reason.';

	/// en: '(one) {{left} of {total} day left} (other) {{left} of {total} days left}'
	String leftLine({required num n, required Object left, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${left} of ${total} day left',
		other: '${left} of ${total} days left',
	);

	/// en: 'Only days you were rostered to work are charged: weekends, off-days and closures are free.'
	String get chargedNote => 'Only days you were rostered to work are charged: weekends, off-days and closures are free.';

	/// en: 'This type does not use up your quota.'
	String get notCountedNote => 'This type does not use up your quota.';

	/// en: '(one) {1 day} (other) {{shown} days}'
	String days({required num n, required Object shown}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 day',
		other: '${shown} days',
	);

	/// en: '(one) {This request covers 1 day} (other) {This request covers {shown} days}'
	String covers({required num n, required Object shown}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'This request covers 1 day',
		other: 'This request covers ${shown} days',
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
	Translations$staff$payslips$en.internal(this._root);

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
	String latest({required Object period}) => '${period}';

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
	String unpaidDays({required num n, required Object shown}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 unpaid day',
		other: '${shown} unpaid days',
	);

	/// en: '(one) {1 of {of} days paid} (other) {{shown} of {of} days paid}'
	String paidDays({required num n, required Object of, required Object shown}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 of ${of} days paid',
		other: '${shown} of ${of} days paid',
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
	Translations$staff$attendance$en.internal(this._root);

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
	String inAt({required Object time}) => 'In ${time}';

	/// en: 'Out {time}'
	String outAt({required Object time}) => 'Out ${time}';

	/// en: 'No check-out'
	String get noCheckout => 'No check-out';

	/// en: '(one) {1 minute late} (other) {{n} minutes late}'
	String lateBy({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 minute late',
		other: '${n} minutes late',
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
	Translations$staff$card$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My staff card'
	String get title => 'My staff card';

	/// en: 'Couldn't load your card'
	String get loadFailed => 'Couldn\'t load your card';

	/// en: 'Staff'
	String get staff => 'Staff';

	/// en: 'Staff {code}'
	String code({required Object code}) => 'Staff ${code}';

	/// en: 'No barcode yet. Ask the ID card office.'
	String get barcodeMissing => 'No barcode yet. Ask the ID card office.';

	/// en: 'Show this at the gate. It is kept on your phone, so it works without signal.'
	String get gateNote => 'Show this at the gate. It is kept on your phone, so it works without signal.';

	/// en: 'No photo on file. HR adds it to your record.'
	String get noPhoto => 'No photo on file. HR adds it to your record.';
}

// Path: staff.hr
class Translations$staff$hr$en {
	Translations$staff$hr$en.internal(this._root);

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
	String sentOn({required Object date}) => 'Sent ${date}';
}

// Path: staff.complaints
class Translations$staff$complaints$en {
	Translations$staff$complaints$en.internal(this._root);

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
	String from({required Object name}) => 'From ${name}';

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
	Translations$staffPortal$today$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{date} · {campus}'
	String dateLine({required Object date, required Object campus}) => '${date} · ${campus}';

	/// en: 'in college now'
	String get inNow => 'in college now';

	/// en: '(one) {of {total} student} (other) {of {total} students}'
	String ofStudents({required num n, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'of ${total} student',
		other: 'of ${total} students',
	);

	/// en: '(one) {{inNow} of 1 student is in college now} (other) {{inNow} of {n} students are in college now}'
	String figureLabel({required num n, required Object inNow}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${inNow} of 1 student is in college now',
		other: '${inNow} of ${n} students are in college now',
	);

	/// en: '(one) {decision waiting on you} (other) {decisions waiting on you}'
	String waitingFigure({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'decision waiting on you',
		other: 'decisions waiting on you',
	);

	/// en: 'Nothing is waiting on you'
	String get nothingFigure => 'Nothing is waiting on you';

	/// en: 'Counted at {time}'
	String asOf({required Object time}) => 'Counted at ${time}';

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
	String registerPercent({required Object percent}) => '${percent}% attended';

	/// en: 'No class marked yet'
	String get registerNone => 'No class marked yet';

	/// en: '(one) {{marked} of 1 class marked} (other) {{marked} of {n} classes marked}'
	String registerMarked({required num n, required Object marked}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${marked} of 1 class marked',
		other: '${marked} of ${n} classes marked',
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
	Translations$staffPortal$bucket$en.internal(this._root);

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
	Translations$staffPortal$waiting$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 leave request} (other) {{n} leave requests}'
	String leave({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 leave request',
		other: '${n} leave requests',
	);

	/// en: '(one) {1 Peer Learning tutor} (other) {{n} Peer Learning tutors}'
	String tutor({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 Peer Learning tutor',
		other: '${n} Peer Learning tutors',
	);

	/// en: '(one) {1 CRP appeal} (other) {{n} CRP appeals}'
	String crpAppeal({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 CRP appeal',
		other: '${n} CRP appeals',
	);

	/// en: '(one) {1 staff leave request} (other) {{n} staff leave requests}'
	String staffLeave({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 staff leave request',
		other: '${n} staff leave requests',
	);

	/// en: '(one) {1 offer to approve} (other) {{n} offers to approve}'
	String admOffer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 offer to approve',
		other: '${n} offers to approve',
	);

	/// en: '(one) {1 instalment plan} (other) {{n} instalment plans}'
	String admPlan({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 instalment plan',
		other: '${n} instalment plans',
	);

	/// en: '(one) {1 proposed rejection} (other) {{n} proposed rejections}'
	String admRejection({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 proposed rejection',
		other: '${n} proposed rejections',
	);

	/// en: '(one) {1 interviewer request} (other) {{n} interviewer requests}'
	String admInterviewer({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 interviewer request',
		other: '${n} interviewer requests',
	);

	/// en: '(one) {1 other request} (other) {{n} other requests}'
	String other({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 other request',
		other: '${n} other requests',
	);
}

// Path: staffPortal.board
class Translations$staffPortal$board$en {
	Translations$staffPortal$board$en.internal(this._root);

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
	String atIn({required Object time}) => 'In since ${time}';

	/// en: 'Left at {time}'
	String atOut({required Object time}) => 'Left at ${time}';

	/// en: '(one) {{total} student} (other) {{total} students}'
	String count({required num n, required Object total}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${total} student',
		other: '${total} students',
	);

	/// en: 'Couldn't load the list'
	String get loadFailed => 'Couldn\'t load the list';
}

// Path: staffPortal.approvals
class Translations$staffPortal$approvals$en {
	Translations$staffPortal$approvals$en.internal(this._root);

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
		other: '${n} days',
	);

	/// en: 'half a day'
	String get halfDay => 'half a day';

	/// en: 'Wants to tutor {subject}'
	String tutorLine({required Object subject}) => 'Wants to tutor ${subject}';

	/// en: 'Asked {when}'
	String asked({required Object when}) => 'Asked ${when}';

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
	String scholarshipLine({required Object pct}) => '${pct} in scholarships';

	/// en: 'No scholarship'
	String get noScholarshipLine => 'No scholarship';

	/// en: 'Custom plan'
	String get customPlan => 'Custom plan';
}

// Path: staffPortal.decide
class Translations$staffPortal$decide$en {
	Translations$staffPortal$decide$en.internal(this._root);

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
	String effectTutor({required Object name, required Object subject}) => '${name} can set up Peer Learning classes in ${subject}. The student is told.';

	/// en: '{name} is back in {group}, and the classes missed before the withdrawal stay missed. The family is told by email. Finance's refund to-do is not undone: tell them.'
	String effectCrp({required Object name, required Object group}) => '${name} is back in ${group}, and the classes missed before the withdrawal stay missed. The family is told by email. Finance\'s refund to-do is not undone: tell them.';

	/// en: 'These days are marked Excused for {name} and the working days come off their {type} balance. They are told.'
	String effectStaffLeave({required Object name, required Object type}) => 'These days are marked Excused for ${name} and the working days come off their ${type} balance. They are told.';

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
	String feeLine({required Object net, required Object gross}) => '${net} (from ${gross})';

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
	String effectAdmOffer({required Object name}) => 'The offer goes back to the Admission Manager, who sends it to ${name}\'s family. Until it\'s sent you can undo the approval on the web portal.';

	/// en: 'The offer stays with you, not approved and not returned. The Admission Manager sees your reason and can ask you again.'
	String get declineAdmOffer => 'The offer stays with you, not approved and not returned. The Admission Manager sees your reason and can ask you again.';

	/// en: '{name}'s amount due now is split as the plan says. The family is told.'
	String effectAdmPlan({required Object name}) => '${name}\'s amount due now is split as the plan says. The family is told.';

	/// en: 'The plan is dropped and the amount stays due at once. The family is told.'
	String get declineAdmPlan => 'The plan is dropped and the amount stays due at once. The family is told.';

	/// en: '{name}'s application is rejected and the family is sent the outcome.'
	String effectAdmRejection({required Object name}) => '${name}\'s application is rejected and the family is sent the outcome.';

	/// en: 'The rejection is overturned and the application carries on.'
	String get declineAdmRejection => 'The rejection is overturned and the application carries on.';

	/// en: '{name} can interview applicants. They are told.'
	String effectAdmInterviewer({required Object name}) => '${name} can interview applicants. They are told.';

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
	Translations$staffPortal$find$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find'
	String get title => 'Find';

	/// en: 'Name or student ID'
	String get searchHint => 'Name or student ID';

	/// en: 'Search by a student's name or student ID.'
	String get prompt => 'Search by a student\'s name or student ID.';

	/// en: 'No student matches “{query}”.'
	String noResults({required Object query}) => 'No student matches “${query}”.';

	/// en: 'Couldn't search'
	String get failed => 'Couldn\'t search';

	/// en: 'Finding students isn't part of your role.'
	String get notAllowed => 'Finding students isn\'t part of your role.';
}

// Path: staffPortal.student
class Translations$staffPortal$student$en {
	Translations$staffPortal$student$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Student'
	String get title => 'Student';

	/// en: '{id} · {status}'
	String idLine({required Object id, required Object status}) => '${id} · ${status}';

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
		other: '${n} records',
	);

	/// en: '(one) {1 still open} (other) {{n} still open}'
	String disciplineOpen({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 still open',
		other: '${n} still open',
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
	String required({required Object requirement}) => '${requirement}% needed in every subject';
}

// Path: staffPortal.me
class Translations$staffPortal$me$en {
	Translations$staffPortal$me$en.internal(this._root);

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
	Translations$form$errors$req$en.internal(this._root);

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
	Translations$form$errors$format$en.internal(this._root);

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
	Translations$student$attendance$marks$en.internal(this._root);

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
	Translations$student$attendance$filter$en.internal(this._root);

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
	Translations$student$attendance$probationStatus$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In force'
	String get active => 'In force';

	/// en: 'Release recommended'
	String get release_rec => 'Release recommended';

	/// en: 'Cleared'
	String get cleared => 'Cleared';

	/// en: 'Cleared {date}'
	String clearedOn({required Object date}) => 'Cleared ${date}';

	/// en: 'Referred to the Dean'
	String get referred => 'Referred to the Dean';
}

// Path: student.appeals.status
class Translations$student$appeals$status$en {
	Translations$student$appeals$status$en.internal(this._root);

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
	Translations$student$changes$form$en.internal(this._root);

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
	String subjectNow({required Object name, required Object section}) => '${name} (now ${section})';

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
	Translations$student$changes$state$en.internal(this._root);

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
