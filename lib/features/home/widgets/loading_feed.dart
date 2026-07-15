import 'package:flutter/material.dart';

class LoadingFeed extends StatelessWidget {
  const LoadingFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}