import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_band.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_row.dart';

/// The register's layout under a skeleton until the first copy arrives:
/// the band and four rows of marks, the same sizes as the real ones.
class RegisterSkeleton extends StatelessWidget {
  /// Creates the skeleton.
  const RegisterSkeleton({super.key});

  static final _register = SessionRegister(
    session: const OpsSession(
      id: 0,
      groupName: 'A2 SUB · G1',
      startsAt: '08:00:00',
      endsAt: '09:00:00',
      room: 'R100',
      kind: 'Theory',
    ),
    date: '2026-01-01',
    yourRole: 'marker',
    students: [
      for (var i = 0; i < 4; i++)
        const RegisterStudent(
          student: 0,
          stdId: '2026000000',
          fullName: 'Student name',
          defaultState: MarkState.bunk,
          gateIn: '07:40:00',
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return HSkeleton(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RegisterBand(
            register: _register,
            tally: tallyOf(_register, initialDraft(_register)),
            backLabel: '',
          ),
          Padding(
            padding: const EdgeInsets.all(HSpace.gutter),
            child: HCard(
              elevation: HCardElevation.flat,
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final (i, s) in _register.students.indexed)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        border: i == 0
                            ? null
                            : Border(top: BorderSide(color: c.divider)),
                      ),
                      child: RegisterRow(
                        row: s,
                        register: _register,
                        mark: MarkState.bunk,
                        onMark: null,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
