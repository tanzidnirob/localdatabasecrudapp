import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/contact.dart';

class AddContactScreen
    extends StatefulWidget {
  const AddContactScreen({
    super.key,
  });

  @override
  State<AddContactScreen> createState() =>
      _AddContactScreenState();
}

class _AddContactScreenState
    extends State<AddContactScreen> {
  final formKey =
  GlobalKey<FormState>();

  final nameController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final addressController =
  TextEditingController();

  bool isSaving = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();

    super.dispose();
  }

  // =========================================================
  // SAVE CONTACT
  // =========================================================

  Future<void> saveContact() async {
    if (!formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    final contact = Contact(
      name:
      nameController.text.trim(),

      phone:
      phoneController.text.trim(),

      email:
      emailController.text.trim(),

      address:
      addressController.text.trim(),
    );

    await DatabaseHelper.instance
        .insertContact(contact);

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
        const Text('Add Contact'),
      ),

      body: Form(
        key: formKey,

        child: ListView(
          padding:
          const EdgeInsets.all(20),

          children: [
            // =================================================
            // ICON
            // =================================================

            Center(
              child: CircleAvatar(
                radius: 45,

                backgroundColor:
                Colors.indigo.shade100,

                child: Icon(
                  Icons.person_add,

                  size: 45,

                  color:
                  Colors.indigo.shade700,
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

              textCapitalization:
              TextCapitalization.words,

              decoration:
              const InputDecoration(
                labelText: 'Name',

                hintText:
                'Enter contact name',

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

                hintText:
                'Enter phone number',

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

                hintText:
                'Enter email address',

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

                hintText:
                'Enter address',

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
            // SAVE BUTTON
            // =================================================

            SizedBox(
              height: 52,

              child: FilledButton.icon(
                onPressed:
                isSaving
                    ? null
                    : saveContact,

                icon: isSaving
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
                  Icons.save,
                ),

                label: Text(
                  isSaving
                      ? 'Saving...'
                      : 'Save Contact',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}