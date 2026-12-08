import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/student_filter.dart';

/// The student list's search text and quick filter.
typedef StudentQuery = ({StudentFilter filter, String text});

/// Holds [StudentQuery] for the counsellor's student list.
class StudentQueryCubit extends Cubit<StudentQuery> {
  /// Starts on everyone, no search.
  StudentQueryCubit() : super((filter: StudentFilter.all, text: ''));

  /// Picks a filter.
  void pick(StudentFilter f) => emit((filter: f, text: state.text));

  /// Changes the search.
  void search(String text) => emit((filter: state.filter, text: text));
}
