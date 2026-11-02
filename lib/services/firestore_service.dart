import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaction_model.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('transactions');

  // READ (Stream): data otomatis update setiap ada perubahan
  Stream<List<TransactionModel>> stream(String uid) => _col
      .where('uid', isEqualTo: uid)
      .snapshots()
      .map((s) => s.docs.map(TransactionModel.fromDoc).toList());

  // CREATE
  Future<void> add(TransactionModel t) => _col.add(t.toMap());

  // UPDATE
  Future<void> update(String id, Map<String, dynamic> data) =>
      _col.doc(id).update(data);

  // DELETE
  Future<void> delete(String id) => _col.doc(id).delete();
}