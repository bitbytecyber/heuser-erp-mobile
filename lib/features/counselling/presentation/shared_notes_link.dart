import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// Me, for staff outside counselling: "Shared with me", only while a
/// counsellor's note is shared with them. Reads `ReadCubit<SharedNotes>`.
class SharedNotesLink extends StatelessWidget {
  /// Creates the row.
  const SharedNotesLink({required this.onOpen, super.key});

  /// Opens the shared notes.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    return BlocBuilder<ReadCubit<SharedNotes>, ReadState<SharedNotes>>(
      builder: (context, s) => switch (s) {
        ReadReady(:final value) when value.sessions.isNotEmpty => HListSection(
          header: t.meSection,
          children: [
            HListTile(
              icon: HIcons.share,
              tone: HTone.info,
              title: t.sharedRow,
              onTap: onOpen,
            ),
          ],
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
