import 'package:flutter/material.dart';
import 'package:fatora2/features/customers/models/customer.dart';

class CustomerTile extends StatelessWidget {
  final Customer customer;
  final VoidCallback? onTap;

  const CustomerTile({super.key, required this.customer, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(customer.name.isNotEmpty ? customer.name[0] : '?')),
      title: Text(customer.name),
      subtitle: Text(customer.phone),
      onTap: onTap,
    );
  }
}

