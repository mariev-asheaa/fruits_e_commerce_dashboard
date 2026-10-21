import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/widgets/OrdersViewBodyBuilder.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/widgets/update_order_builder.dart';

import '../../../core/services/get_it_service.dart';
import '../domain/repos/orders_repo.dart';
import 'cubits/fetch_orders/fetch_orders_cubit.dart';
import 'cubits/update_order/update_order_cubit.dart';


class OrdersView extends StatelessWidget {
  const OrdersView({super.key});
  static const routeName = 'orders';
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchOrdersCubit(
            getIt.get<OrdersRepo>(),
          ),
        ),
        BlocProvider(
          create: (context) => UpdateOrderCubit(
            getIt.get<OrdersRepo>(),
          ),
        )
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Orders'),
        ),
        body: const UpdateOrderBuilder(
          child: OrdersViewBodyBuilder(),
        ),
      ),
    );
  }
}