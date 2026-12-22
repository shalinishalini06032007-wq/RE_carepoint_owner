
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditPage extends StatefulWidget {
  const EditPage({super.key});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final showroomController = TextEditingController();
  final addressController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    showroomController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: const Color(0xFFB3262D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const Text(
        'Update Your Details',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 20),
      TextField(
        controller: nameController,
        decoration: const InputDecoration(
          labelText: 'Owner Name',
          prefixIcon: Icon(Icons.person),
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 16),

      TextField(
        controller: emailController,
        decoration: const InputDecoration(
          labelText: 'Email',
          prefixIcon: Icon(Icons.email),
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 16),

      TextField(
        controller: phoneController,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
          labelText: 'Phone Number',
          prefixIcon: Icon(Icons.phone),
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 16),

      TextField(
        controller: showroomController,
        decoration: const InputDecoration(
          labelText: 'Showroom Name',
          prefixIcon: Icon(Icons.store),
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 16),

      TextField(
        controller: addressController,
        maxLines: 2,
        decoration: const InputDecoration(
          labelText: 'Showroom Address',
          prefixIcon: Icon(Icons.location_on),
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 25),

      
SizedBox(
  width: double.infinity,
  height: 52,
  child: ElevatedButton(
    onPressed: () async {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      await FirebaseFirestore.instance
          .collection('owner_profiles')
          .doc(user.uid)
          .set({
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'showroomName': showroomController.text.trim(),
        'address': addressController.text.trim(),
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
        ),
      );

      Navigator.pop(context);
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFB3262D),
      foregroundColor: Colors.white,
    ),
    child: const Text('Save Changes'),
  ),
),

    ],
  ),
),

    );
  }
}
