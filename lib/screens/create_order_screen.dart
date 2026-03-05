import 'package:flutter/material.dart';
import 'package:teccod/controllers/order_controller.dart';

class CreateOrderScreen extends StatefulWidget {
  @override
  _CreateOrderScreenState createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final OrderController _controller = OrderController();
  final int _userId = 123;
  final int _serviceId = 456;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_update);
  }

  @override
  void dispose() {
    _controller.removeListener(_update);
    _controller.dispose();
    super.dispose();
  }

  void _update() {
    setState(() {});
  }

  void _createOrder() {
    _controller.submitOrder(userId: _userId, serviceId: _serviceId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_controller.state == OrderState.loading)
              CircularProgressIndicator()
            else if (_controller.state == OrderState.success)
              _buildSuccess()
            else if (_controller.state == OrderState.error)
              _buildError()
            else
              _buildInitial(),
          ],
        ),
      ),
    );
  }

  Widget _buildInitial() {
    return ElevatedButton(
      onPressed: _createOrder,
      child: Text('Create Order'),
    );
  }

  Widget _buildSuccess() {
    final order = _controller.order!;
    return Column(
      children: [
        Text('Order created successfully!'),
        Text('Order ID: ${order.orderId}'),
        Text('Status: ${order.status}'),
        if (order.paymentUrl != null)
          Text('Payment URL: ${order.paymentUrl}'),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            _controller.reset();
            setState(() {}); 
          },
          child: Text('Create another order'),
        ),
      ],
    );
  }

  Widget _buildError() {
    return Column(
      children: [
        Text('Error: ${_controller.errorMessage}'),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: _createOrder,
          child: Text('Try Again'),
        ),
      ],
    );
  }
}