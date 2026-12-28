import 'package:flutter/material.dart';
import 'controllers/contact_controller.dart';
import 'models/contact.dart';
import 'screens/add_edit_contact_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final ContactController _contactController = ContactController();

  @override
  void initState() {
    super.initState();
    _contactController.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    _contactController.removeListener(_onControllerUpdate);
    _contactController.dispose();
    super.dispose();
  }

  void _onControllerUpdate() {
    setState(() {});
  }

  Future<void> _navigateToAddContact() async {
    final newContact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddEditContactPage(),
      ),
    );

    if (newContact != null) {
      await _contactController.addContact(newContact);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${newContact.name} saved to local database!"),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  Future<void> _navigateToEditContact(Contact contact) async {
    final updatedContact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditContactPage(contact: contact),
      ),
    );

    if (updatedContact != null) {
      await _contactController.updateContact(updatedContact);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${updatedContact.name} updated!"),
            backgroundColor: Colors.blue,
          ),
        );
      }
    }
  }

  void _confirmDelete(Contact contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Contact"),
        content: Text("Are you sure you want to delete ${contact.name}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(context);
              await _contactController.deleteContact(contact.id);
              nav.pop();
              messenger.showSnackBar(
                SnackBar(
                  content: Text("${contact.name} deleted!"),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text("Delete", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contactsList = _contactController.contacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Contacts",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            child: Icon(Icons.perm_identity),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => const [
              PopupMenuItem(value: "profile", child: Text("Profile")),
              PopupMenuItem(value: "settings", child: Text("Settings")),
              PopupMenuItem(value: "logout", child: Text("Logout")),
            ],
          )
        ],
      ),

      // body
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.08),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (query) => _contactController.setSearchQuery(query),
                style: const TextStyle(fontSize: 16),
                decoration: const InputDecoration(
                  hintText: 'Search here.....',
                  hintStyle: TextStyle(fontSize: 16),
                  prefixIcon: Icon(Icons.search, size: 24),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Summary Stat Cards Row
            Row(
              children: [
                _buildStatCard(
                  icon: Icons.people_alt,
                  count: _contactController.totalContactsCount.toString(),
                  label: "Total Contacts",
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  icon: Icons.star,
                  count: _contactController.favoritesCount.toString(),
                  label: "Favorites",
                ),
              ],
            ),
            const SizedBox(height: 16),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "All Contacts",
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Contact List View
            Expanded(
              child: _contactController.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : contactsList.isEmpty
                      ? const Center(
                          child: Text(
                            "No contacts found. Tap + to add!",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: contactsList.length,
                          itemBuilder: (context, index) {
                            final contact = contactsList[index];

                            return Card(
                              elevation: 0,
                              margin: const EdgeInsets.only(bottom: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              color: const Color(0xFFF8F5FF),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: const Color(0xFFE2CEFA),
                                  child: Text(
                                    contact.name.isNotEmpty
                                        ? contact.name[0].toUpperCase()
                                        : "C",
                                    style: const TextStyle(
                                      color: Color(0xFF6200EE),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  contact.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Text(
                                  contact.phoneNumber,
                                  style: const TextStyle(fontSize: 13),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        _contactController.toggleFavorite(contact.id);
                                      },
                                      icon: Icon(
                                        contact.isFavorite
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: contact.isFavorite
                                            ? Colors.amber
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                    PopupMenuButton<String>(
                                      icon: const Icon(Icons.more_vert),
                                      onSelected: (value) {
                                        if (value == 'edit') {
                                          _navigateToEditContact(contact);
                                        } else if (value == 'delete') {
                                          _confirmDelete(contact);
                                        }
                                      },
                                      itemBuilder: (context) => const [
                                        PopupMenuItem(
                                          value: "edit",
                                          child: Text("Edit"),
                                        ),
                                        PopupMenuItem(
                                          value: "delete",
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddContact,
        backgroundColor: Colors.deepPurple,
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String count,
    required String label,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EAFA),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFE2CEFA),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: const Color(0xFF6200EE),
                size: 26,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF21005D),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
