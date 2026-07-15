import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../main_navigation.dart';
import '../../profile/screens/complete_profile_screen.dart';
import '../screens/login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        // Loading
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Not Logged In
        if (!authSnapshot.hasData) {
          return const LoginScreen();
        }

        final user = authSnapshot.data!;

        return FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance
              .collection("users")
              .doc(user.uid)
              .get(),
          builder: (context, profileSnapshot) {
            // Loading
            if (profileSnapshot.connectionState ==
                ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            // User document not found
            if (!profileSnapshot.hasData ||
                !profileSnapshot.data!.exists) {
              return const LoginScreen();
            }

            final data =
                profileSnapshot.data!.data() as Map<String, dynamic>;

            final university = data["university"] ?? "";

            // Profile incomplete
            if (university.toString().isEmpty) {
              return const CompleteProfileScreen();
            }

            // Everything OK
            return const MainNavigation();
          },
        );
      },
    );
  }
}