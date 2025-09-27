import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../widgets/animated_sidebar.dart';

class BookedEventsScreen extends StatelessWidget {
  BookedEventsScreen({super.key});

  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AnimatedSidebar(isAdmin: false), // ✅ Pass isAdmin

      appBar: AppBar(
        title: const Text('Booked Events'),
        backgroundColor: const Color(0xFFFFE5D9),
      ),
      backgroundColor: const Color(0xFFFFE5D9),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookedEvents')
            .where('userId', isEqualTo: user?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final events = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index].data() as Map<String, dynamic>;
              return Card(
                color: const Color(0xFFFFF0F5),
                child: ListTile(
                  title: Text(event['title'] ?? ''),
                  subtitle: Text(event['description'] ?? ''),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
