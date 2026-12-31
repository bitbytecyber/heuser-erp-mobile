import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/cubit/auth_action_cubit.dart';

/// Shared frame for the auth pages: native nav bar (back, or Cancel when
/// presented as a sheet), display title, body copy,
/// staggered content, a pinned primary action, and the failure toast wiring
/// for `AuthActionCubit` (validation messages are shown inline by the page;
/// everything else toasts).
class AuthScaffold extends StatelessWidget {
  /// Creates the frame.
  const AuthScaffold({
    required this.title,
    required this.fields,
    this.body,
    this.bottom,
    this.showBack = true,
    this.icon,
    this.onFailure,
    this.asSheet = false,
    super.key,
  });

  /// Display title.
  final String title;

  /// Supporting copy under the title.
  final String? body;

  /// Form content.
  final List<Widget> fields;

  /// Pinned bottom action(s).
  final Widget? bottom;

  /// Show the back button.
  final bool showBack;

  /// Optional glyph above the title.
  final IconData? icon;

  /// Called for failures that are not plain validation (page decides).
  final void Function(Failure failure)? onFailure;

  /// Presented as a page sheet: a Cancel action replaces the back button.
  final bool asSheet;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocListener<AuthActionCubit, AuthActionState>(
      listenWhen: (_, s) => s is AuthActionFailed,
      listener: (context, state) {
        final f = (state as AuthActionFailed).failure;
        if (onFailure != null) {
          onFailure!(f);
          return;
        }
        if (f is Validation && f.fieldErrors.isNotEmpty) return;
        final msg = failureMessage(f, t);
        if (msg.isNotEmpty) HToast.error(context, msg);
      },
      child: HScaffold(
        appBar: HAppBar(
          showBack: !asSheet && showBack,
          backLabel: t.common.back,
          leading: asSheet
              ? HButton.ghost(
                  label: t.common.cancel,
                  size: HButtonSize.sm,
                  onPressed: () => Navigator.of(context).maybePop(),
                )
              : null,
        ),
        body: ListView(
          // Inside a page sheet, scrolling past the top drags the sheet down.
          controller: HSheetScope.scrollControllerOf(context),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x2,
            HSpace.gutter,
            HSpace.x6,
          ),
          children: [
            // The college logo, centred on every auth page: the colour
            // lockup on a light surface, the white lockup on a dark one.
            Align(
              child: Builder(
                builder: (context) => Semantics(
                  label: 'Heuser College',
                  image: true,
                  child: ExcludeSemantics(
                    child: Image.asset(
                      context.h.colors.brightness == Brightness.dark
                          ? 'assets/brand/logo-white-lockup.png'
                          : 'assets/brand/logo-colour.png',
                      package: 'heuser_ds',
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
            HSpace.gap4,
            if (icon != null) ...[
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Builder(
                  builder: (context) => Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: context.h.colors.brandSoft,
                      borderRadius: HRadius.mdAll,
                    ),
                    child: Center(
                      child: HIcon(
                        icon!,
                        size: HIconSize.lg,
                        tone: HTextTone.brandStrong,
                      ),
                    ),
                  ),
                ),
              ),
              HSpace.gap4,
            ],
            // Multi-line display title in the brand face (auth titles are
            // sentences, too long for a one-line large nav title).
            HText(title, style: HTextStyle.displaySm),
            if (body != null) ...[
              HSpace.gap2,
              HText(body!, style: HTextStyle.bodyLg, tone: HTextTone.secondary),
            ],
            HSpace.gap6,
            ...fields,
          ].hStaggered(context),
        ),
        bottomBar: bottom == null
            ? null
            : Padding(
                padding: const EdgeInsets.fromLTRB(
                  HSpace.gutter,
                  HSpace.x2,
                  HSpace.gutter,
                  HSpace.x3,
                ),
                child: bottom,
              ),
      ),
    );
  }
}

/// Whether the cubit is busy (for button loading states).
extension AuthActionX on AuthActionState {
  /// Busy.
  bool get isBusy => this is AuthActionBusy;

  /// The failure, if any.
  Failure? get failureOrNull =>
      this is AuthActionFailed ? (this as AuthActionFailed).failure : null;
}
