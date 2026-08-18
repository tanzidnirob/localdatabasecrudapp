import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/contact.dart';

import 'add_contact_screen.dart';
import 'edit_contact_screen.dart';
import 'contact_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  List<Contact> contacts = [];

  bool showFavorites = false;

  String searchText = '';

  @override
  void initState() {
    super.initState();

    loadContacts();
  }

  // =========================================================
  // LOAD CONTACTS
  // =========================================================

  Future<void> loadContacts() async {
    List<Contact> result;

    if (showFavorites) {
      result = await DatabaseHelper.instance
          .getFavoriteContacts();
    } else if (searchText.isNotEmpty) {
      result = await DatabaseHelper.instance
          .searchContacts(searchText);
    } else {
      result = await DatabaseHelper.instance
          .getContacts();
    }

    if (!mounted) return;

    setState(() {
      contacts = result;
    });
  }

  // =========================================================
  // ADD CONTACT
  // =========================================================

  Future<void> addContact() async {
    final result =
    await Navigator.push<bool>(
      context,

      MaterialPageRoute(
        builder: (context) =>
        const AddContactScreen(),
      ),
    );

    if (result == true) {
      await loadContacts();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Contact added successfully',
          ),
        ),
      );
    }
  }

  // =========================================================
  // EDIT CONTACT
  // =========================================================

  Future<void> editContact(
      Contact contact,
      ) async {
    final result =
    await Navigator.push<bool>(
      context,

      MaterialPageRoute(
        builder: (context) =>
            EditContactScreen(
              contact: contact,
            ),
      ),
    );

    if (result == true) {
      await loadContacts();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Contact updated successfully',
          ),
        ),
      );
    }
  }

  // =========================================================
  // DELETE CONTACT
  // =========================================================

  Future<void> deleteContact(
      Contact contact,
      ) async {
    final confirmed =
    await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Delete Contact',
          ),

          content: Text(
            'Are you sure you want to delete '
                '${contact.name}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child: const Text(
                'Cancel',
              ),
            ),

            FilledButton(
              style:
              FilledButton.styleFrom(
                backgroundColor:
                Colors.red,
              ),

              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    await DatabaseHelper.instance
        .deleteContact(
      contact.id!,
    );

    await loadContacts();

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Contact deleted successfully',
        ),
      ),
    );
  }

  // =========================================================
  // FAVORITE
  // =========================================================

  Future<void> toggleFavorite(
      Contact contact,
      ) async {
    await DatabaseHelper.instance
        .toggleFavorite(contact);

    await loadContacts();
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          showFavorites
              ? 'Favorite Contacts'
              : 'My Contacts',
        ),

        actions: [
          IconButton(
            tooltip: 'Favorites',

            icon: Icon(
              showFavorites
                  ? Icons.star
                  : Icons.star_border,
            ),

            onPressed: () {
              setState(() {
                showFavorites =
                !showFavorites;

                searchText = '';
              });

              loadContacts();
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // =================================================
          // SEARCH
          // =================================================

          Padding(
            padding:
            const EdgeInsets.all(16),

            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;

                  if (value.isNotEmpty) {
                    showFavorites = false;
                  }
                });

                loadContacts();
              },

              decoration:
              InputDecoration(
                hintText:
                'Search contacts by name',

                prefixIcon:
                const Icon(
                  Icons.search,
                ),

                suffixIcon:
                searchText.isNotEmpty
                    ? IconButton(
                  icon:
                  const Icon(
                    Icons.clear,
                  ),

                  onPressed: () {
                    setState(() {
                      searchText =
                      '';
                    });

                    loadContacts();
                  },
                )
                    : null,
              ),
            ),
          ),

          // =================================================
          // CONTACT COUNT
          // =================================================

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Row(
              children: [
                Text(
                  '${contacts.length} Contact'
                      '${contacts.length == 1 ? '' : 's'}',

                  style:
                  const TextStyle(
                    fontWeight:
                    FontWeight.bold,

                    fontSize: 16,
                  ),
                ),

                const Spacer(),

                if (showFavorites)
                  const Row(
                    children: [
                      Icon(
                        Icons.star,
                        color:
                        Colors.amber,
                        size: 18,
                      ),

                      SizedBox(width: 4),

                      Text(
                        'Favorites',
                      ),
                    ],
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // =================================================
          // LIST
          // =================================================

          Expanded(
            child: contacts.isEmpty
                ? buildEmptyState()
                : ListView.builder(
              padding:
              const EdgeInsets
                  .fromLTRB(
                16,
                8,
                16,
                100,
              ),

              itemCount:
              contacts.length,

              itemBuilder:
                  (context, index) {
                return buildContactCard(
                  contacts[index],
                );
              },
            ),
          ),
        ],
      ),

      // =====================================================
      // ADD BUTTON
      // =====================================================

      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: addContact,

        backgroundColor:
        Colors.indigo,

        foregroundColor:
        Colors.white,

        icon: const Icon(
          Icons.person_add,
        ),

        label: const Text(
          'Add Contact',
        ),
      ),
    );
  }

  // =========================================================
  // CONTACT CARD
  // =========================================================

  Widget buildContactCard(
      Contact contact,
      ) {
    final firstLetter =
    contact.name.isNotEmpty
        ? contact.name[0]
        .toUpperCase()
        : '?';

    return Card(
      elevation: 0,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),

      child: InkWell(
        borderRadius:
        BorderRadius.circular(16),

        onTap: () {
          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (context) =>
                  ContactDetailsScreen(
                    contact: contact,
                  ),
            ),
          );
        },

        child: Padding(
          padding:
          const EdgeInsets.all(14),

          child: Row(
            children: [
              // =================================================
              // AVATAR
              // =================================================

              CircleAvatar(
                radius: 28,

                backgroundColor:
                Colors.indigo.shade100,

                child: Text(
                  firstLetter,

                  style: TextStyle(
                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,

                    color:
                    Colors.indigo.shade700,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              // =================================================
              // CONTACT INFORMATION
              // =================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            contact.name,

                            style:
                            const TextStyle(
                              fontSize: 16,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),

                        if (contact
                            .isFavorite ==
                            1)
                          const Icon(
                            Icons.star,

                            size: 19,

                            color:
                            Colors.amber,
                          ),
                      ],
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Row(
                      children: [
                        const Icon(
                          Icons.phone,

                          size: 14,

                          color:
                          Colors.grey,
                        ),

                        const SizedBox(
                          width: 5,
                        ),

                        Text(
                          contact.phone,

                          style:
                          const TextStyle(
                            color:
                            Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 3,
                    ),

                    Row(
                      children: [
                        const Icon(
                          Icons.email,

                          size: 14,

                          color:
                          Colors.grey,
                        ),

                        const SizedBox(
                          width: 5,
                        ),

                        Expanded(
                          child: Text(
                            contact.email,

                            overflow:
                            TextOverflow
                                .ellipsis,

                            style:
                            const TextStyle(
                              color:
                              Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // =================================================
              // MENU
              // =================================================

              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value ==
                      'favorite') {
                    toggleFavorite(
                      contact,
                    );
                  }

                  if (value == 'edit') {
                    editContact(
                      contact,
                    );
                  }

                  if (value == 'delete') {
                    deleteContact(
                      contact,
                    );
                  }
                },

                itemBuilder:
                    (context) {
                  return [
                    PopupMenuItem(
                      value:
                      'favorite',

                      child: Row(
                        children: [
                          Icon(
                            contact.isFavorite ==
                                1
                                ? Icons
                                .star_border
                                : Icons.star,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(
                            contact.isFavorite ==
                                1
                                ? 'Remove Favorite'
                                : 'Add Favorite',
                          ),
                        ],
                      ),
                    ),

                    const PopupMenuItem(
                      value: 'edit',

                      child: Row(
                        children: [
                          Icon(
                            Icons.edit,
                          ),

                          SizedBox(
                            width: 10,
                          ),

                          Text(
                            'Edit',
                          ),
                        ],
                      ),
                    ),

                    const PopupMenuItem(
                      value: 'delete',

                      child: Row(
                        children: [
                          Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          SizedBox(
                            width: 10,
                          ),

                          Text(
                            'Delete',
                          ),
                        ],
                      ),
                    ),
                  ];
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // EMPTY STATE
  // =========================================================

  Widget buildEmptyState() {
    IconData icon;

    String title;

    String subtitle;

    if (searchText.isNotEmpty) {
      icon = Icons.search_off;
      title = 'No contacts found';
      subtitle = 'Try another name';
    } else if (showFavorites) {
      icon = Icons.star_border;
      title = 'No favorite contacts';
      subtitle =
      'Add contacts to your favorites';
    } else {
      icon = Icons.contacts_outlined;
      title = 'No contacts yet';
      subtitle =
      'Add your first contact';
    }

    return Center(
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [
          Icon(
            icon,

            size: 80,

            color:
            Colors.indigo.shade200,
          ),

          const SizedBox(
            height: 16,
          ),

          Text(
            title,

            style:
            const TextStyle(
              fontSize: 20,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          Text(
            subtitle,

            style:
            const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}