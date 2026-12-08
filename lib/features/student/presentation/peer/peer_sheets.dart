import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

/// "Apply to be a Peer Learning tutor": the subject and a short note.
/// Resolves with `(course, note)`, or `null`.
abstract final class ApplySheet {
  /// Shows the sheet.
  static Future<(int, String)?> show(
    BuildContext context,
    List<NamedRef> subjects,
  ) => HBottomSheet.show<(int, String)>(
    context,
    builder: (_) => _ApplyBody(subjects: subjects),
  );
}

class _ApplyBody extends StatefulWidget {
  const _ApplyBody({required this.subjects});
  final List<NamedRef> subjects;

  @override
  State<_ApplyBody> createState() => _ApplyBodyState();
}

class _ApplyBodyState extends State<_ApplyBody> {
  final _note = TextEditingController();
  late int? _course = widget.subjects.length == 1
      ? widget.subjects.single.id
      : null;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _send() {
    final t = Translations.of(context).student.peer;
    final note = _note.text.trim();
    if (_course == null || note.isEmpty) {
      setState(() => _error = t.noteRequired);
      return;
    }
    Navigator.of(context).pop((_course!, note));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    return HBottomSheet(
      title: t.applyTitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HSelect<int>(
            label: t.subject,
            sheetTitle: t.subject,
            value: _course,
            options: [
              for (final s in widget.subjects)
                HSelectOption(value: s.id, label: s.name),
            ],
            onChanged: (v) => setState(() => _course = v),
          ),
          HSpace.gap3,
          HTextField(
            controller: _note,
            label: t.note,
            hint: t.noteHint,
            maxLines: 3,
            minLines: 2,
            maxLength: 500,
            error: _error,
          ),
          HSpace.gap3,
          HButton.filled(label: t.send, onPressed: _send),
        ],
      ),
    );
  }
}

/// Edits a class: title, places and room. Resolves with only what changed
/// as `(title, capacity, room)`, or `null`.
abstract final class EditClassSheet {
  /// Shows the sheet.
  static Future<(String?, int?, int?)?> show(
    BuildContext context,
    PeerClassRow row,
    List<RoomOption> rooms,
  ) => HBottomSheet.show<(String?, int?, int?)>(
    context,
    builder: (_) => _EditBody(row: row, rooms: rooms),
  );
}

class _EditBody extends StatefulWidget {
  const _EditBody({required this.row, required this.rooms});
  final PeerClassRow row;
  final List<RoomOption> rooms;

  @override
  State<_EditBody> createState() => _EditBodyState();
}

class _EditBodyState extends State<_EditBody> {
  late final _title = TextEditingController(text: widget.row.title);
  late final _capacity = TextEditingController(text: '${widget.row.capacity}');
  late int? _room = widget.row.roomId;

  @override
  void dispose() {
    _title.dispose();
    _capacity.dispose();
    super.dispose();
  }

  void _save() {
    final r = widget.row;
    final title = _title.text.trim();
    final capacity = int.tryParse(_capacity.text.trim());
    Navigator.of(context).pop((
      title.isNotEmpty && title != r.title ? title : null,
      capacity != null && capacity != r.capacity ? capacity : null,
      _room != null && _room != r.roomId ? _room : null,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    return HBottomSheet(
      title: t.editTitle(title: widget.row.title),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HTextField(controller: _title, label: t.classTitle, maxLength: 120),
          HSpace.gap3,
          HTextField(
            controller: _capacity,
            label: t.capacity,
            keyboardType: TextInputType.number,
          ),
          HSpace.gap3,
          HSelect<int>(
            label: t.room,
            sheetTitle: t.room,
            value: _room,
            options: [
              for (final r in widget.rooms)
                HSelectOption(
                  value: r.id,
                  label: r.capacity == null
                      ? r.name
                      : t.roomSeats(room: r.name, n: '${r.capacity}'),
                ),
            ],
            onChanged: (v) => setState(() => _room = v),
          ),
          HSpace.gap3,
          HButton.filled(label: t.save, onPressed: _save),
        ],
      ),
    );
  }
}
