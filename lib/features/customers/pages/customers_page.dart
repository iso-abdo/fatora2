import 'package:flutter/material.dart';
import 'package:fatora2/features/customers/models/customer.dart';
import 'package:fatora2/features/customers/services/customer_service.dart';
import 'package:fatora2/features/customers/widgets/customer_tile.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  final _service = CustomerService.instance;
  late Future<List<Customer>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getAll();
  }

  Future<void> _refresh() async {
    setState(() => _future = _service.getAll());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      body: FutureBuilder<List<Customer>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [Center(child: Padding(padding: EdgeInsets.all(24), child: Text('No customers')))],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, idx) {
                final c = items[idx];
                return CustomerTile(
                  customer: c,
                  onTap: () {
                    // placeholder: tap action
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Tapped ${c.name}')));
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final added = await _service.add(Customer(name: 'New Customer', phone: '+9665XXXXXXX'));
          // refresh
          await _refresh();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added ${added.name}')));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

