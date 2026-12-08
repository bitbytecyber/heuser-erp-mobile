import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// Which list the sheet shows.
enum AudienceTab {
  /// Named people, found by name.
  people,

  /// Everyone holding a role.
  roles,
}

/// Picks who an announcement goes to: people by name (for whoever may
/// look people up) and roles. Ticks add or remove; "Done" closes with the
/// audience. Reads a `LookupCubit<String, List<PersonOption>>` (the name
/// search) and a `ReadCubit<List<RoleOption>>` (the roles).
class AudienceSheet extends StatefulWidget {
  /// Creates the sheet.
  const AudienceSheet({
    required this.initial,
    required this.canFindPeople,
    super.key,
  });

  /// The audience so far.
  final Audience initial;

  /// Whether the people search is offered (`user.view`).
  final bool canFindPeople;

  @override
  State<AudienceSheet> createState() => _AudienceSheetState();
}

class _AudienceSheetState extends State<AudienceSheet> {
  late Audience _a = widget.initial;
  late AudienceTab _tab = widget.canFindPeople
      ? AudienceTab.people
      : AudienceTab.roles;
  static const _pause = Duration(milliseconds: 350);
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _search(String q) {
    _debounce?.cancel();
    _debounce = Timer(_pause, () {
      final query = q.trim();
      unawaited(
        context.read<LookupCubit<String, List<PersonOption>>>().load(
          query.length < 2 ? null : query,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).announcements;
    return HBottomSheet(
      title: t.pickTitle,
      closeLabel: Translations.of(context).common.close,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.canFindPeople) ...[
            HSegmented<AudienceTab>(
              segments: [
                HSegment(value: AudienceTab.people, label: t.tabPeople),
                HSegment(value: AudienceTab.roles, label: t.tabRoles),
              ],
              value: _tab,
              onChanged: (v) => setState(() => _tab = v),
            ),
            HSpace.gap4,
          ],
          if (_tab == AudienceTab.people)
            ..._people(context)
          else
            ..._roles(context),
          HSpace.gap4,
          HButton.filled(
            label: t.pickDone(n: _a.people.length + _a.roles.length),
            onPressed: () => Navigator.of(context).pop(_a),
          ),
        ],
      ),
    );
  }

  List<Widget> _people(BuildContext context) {
    final t = Translations.of(context);
    return [
      HTextField(
        hint: t.announcements.searchPeople,
        leadingIcon: HIcons.search,
        autofocus: true,
        onChanged: _search,
      ),
      HSpace.gap3,
      BlocBuilder<
        LookupCubit<String, List<PersonOption>>,
        ReadState<List<PersonOption>>?
      >(
        builder: (context, s) => switch (s) {
          null => HText(
            t.announcements.searchHint,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          ReadLoading() => const Center(child: HSpinner()),
          ReadFailed(:final failure) => HText(
            failureMessage(failure, t),
            tone: HTextTone.danger,
          ),
          ReadReady(:final value) when value.isEmpty => HText(
            t.announcements.nobodyFound,
            tone: HTextTone.secondary,
          ),
          ReadReady(:final value) => _checks([
            for (final p in value)
              (
                title: p.fullname.isEmpty ? p.email : p.fullname,
                sub: p.email,
                on: _a.people.containsKey(p.id),
                tap: () => setState(
                  () => _a = _a.togglePerson(
                    p.id,
                    p.fullname.isEmpty ? p.email : p.fullname,
                  ),
                ),
              ),
          ]),
        },
      ),
    ];
  }

  List<Widget> _roles(BuildContext context) {
    final t = Translations.of(context);
    return [
      HText(
        t.announcements.rolesHint,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      HSpace.gap3,
      BlocBuilder<ReadCubit<List<RoleOption>>, ReadState<List<RoleOption>>>(
        builder: (context, s) => switch (s) {
          ReadLoading() => const Center(child: HSpinner()),
          ReadFailed(:final failure) => HText(
            failureMessage(failure, t),
            tone: HTextTone.danger,
          ),
          ReadReady(:final value) => _checks([
            for (final r in value)
              (
                title: r.name.isEmpty ? r.slug : r.name,
                sub: null,
                on: _a.roles.containsKey(r.slug),
                tap: () => setState(
                  () => _a = _a.toggleRole(
                    r.slug,
                    r.name.isEmpty ? r.slug : r.name,
                  ),
                ),
              ),
          ]),
        },
      ),
    ];
  }

  Widget _checks(
    List<({String title, String? sub, bool on, VoidCallback tap})> rows,
  ) => HCard(
    elevation: HCardElevation.flat,
    padding: EdgeInsets.zero,
    clip: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, r) in rows.indexed) ...[
          if (i > 0) const HDivider(),
          HListTile(
            title: r.title,
            subtitle: r.sub,
            showChevron: false,
            trailing: r.on
                ? const HIcon(HIcons.checkCircle, tone: HTextTone.brand)
                : const HIcon(HIcons.add, tone: HTextTone.tertiary),
            onTap: r.tap,
          ),
        ],
      ],
    ),
  );
}
