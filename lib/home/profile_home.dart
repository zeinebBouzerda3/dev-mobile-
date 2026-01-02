import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
          child: Column(
            children: [
              Center(
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.pink, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/images/profil.jpeg',
                    fit: BoxFit.cover,

                  ),
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                "Zeineb Bouzerda",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const Text(
                "Étudiante en 2ᵉ année du cycle ingénieur en informatique.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey, fontStyle: FontStyle.italic),
              ),

              const SizedBox(height: 30),
              const Divider(thickness: 1, color: Colors.pinkAccent),
              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "À propos de moi",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.pink),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.pink.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.pink.withOpacity(0.1)),
                ),
                child: const Text(
                  "Passionnée par le développement logiciel, la data et la cybersécurité, je développe des applications mobiles performantes avec Flutter, en intégrant des solutions fiables, sécurisées et centrées utilisateur.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                ),
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.pink, Colors.pinkAccent],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.3),
                      offset: const Offset(0, 5),
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Column(
                  children: const [
                    Icon(Icons.rocket_launch, color: Colors.white, size: 30),
                    SizedBox(height: 10),
                    Text(
                      "MON OBJECTIF",
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Développeuse Mobile Flutter | Applications modernes et sécurisées",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}