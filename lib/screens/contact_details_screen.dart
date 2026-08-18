import 'package:flutter/material.dart';

import '../models/contact.dart';

class ContactDetailsScreen
    extends StatelessWidget {
  final Contact contact;

  const ContactDetailsScreen({
    super.key,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    final firstLetter =
    contact.name.isNotEmpty
        ? contact.name[0]
        .toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(
        title:
        const Text('Contact Details'),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [
            // =================================================
            // PROFILE IMAGE
            // =================================================

            CircleAvatar(
              radius: 55,

              backgroundColor:
              Colors.indigo.shade100,

              child: Text(
                firstLetter,

                style: TextStyle(
                  fontSize: 40,

                  fontWeight:
                  FontWeight.bold,

                  color:
                  Colors.indigo.shade700,
                ),
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            // =================================================
            // NAME
            // =================================================

            Text(
              contact.name,

              style:
              const TextStyle(
                fontSize: 25,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            // =================================================
            // FAVORITE
            // =================================================

            if (contact.isFavorite == 1)
              const Row(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.star,

                    color:
                    Colors.amber,

                    size: 20,
                  ),

                  SizedBox(
                    width: 5,
                  ),

                  Text(
                    'Favorite Contact',
                  ),
                ],
              ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // DETAILS CARD
            // =================================================

            Card(
              elevation: 0,

              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),

              child: Padding(
                padding:
                const EdgeInsets.all(
                  20,
                ),

                child: Column(
                  children: [
                    buildInfoRow(
                      Icons.badge,
                      'Contact ID',
                      contact.id
                          ?.toString() ??
                          '',
                    ),

                    const Divider(
                      height: 30,
                    ),

                    buildInfoRow(
                      Icons.phone,
                      'Phone Number',
                      contact.phone,
                    ),

                    const Divider(
                      height: 30,
                    ),

                    buildInfoRow(
                      Icons.email,
                      'Email',
                      contact.email,
                    ),

                    const Divider(
                      height: 30,
                    ),

                    buildInfoRow(
                      Icons.location_on,
                      'Address',
                      contact.address,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // INFORMATION ROW
  // =========================================================

  Widget buildInfoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Container(
          padding:
          const EdgeInsets.all(10),

          decoration:
          BoxDecoration(
            color:
            Colors.indigo.shade50,

            borderRadius:
            BorderRadius.circular(
              10,
            ),
          ),

          child: Icon(
            icon,

            color:
            Colors.indigo,
          ),
        ),

        const SizedBox(
          width: 15,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style:
                const TextStyle(
                  fontSize: 13,

                  color:
                  Colors.grey,
                ),
              ),

              const SizedBox(
                height: 4,
              ),

              Text(
                value,

                style:
                const TextStyle(
                  fontSize: 16,

                  fontWeight:
                  FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}