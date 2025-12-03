import 'package:flutter/material.dart';
import 'package:page/create.dart';

class Role extends StatefulWidget {
  const Role({super.key});

  @override
  State<Role> createState() => _RoleState();
}

class _RoleState extends State<Role> {
  String selected = "tourist"; // default selection

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Icon
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new, size: 22),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                "Continue As",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 25),

              // Tourist
              _roleItem(
                image: const NetworkImage(
                  "https://avatars.mds.yandex.net/i?id=4b6fa120ed30e035cdfc517787a669b262886d2e-5320367-images-thumbs&n=13",
                ),
                label: "A Tourist",
                value: "tourist",
              ),

              const SizedBox(height: 15),

              // Guide
              _roleItem(
                image: const NetworkImage(
                  "https://avatars.mds.yandex.net/i?id=773994f4611ce695fcbfd52efe0f213728f7cdd1-16407139-images-thumbs&n=13",
                ),
                label: "A Guide",
                value: "guide",
              ),

              const SizedBox(height: 15),

              // Provider
              _roleItem(
                image: const NetworkImage(
                  "https://images.pexels.com/photos/271639/pexels-photo-271639.jpeg",
                ),
                label: "A Provider",
                value: "provider",
              ),

              const Spacer(),

              // Continue Button
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 153, 144, 144),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Continue as a $selected",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Custom Role Item Widget
  Widget _roleItem({
    required ImageProvider image,
    required String label,
    required String value,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selected = value;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image box
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(image: image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 6),

          // Radio + Label
          Row(
            children: [
              Icon(
                selected == value
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected == value ? Colors.black : Colors.grey,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
