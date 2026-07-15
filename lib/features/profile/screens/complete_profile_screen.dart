import 'package:flutter/material.dart';

import '../../../main_navigation.dart';
import '../services/profile_service.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() =>
      _CompleteProfileScreenState();
}

class _CompleteProfileScreenState
    extends State<CompleteProfileScreen> {

  final ProfileService _profileService = ProfileService();

  final universityController = TextEditingController();
  final departmentController = TextEditingController();
  final batchController = TextEditingController();
  final studentIdController = TextEditingController();

  bool isLoading = false;

  Future<void> saveProfile() async {
    if (universityController.text.trim().isEmpty ||
        departmentController.text.trim().isEmpty ||
        batchController.text.trim().isEmpty ||
        studentIdController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await _profileService.completeProfile(
        university: universityController.text.trim(),
        department: departmentController.text.trim(),
        batch: batchController.text.trim(),
        studentId: studentIdController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const MainNavigation(),
        ),
        (route) => false,
      );

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );

    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    universityController.dispose();
    departmentController.dispose();
    batchController.dispose();
    studentIdController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      prefixIcon: Icon(icon),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Profile"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [

              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 45,
                child: Icon(
                  Icons.person,
                  size: 45,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Complete Your Student Profile",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Complete your profile to unlock all university features.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              TextField(
                controller: universityController,
                decoration: inputDecoration(
                  "University",
                  Icons.school,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: departmentController,
                decoration: inputDecoration(
                  "Department",
                  Icons.apartment,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: batchController,
                decoration: inputDecoration(
                  "Batch",
                  Icons.groups,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: studentIdController,
                decoration: inputDecoration(
                  "Student ID",
                  Icons.badge,
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : saveProfile,
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 18,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}