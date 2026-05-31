import 'package:flutter/material.dart';
class HalamanProfile extends StatelessWidget {
  const HalamanProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.elliptical(180, 70),
                  ),
                ),
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Profile',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 90,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey,
                    backgroundImage: AssetImage('assets/foto.jpeg'),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 50),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _itemProfil(Icons.person_outline, 'PAB 2026'),
                _itemProfil(Icons.phone_android, '1462300076'),
                _itemProfil(Icons.mail_outline, 'dwikytaufikasmoro@gmail.com'),
                _itemProfil(Icons.location_on_outlined, 'Surabaya'),
                _itemProfil(Icons.camera_alt_outlined, 'pab2026'),
              ],
            ),
          ),

          Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: const BorderRadius.vertical(
                top: Radius.elliptical(180, 70),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemProfil(IconData iconData, String teks) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Icon(iconData, color: Colors.blue, size: 26),
          const SizedBox(width: 20),
          Text(teks, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}