import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_library.freezed.dart';
part 'student_library.g.dart';

/// `GET library/my-loans/` (`dashboard/services/student/library.py`): the
/// books the student has out, soonest due first, with how many are past
/// due, unpaid fines and the last few returned. Gated by the `portal`
/// switch (and shown only while `library` is on).
@freezed
abstract class LibraryLoans with _$LibraryLoans {
  /// Creates the payload.
  const factory LibraryLoans({
    @Default(0) int count,
    @Default(<LibraryLoan>[]) List<LibraryLoan> items,
    @JsonKey(name: 'total_overdue') @Default(0) int totalOverdue,

    /// Fines not yet settled with finance, as a decimal string (`"40.00"`).
    @JsonKey(name: 'unpaid_fines') @Default('0.00') String unpaidFines,
    @Default(<LibraryLoan>[]) List<LibraryLoan> history,
  }) = _LibraryLoans;

  /// From JSON.
  factory LibraryLoans.fromJson(Map<String, dynamic> json) =>
      _$LibraryLoansFromJson(json);
}

/// A loan: on loan now (`issued` / `overdue`), or returned (in history).
@freezed
abstract class LibraryLoan with _$LibraryLoan {
  /// Creates the row.
  const factory LibraryLoan({
    @JsonKey(name: 'due_date') required String dueDate,
    @Default('') String title,
    @Default('') String author,
    @JsonKey(name: 'issue_date') String? issueDate,
    @JsonKey(name: 'return_date') String? returnDate,
    @Default('issued') String status,
    @JsonKey(name: 'is_overdue') @Default(false) bool isOverdue,
    @JsonKey(name: 'returned_late') @Default(false) bool returnedLate,
    @JsonKey(name: 'fine_amount') @Default('0.00') String fineAmount,
    @JsonKey(name: 'fine_paid') @Default(false) bool finePaid,
  }) = _LibraryLoan;

  /// From JSON.
  factory LibraryLoan.fromJson(Map<String, dynamic> json) =>
      _$LibraryLoanFromJson(json);
}

/// `GET library/catalog/?search=&limit=&offset=`: a page of the campus
/// catalogue, by title.
@freezed
abstract class CatalogPage with _$CatalogPage {
  /// Creates the page.
  const factory CatalogPage({
    @Default(0) int count,
    @Default(<CatalogBook>[]) List<CatalogBook> items,
  }) = _CatalogPage;

  /// From JSON.
  factory CatalogPage.fromJson(Map<String, dynamic> json) =>
      _$CatalogPageFromJson(json);
}

/// A title in the catalogue with how many copies are on the shelf.
@freezed
abstract class CatalogBook with _$CatalogBook {
  /// Creates the row.
  const factory CatalogBook({
    required int id,
    @Default('') String title,
    @Default('') String author,
    @JsonKey(name: 'classification_no') @Default('') String classificationNo,
    @JsonKey(name: 'accession_no') @Default('') String accessionNo,
    @Default(0) int available,
    @JsonKey(name: 'total_stock') @Default(0) int totalStock,
  }) = _CatalogBook;

  /// From JSON.
  factory CatalogBook.fromJson(Map<String, dynamic> json) =>
      _$CatalogBookFromJson(json);
}
