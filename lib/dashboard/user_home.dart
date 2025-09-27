import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../widgets/event_card.dart';
import '../widgets/animated_sidebar.dart';

class UserHome extends StatefulWidget {
  final String email;
  const UserHome({super.key, required this.email});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: AnimatedSidebar(isAdmin: false),

      appBar: AppBar(
        title: const Text('User Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('events').orderBy('date', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final events = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: events.length,
            itemBuilder: (context, index) {
              final data = events[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: EventCard(
                  date: (data['date'] as Timestamp).toDate().toString().split(' ')[0],
                  title: data['title'],
                  time: data['time'],
                  imageUrl: data['imageUrl'],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
