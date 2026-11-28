import 'dart:io';

import 'package:contacts_app/cores/assets_manager.dart';
import 'package:contacts_app/cores/colors_manager.dart';
import 'package:contacts_app/models/contact_model.dart';
import 'package:contacts_app/prefs_manager/prefs_manager.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ContactWidget extends StatefulWidget {
  const ContactWidget({super.key});

  @override
  State<ContactWidget> createState() => _ContactWidgetState();
}

class _ContactWidgetState extends State<ContactWidget> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ContactModel>>(
      valueListenable: ContactModel.contactsNotifier,
      builder: (context, contacts, _) {
        return contacts.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(
                      AssetsManager.lottieImage,
                      fit: BoxFit.contain,
                    ),
                    Text(
                      "There is No Contacts Added Here",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.gold,
                      ),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 25,
                  childAspectRatio: 0.66,
                ),
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: ColorsManager.gold,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(16),
                              topLeft: Radius.circular(16),
                            ),
                            child: Stack(
                              alignment: Alignment.bottomLeft,
                              children: [
                                Positioned.fill(
                                  child: contacts[index].imagePath.isNotEmpty &&
                                          File(contacts[index].imagePath).existsSync()
                                      ? Image.file(
                                          File(contacts[index].imagePath),
                                          fit: BoxFit.cover,
                                        )
                                      : Image.asset(
                                          AssetsManager.user1,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(left: 7, bottom: 8),
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: ColorsManager.gold,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    contacts[index].userName,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                spacing: 8,
                                children: [
                                  Icon(Icons.email),
                                  Expanded(
                                    child: Text(
                                      contacts[index].userEmail,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                spacing: 8,
                                children: [
                                  Icon(Icons.phone_in_talk),
                                  Text(
                                    contacts[index].userPhone,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              FilledButton.icon(
                                onPressed: () {
                                  final newList = List<ContactModel>.from(
                                    ContactModel.contactsNotifier.value,
                                  );
                                  newList.removeAt(index);
                                  ContactModel.contactsNotifier.value = newList;
                                  PrefsManager.saveContacts(newList);
                                },
                                icon: Icon(Icons.delete),
                                label: Text("Delete"),
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
      },
    );
  }
}
