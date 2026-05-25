import 'dart:async';

import 'package:fatora2/features/customers/models/customer.dart';

/// A simple in-memory service for customers. Replace or extend with real
/// networking or database-backed implementation later.
class CustomerService {
  CustomerService._privateConstructor();
  static final CustomerService instance = CustomerService._privateConstructor();

  final List<Customer> _store = [
    Customer(id: 1, name: 'Alice', phone: '+966500000001'),
    Customer(id: 2, name: 'Bob', phone: '+966500000002'),
  ];

  Future<List<Customer>> getAll() async {
    // simulate latency
    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_store);
  }

  Future<Customer> add(Customer c) async {
    final newId = (_store.isEmpty ? 1 : (_store.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1));
    final toAdd = Customer(id: newId, name: c.name, phone: c.phone);
    _store.add(toAdd);
    return toAdd;
  }

  Future<bool> delete(int id) async {
    final initialLength = _store.length;
    _store.removeWhere((c) => c.id == id);
    return _store.length != initialLength;
  }

  Future<Customer?> getById(int id) async {
    final idx = _store.indexWhere((c) => c.id == id);
    if (idx == -1) return null;
    return _store[idx];
  }

  Future<List<Customer>> search(String q) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final lowered = q.toLowerCase();
    return _store.where((c) => c.name.toLowerCase().contains(lowered) || c.phone.contains(q)).toList();
  }
}

