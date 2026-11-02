import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/transaction_model.dart';
import '../models/view_state.dart';
import '../services/firestore_service.dart';

class TransactionProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();
  StreamSubscription<List<TransactionModel>>? _sub;

  ViewState state = ViewState.loading;
  List<TransactionModel> items = [];
  String? error;

  // Dipanggil setelah login, dengan uid user
  void listen(String uid) {
    _sub?.cancel();
    state = ViewState.loading;
    notifyListeners();

    _sub = _service.stream(uid).listen(
      (data) {
        // Sorting di sisi client (tanpa orderBy, tanpa index)
        data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        items = data;
        state = data.isEmpty ? ViewState.empty : ViewState.loaded;
        notifyListeners();
      },
      onError: (e) {
        error = e.toString();
        state = ViewState.error;
        notifyListeners();
      },
    );
  }

  // Dipanggil saat logout agar data user lama tidak tersisa
  void stop() {
    _sub?.cancel();
    _sub = null;
    items = [];
    state = ViewState.loading;
    notifyListeners();
  }

  Future<void> add(TransactionModel t) => _service.add(t);
  Future<void> update(String id, Map<String, dynamic> data) =>
      _service.update(id, data);
  Future<void> delete(String id) => _service.delete(id);

  @override
  void dispose() {
    _sub?.cancel(); // wajib: dispose subscription
    super.dispose();
  }
}