import 'dart:convert';

import 'package:contacts_app/models/contact_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static const String _key = 'contacts_list';
  static Future<void> saveContacts(List<ContactModel> contacts) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList = contacts
        .map((contact) => jsonEncode(contact.toJson()))
        .toList();
    await prefs.setStringList(_key, jsonList);
  }

  static Future<void> loadContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_key);

    if (jsonList != null) {
      ContactModel.contactsNotifier.value = jsonList
          .map((item) => ContactModel.fromJson(jsonDecode(item)))
          .toList();
    }
  }
}
