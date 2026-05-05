import 'package:cloud_firestore/cloud_firestore.dart';

class LabLoanModel {
  final int? id;
  final String studentName;
  final String itemName;
  final String status; // pendiente o devuelto
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool pendingSync;

  const LabLoanModel({
    this.id,
    required this.studentName,
    required this.itemName,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.pendingSync,
  });

  LabLoanModel copyWith({
    int? id,
    String? studentName,
    String? itemName,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? pendingSync,
  }) {
    return LabLoanModel(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      itemName: itemName ?? this.itemName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pendingSync: pendingSync ?? this.pendingSync,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'studentName': studentName,
      'itemName': itemName,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'pendingSync': pendingSync,
    };
  }

  factory LabLoanModel.fromFirestore(
    Map<String, dynamic> map, {
    required int id,
  }) {
    DateTime parseDate(dynamic value) {
      if (value is Timestamp) return value.toDate();
      if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
      return DateTime.now();
    }

    return LabLoanModel(
      id: id,
      studentName: map['studentName'] as String? ?? '',
      itemName: map['itemName'] as String? ?? '',
      status: map['status'] as String? ?? 'pendiente',
      createdAt: parseDate(map['createdAt']),
      updatedAt: parseDate(map['updatedAt']),
      pendingSync: map['pendingSync'] as bool? ?? false,
    );
  }
}