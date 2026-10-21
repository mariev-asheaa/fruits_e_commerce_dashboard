import 'package:flutter/widgets.dart';

import '../../domain/entities/order_entity.dart';
import 'order_item.dart';

class OrdersItemsListView extends StatelessWidget {
  const OrdersItemsListView({super.key, required this.orderModels});

  final List<OrderEntity> orderModels;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: orderModels.length,
      itemBuilder: (context, index) {
        return OrderItemWidget(orderEntity: orderModels[index]);
      },
    );
  }
}