import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Icon(
              Icons.alternate_email_rounded,
              size: 100,
              color: Colors.pink,
            ),
            const SizedBox(height: 10),
            const Text(
              "Restons en contact !",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const Text(
              "Je suis ouverte à de nouvelles opportunités",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),

            _buildContactCard(
              icon: Icons.email_outlined,
              title: "Gmail",
              subtitle: "zeinebbouzerda@gmail.com",

            ),
            _buildContactCard(
              icon: Icons.phone_android_rounded,
              title: "Téléphone",
              subtitle: "06 10 24 77 21",

            ),
            _buildContactCard(
              icon: Icons.location_on_outlined,
              title: "Localisation",
              subtitle: "Casablanca, Maroc",

            ),

            const SizedBox(height: 50),
          ],
        ),

    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,

  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(

        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.pink.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.pink),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.pink),
      ),
    );
  }
}