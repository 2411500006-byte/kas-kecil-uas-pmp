//import '../models/view_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String id, title, type, uid;
  final double amount;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.uid,
    required this.createdAt,
  });

  factory TransactionModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data()!;
    return TransactionModel(
      id: d.id,
      title: m['title'],
      amount: (m['amount'] as num).toDouble(),
      type: m['type'],
      uid: m['uid'],
      createdAt: (m['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'amount': amount,
        'type': type,
        'uid': uid,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}