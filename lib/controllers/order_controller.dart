import 'package:flutter/foundation.dart';
import 'package:teccod/exceptions/api_%20exceptions.dart';
import 'package:teccod/services/order_services.dart';
import '../models/order.dart';   


enum OrderState { initial, loading, success, error }

class OrderController extends ChangeNotifier {
  OrderState _state = OrderState.initial;
  Order? _order;
  String? _errorMessage;

  OrderState get state => _state;
  Order? get order => _order;
  String? get errorMessage => _errorMessage;

  Future<void> submitOrder({required int userId, required int serviceId}) async {
    _state = OrderState.loading;
    _order = null;
    _errorMessage = null;
    notifyListeners();

    try {
      final createdOrder = await createOrder(userId: userId, serviceId: serviceId);
      _state = OrderState.success;
      _order = createdOrder;
    } on ApiException catch (e) {
      _state = OrderState.error;
      _errorMessage = e.message;
    } catch (e) {
      _state = OrderState.error;
      _errorMessage = 'Unexpected error: $e';
    }
    notifyListeners();
  }

  void reset() {
    _state = OrderState.initial;
    _order = null;
    _errorMessage = null;
    notifyListeners();
  }
}