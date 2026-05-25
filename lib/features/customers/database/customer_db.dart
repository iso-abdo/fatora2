// Note: This is a skeleton for a local database helper for customers.
// To implement a real database, add a dependency like `sqflite` and
// implement the methods below accordingly.

import 'dart:async';

class CustomerDatabase {
  CustomerDatabase._privateConstructor();
  static final CustomerDatabase instance = CustomerDatabase._privateConstructor();

  // Example method signatures to implement with a real DB (sqflite, sembast, etc.)

  Future<void> init() async {
    // initialize DB connection
    // e.g., openDatabase(path, onCreate: _onCreate, version: 1);
  }

  Future<void> close() async {
    // close DB connection
  }

  Future<int> insertCustomer(Map<String, dynamic> row) async {
    // return id
    throw UnimplementedError('Implement insertCustomer using your DB of choice');
  }

  Future<List<Map<String, dynamic>>> queryAllCustomers() async {
    throw UnimplementedError('Implement queryAllCustomers');
  }

  Future<int> updateCustomer(Map<String, dynamic> row) async {
    throw UnimplementedError('Implement updateCustomer');
  }

  Future<int> deleteCustomer(int id) async {
    throw UnimplementedError('Implement deleteCustomer');
  }
}

