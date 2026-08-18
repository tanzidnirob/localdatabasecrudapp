import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/contact.dart';

class EditContactScreen
    extends StatefulWidget {
  final Contact contact;

  const EditContactScreen({
    super.key,
    required this.contact,
  });

  @override
  State<EditContactScreen> createState() =>
      _EditContactScreenState();
}

class _EditContactScreenState
    extends State<EditContactScreen> {
  final formKey =
  GlobalKey<FormState>();

  late TextEditingController
  nameController;

  late TextEditingController
  phoneController;

  late TextEditingController
  emailController;

  late TextEditingController
  addressController;

  bool isUpdating = false;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
          text: widget.contact.name,
        );

    phoneController =
        TextEditingController(
          text: widget.contact.phone,
        );

    emailController =
        TextEditingController(
          text: widget.contact.email,
        );

    addressController =
        TextEditingController(
          text: widget.contact.address,
        );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();

    super.dispose();
  }

  // =========================================================
  // UPDATE CONTACT
  // =========================================================

  Future<void> updateContact() async {
    if (!formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      isUpdating = true;
    });

    final updatedContact = Contact(
      id: widget.contact.id,

      name:
      nameController.text.trim(),

      phone:
      phoneController.text.trim(),

      email:
      emailController.text.trim(),

      address:
      addressController.text.trim(),

      isFavorite:
      widget.contact.isFavorite,
    );

    await DatabaseHelper.instance
        .updateContact(
      updatedContact,
    );

    if (!mounted) return;

    Navigator.pop(
      context,
      true,
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text('Edit Contact'),
      ),

      body: Form(
        key: formKey,

        child: ListView(
          padding:
          const EdgeInsets.all(20),

          children: [
            // =================================================
            // AVATAR
            // =================================================

            Center(
              child: CircleAvatar(
                radius: 45,

                backgroundColor:
                Colors.indigo.shade100,

                child: Text(
                  widget.contact.name
                      .isNotEmpty
                      ? widget.contact.name[0]
                      .toUpperCase()
                      : '?',

                  style: TextStyle(
                    fontSize: 32,

                    fontWeight:
                    FontWeight.bold,

                    color:
                    Colors.indigo.shade700,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // NAME
            // =================================================

            TextFormField(
              controller:
              nameController,

              decoration:
              const InputDecoration(
                labelText: 'Name',

                prefixIcon:
                Icon(Icons.person),
              ),

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Please enter name';
                }

                return null;
              },
            ),

            const SizedBox(
              height: 15,
            ),

            // =================================================
            // PHONE
            // =================================================

            TextFormField(
              controller:
              phoneController,

              keyboardType:
              TextInputType.phone,

              decoration:
              const InputDecoration(
                labelText:
                'Phone Number',

                prefixIcon:
                Icon(Icons.phone),
              ),

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Please enter phone number';
                }

                return null;
              },
            ),

            const SizedBox(
              height: 15,
            ),

            // =================================================
            // EMAIL
            // =================================================

            TextFormField(
              controller:
              emailController,

              keyboardType:
              TextInputType.emailAddress,

              decoration:
              const InputDecoration(
                labelText: 'Email',

                prefixIcon:
                Icon(Icons.email),
              ),

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Please enter email';
                }

                if (!value.contains('@')) {
                  return 'Enter a valid email';
                }

                return null;
              },
            ),

            const SizedBox(
              height: 15,
            ),

            // =================================================
            // ADDRESS
            // =================================================

            TextFormField(
              controller:
              addressController,

              maxLines: 3,

              decoration:
              const InputDecoration(
                labelText: 'Address',

                prefixIcon:
                Icon(Icons.location_on),

                alignLabelWithHint: true,
              ),

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Please enter address';
                }

                return null;
              },
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // UPDATE BUTTON
            // =================================================

            SizedBox(
              height: 52,

              child: FilledButton.icon(
                onPressed:
                isUpdating
                    ? null
                    : updateContact,

                icon: isUpdating
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child:
                  CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Icon(
                  Icons.update,
                ),

                label: Text(
                  isUpdating
                      ? 'Updating...'
                      : 'Update Contact',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}