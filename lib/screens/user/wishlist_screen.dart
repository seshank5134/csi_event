import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../widgets/animated_sidebar.dart';

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});

  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AnimatedSidebar(isAdmin: false), // ✅ Pass isAdmin

      appBar: AppBar(
        title: const Text('Wishlist'),
        backgroundColor: const Color(0xFFFFE5D9),
      ),
      backgroundColor: const Color(0xFFFFE5D9),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('wishlist')
            .where('userId', isEqualTo: user?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final items = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index].data() as Map<String, dynamic>;
              return Card(
                color: const Color(0xFFD0F0C0),
                child: ListTile(
                  title: Text(item['title'] ?? ''),
                  subtitle: Text(item['description'] ?? ''),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
