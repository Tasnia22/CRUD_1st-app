import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/database_helper.dart';

class ContactController extends ChangeNotifier {
  List<Contact> _contacts = [];
  String _searchQuery = "";
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  ContactController() {
    loadContacts();
  }

  Future<void> loadContacts() async {
    _isLoading = true;
    notifyListeners();
    _contacts = await DatabaseHelper.instance.getAllContacts();
    _isLoading = false;
    notifyListeners();
  }

  List<Contact> get contacts {
    if (_searchQuery.isEmpty) {
      return List.unmodifiable(_contacts);
    }
    return _contacts.where((c) {
      final query = _searchQuery.toLowerCase();
      return c.name.toLowerCase().contains(query) ||
          c.phoneNumber.contains(query) ||
          c.email.toLowerCase().contains(query);
    }).toList();
  }

  int get totalContactsCount => _contacts.length;

  int get favoritesCount => _contacts.where((c) => c.isFavorite).length;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> addContact(Contact contact) async {
    await DatabaseHelper.instance.insertContact(contact);
    await loadContacts();
  }

  Future<void> updateContact(Contact updatedContact) async {
    await DatabaseHelper.instance.updateContact(updatedContact);
    await loadContacts();
  }

  Future<void> deleteContact(String id) async {
    await DatabaseHelper.instance.deleteContact(id);
    await loadContacts();
  }

  Future<void> toggleFavorite(String id) async {
    final index = _contacts.indexWhere((c) => c.id == id);
    if (index != -1) {
      final contact = _contacts[index];
      final updated = contact.copyWith(isFavorite: !contact.isFavorite);
      await DatabaseHelper.instance.updateContact(updated);
      await loadContacts();
    }
  }
}
