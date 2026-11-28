import 'dart:io';

import 'package:contacts_app/cores/colors_manager.dart';
import 'package:contacts_app/models/contact_model.dart';
import 'package:contacts_app/prefs_manager/prefs_manager.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class FloatingButtonsWidget extends StatefulWidget {
  const FloatingButtonsWidget({super.key});

  @override
  State<FloatingButtonsWidget> createState() => _FloatingButtonsWidgetState();
}

class _FloatingButtonsWidgetState extends State<FloatingButtonsWidget> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController userEmailController = TextEditingController();
  final TextEditingController userPhoneController = TextEditingController();
  String userName = "User Name";
  String userEmail = "example@email.com";
  String userPhone = "+200000000000";
  File? selectedImageFile;
  @override
  void dispose() {
    super.dispose();
    userNameController.dispose();
    userEmailController.dispose();
    userPhoneController.dispose();
  }

  Future<void> _pickImage(StateSetter setModalState) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setModalState(() {
        selectedImageFile = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: "btn_secondary",
          onPressed: () {
            final currentList = ContactModel.contactsNotifier.value;
            if (currentList.isNotEmpty) {
              final newList = List<ContactModel>.from(currentList);
              newList.removeLast();
              ContactModel.contactsNotifier.value = newList;
              PrefsManager.saveContacts(newList);
            }
          },
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          child: Icon(Icons.delete, size: 25),
        ),
        const SizedBox(height: 16),
        FloatingActionButton(
          heroTag: "btn_primary",
          onPressed: () {
            userNameController.text = "";
            userEmailController.text = "";
            userPhoneController.text = "";
            userName = "User Name";
            userEmail = "example@email.com";
            userPhone = "+200000000000";
            selectedImageFile = null;
            showModalBottomSheet(
              backgroundColor: ColorsManager.darkBlue,
              context: context,
              builder: (context) {
                return StatefulBuilder(
                  builder: (BuildContext context, StateSetter setModalState) {
                    return Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: OutlinedButton(
                                    onPressed: () => _pickImage(setModalState),
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                    ),
                                    child: selectedImageFile != null
                                        ? Image.file(
                                            selectedImageFile!,
                                            fit: BoxFit.cover,
                                          )
                                        : Lottie.asset(
                                            "assets/lottie/image_picker.json",
                                          ),
                                  ),
                                ),
                                Expanded(
                                  flex: 4,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          userName,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: ColorsManager.gold,
                                          ),
                                        ),
                                        Divider(
                                          color: ColorsManager.gold,
                                          thickness: 1,
                                        ),
                                        Text(
                                          userEmail,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: ColorsManager.gold,
                                          ),
                                        ),
                                        Divider(
                                          color: ColorsManager.gold,
                                          thickness: 1,
                                        ),
                                        Text(
                                          userPhone,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: ColorsManager.gold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 6,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                TextField(
                                  controller: userNameController,
                                  onChanged: (value) {
                                    setModalState(() {
                                      userName = value.isEmpty
                                          ? "User Name"
                                          : value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Enter User Name",
                                    hintStyle: TextStyle(
                                      color: ColorsManager.offwhite,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    focusColor: ColorsManager.offwhite,
                                  ),
                                ),
                                TextField(
                                  controller: userEmailController,
                                  onChanged: (value) {
                                    setModalState(() {
                                      userEmail = value.isEmpty
                                          ? "example@email.com"
                                          : value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Enter User Email",
                                    hintStyle: TextStyle(
                                      color: ColorsManager.offwhite,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    focusColor: ColorsManager.offwhite,
                                  ),
                                ),
                                TextField(
                                  controller: userPhoneController,
                                  onChanged: (value) {
                                    setModalState(() {
                                      userPhone = value.isEmpty
                                          ? "+200000000000"
                                          : value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Enter User Phone",
                                    hintStyle: TextStyle(
                                      color: ColorsManager.offwhite,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    focusColor: ColorsManager.offwhite,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    if (userNameController.text.isNotEmpty) {
                                      if (selectedImageFile == null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Please select a profile image"),
                                          ),
                                        );
                                        return;
                                      }
                                      final contact = ContactModel(
                                        userName: userNameController.text,
                                        userEmail: userEmailController.text.isNotEmpty
                                            ? userEmailController.text
                                            : 'example@email.com',
                                        userPhone: userPhoneController.text.isNotEmpty
                                            ? userPhoneController.text
                                            : '+200000000000',
                                        imagePath: selectedImageFile!.path,
                                      );

                                      final newList = List<ContactModel>.from(
                                        ContactModel.contactsNotifier.value,
                                      );
                                      newList.add(contact);
                                      ContactModel.contactsNotifier.value =
                                          newList;
                                      PrefsManager.saveContacts(newList);
                                      Navigator.pop(context);
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Please enter a user name"),
                                        ),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ColorsManager.gold,
                                  ),
                                  child: Text(
                                    "Enter User",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: ColorsManager.darkBlue,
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
          },
          backgroundColor: ColorsManager.gold,
          foregroundColor: ColorsManager.darkBlue,
          child: Icon(Icons.add, size: 25),
        ),
      ],
    );
  }
}
