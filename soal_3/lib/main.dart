import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const ContactListScreen(),
    );
  }
}

class Contact {
  final String name;
  final String phone;
  final String avatar;
  final ContactStatus status;

  Contact({
    required this.name,
    required this.phone,
    required this.avatar,
    required this.status,
  });
}

enum ContactStatus { online, offline, away }

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({Key? key}) : super(key: key);

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  bool _isDarkMode = false;

  final List<Contact> _contacts = [
    Contact(
      name: 'Ahmad Rizki',
      phone: '+62 812-3456-7890',
      avatar: 'https://i.pravatar.cc/150?img=11',
      status: ContactStatus.online,
    ),
    Contact(
      name: 'Siti Nurhaliza',
      phone: '+62 813-9876-5432',
      avatar: 'https://i.pravatar.cc/150?img=5',
      status: ContactStatus.offline,
    ),
    Contact(
      name: 'Budi Santoso',
      phone: '+62 821-1234-5678',
      avatar: 'https://i.pravatar.cc/150?img=12',
      status: ContactStatus.away,
    ),
    Contact(
      name: 'Dewi Lestari',
      phone: '+62 856-7890-1234',
      avatar: 'https://i.pravatar.cc/150?img=9',
      status: ContactStatus.online,
    ),
    Contact(
      name: 'Eko Prasetyo',
      phone: '+62 878-5555-6666',
      avatar: 'https://i.pravatar.cc/150?img=15',
      status: ContactStatus.away,
    ),
    Contact(
      name: 'Fitri Handayani',
      phone: '+62 895-4321-8765',
      avatar: 'https://i.pravatar.cc/150?img=20',
      status: ContactStatus.online,
    ),
  ];

  Color _getStatusColor(ContactStatus status) {
    switch (status) {
      case ContactStatus.online:
        return Colors.green;
      case ContactStatus.offline:
        return Colors.grey;
      case ContactStatus.away:
        return Colors.orange;
    }
  }

  String _getStatusText(ContactStatus status) {
    switch (status) {
      case ContactStatus.online:
        return 'Online';
      case ContactStatus.offline:
        return 'Offline';
      case ContactStatus.away:
        return 'Away';
    }
  }

  void _showContactDialog(Contact contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(contact.avatar),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(contact.name, style: const TextStyle(fontSize: 18)),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.phone, size: 20, color: Colors.blue),
                const SizedBox(width: 8),
                Text(contact.phone, style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 12,
                  color: _getStatusColor(contact.status),
                ),
                const SizedBox(width: 8),
                Text(
                  _getStatusText(contact.status),
                  style: TextStyle(
                    fontSize: 14,
                    color: _getStatusColor(contact.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Memanggil ${contact.name}...'),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.phone),
            label: const Text('Panggil'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark || _isDarkMode;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF1A1A1A)
          : const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Daftar Kontak',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF2D2D2D) : Colors.white,
        foregroundColor: isDark ? Colors.white : Colors.black87,
        actions: [
          // Dark Mode Toggle
          IconButton(
            icon: Icon(
              _isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: isDark ? Colors.amber : Colors.grey[700],
            ),
            onPressed: () {
              setState(() {
                _isDarkMode = !_isDarkMode;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _isDarkMode ? 'Dark mode aktif' : 'Light mode aktif',
                  ),
                  duration: const Duration(seconds: 1),
                  backgroundColor: _isDarkMode ? Colors.grey[800] : Colors.blue,
                ),
              );
            },
            tooltip: 'Toggle Dark Mode',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        itemCount: _contacts.length,
        itemBuilder: (context, index) {
          final contact = _contacts[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: ContactCard(
              contact: contact,
              isDark: isDark,
              onTap: () => _showContactDialog(contact),
              onCallPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Memanggil ${contact.name}...'),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tambah kontak baru'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        backgroundColor: isDark ? Colors.blue[700] : Colors.blue,
        child: const Icon(Icons.person_add),
      ),
    );
  }
}

class ContactCard extends StatefulWidget {
  final Contact contact;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onCallPressed;

  const ContactCard({
    Key? key,
    required this.contact,
    required this.isDark,
    required this.onTap,
    required this.onCallPressed,
  }) : super(key: key);

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  bool _isPressed = false;

  Color _getStatusColor(ContactStatus status) {
    switch (status) {
      case ContactStatus.online:
        return Colors.green;
      case ContactStatus.offline:
        return Colors.grey;
      case ContactStatus.away:
        return Colors.orange;
    }
  }

  String _getStatusText(ContactStatus status) {
    switch (status) {
      case ContactStatus.online:
        return 'Online';
      case ContactStatus.offline:
        return 'Offline';
      case ContactStatus.away:
        return 'Away';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.translationValues(0, _isPressed ? 2 : 0, 0),
        decoration: BoxDecoration(
          color: widget.isDark ? const Color(0xFF2D2D2D) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: widget.isDark
                  ? Colors.black.withOpacity(0.3)
                  : Colors.black.withOpacity(0.08),
              blurRadius: _isPressed ? 8 : 12,
              offset: Offset(0, _isPressed ? 2 : 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Avatar with Status Indicator
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[300],
                        backgroundImage: NetworkImage(widget.contact.avatar),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: _getStatusColor(widget.contact.status),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: widget.isDark
                                  ? const Color(0xFF2D2D2D)
                                  : Colors.white,
                              width: 2.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 16),

                  // Contact Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.contact.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: widget.isDark
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.contact.phone,
                          style: TextStyle(
                            fontSize: 14,
                            color: widget.isDark
                                ? Colors.grey[400]
                                : Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Status Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(
                              widget.contact.status,
                            ).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.circle,
                                size: 8,
                                color: _getStatusColor(widget.contact.status),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _getStatusText(widget.contact.status),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _getStatusColor(widget.contact.status),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Call Button
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.phone, color: Colors.green),
                      onPressed: widget.onCallPressed,
                      tooltip: 'Panggil',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
