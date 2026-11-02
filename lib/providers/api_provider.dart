import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/view_state.dart';
import '../services/api_service.dart';

class ApiProvider extends ChangeNotifier {
  final ApiService _service = ApiService();

  ViewState state = ViewState.loading;
  List<ProductModel> products = [];
  String? error;

  Future<void> fetchProducts() async {
    state = ViewState.loading;
    error = null;
    notifyListeners();
    try {
      products = await _service.getProducts();
      state = products.isEmpty ? ViewState.empty : ViewState.loaded;
    } catch (e) {
      error = e.toString();
      state = ViewState.error;
    }
    notifyListeners();
  }
}
