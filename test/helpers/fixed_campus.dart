import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';

/// A [CampusSource] that answers [result] for everyone.
class FixedCampus implements CampusSource {
  /// Creates the source.
  FixedCampus(this.result);

  /// The answer.
  final Result<int> result;

  @override
  Future<Result<int>> campus({required int userId}) async => result;
}
