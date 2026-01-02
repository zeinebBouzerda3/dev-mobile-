import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final Function(int) onSelect;
  const AppDrawer({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.deepPurple, Colors.pinkAccent],
              ),
            ),

            currentAccountPicture: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profil.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 40, color: Colors.deepPurple),
                    );
                  },
                ),
              ),
            ),
            accountName: const Text(
              "Zeineb Bouzerda",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            accountEmail: const Text("Étudiante en Ingénierie Informatique"),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _item(Icons.person_outline, "Profil", 0, context),
                _item(Icons.terminal_rounded, "Compétences", 1, context),
                _item(Icons.newspaper_rounded, "Actualités", 2, context),
                _item(Icons.contact_support_outlined, "Contact", 3, context),
                const Divider(),

              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String title, int index, BuildContext ctx) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      onTap: () {
        onSelect(index);
        Navigator.pop(ctx);
      },
    );
  }
}