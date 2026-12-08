// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_library.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryLoans _$LibraryLoansFromJson(Map<String, dynamic> json) =>
    _LibraryLoans(
      count: (json['count'] as num?)?.toInt() ?? 0,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => LibraryLoan.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LibraryLoan>[],
      totalOverdue: (json['total_overdue'] as num?)?.toInt() ?? 0,
      unpaidFines: json['unpaid_fines'] as String? ?? '0.00',
      history:
          (json['history'] as List<dynamic>?)
              ?.map((e) => LibraryLoan.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LibraryLoan>[],
    );

Map<String, dynamic> _$LibraryLoansToJson(_LibraryLoans instance) =>
    <String, dynamic>{
      'count': instance.count,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total_overdue': instance.totalOverdue,
      'unpaid_fines': instance.unpaidFines,
      'history': instance.history.map((e) => e.toJson()).toList(),
    };

_LibraryLoan _$LibraryLoanFromJson(Map<String, dynamic> json) => _LibraryLoan(
  dueDate: json['due_date'] as String,
  title: json['title'] as String? ?? '',
  author: json['author'] as String? ?? '',
  issueDate: json['issue_date'] as String?,
  returnDate: json['return_date'] as String?,
  status: json['status'] as String? ?? 'issued',
  isOverdue: json['is_overdue'] as bool? ?? false,
  returnedLate: json['returned_late'] as bool? ?? false,
  fineAmount: json['fine_amount'] as String? ?? '0.00',
  finePaid: json['fine_paid'] as bool? ?? false,
);

Map<String, dynamic> _$LibraryLoanToJson(_LibraryLoan instance) =>
    <String, dynamic>{
      'due_date': instance.dueDate,
      'title': instance.title,
      'author': instance.author,
      'issue_date': instance.issueDate,
      'return_date': instance.returnDate,
      'status': instance.status,
      'is_overdue': instance.isOverdue,
      'returned_late': instance.returnedLate,
      'fine_amount': instance.fineAmount,
      'fine_paid': instance.finePaid,
    };

_CatalogPage _$CatalogPageFromJson(Map<String, dynamic> json) => _CatalogPage(
  count: (json['count'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => CatalogBook.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogBook>[],
);

Map<String, dynamic> _$CatalogPageToJson(_CatalogPage instance) =>
    <String, dynamic>{
      'count': instance.count,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_CatalogBook _$CatalogBookFromJson(Map<String, dynamic> json) => _CatalogBook(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  author: json['author'] as String? ?? '',
  classificationNo: json['classification_no'] as String? ?? '',
  accessionNo: json['accession_no'] as String? ?? '',
  available: (json['available'] as num?)?.toInt() ?? 0,
  totalStock: (json['total_stock'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CatalogBookToJson(_CatalogBook instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author': instance.author,
      'classification_no': instance.classificationNo,
      'accession_no': instance.accessionNo,
      'available': instance.available,
      'total_stock': instance.totalStock,
    };
