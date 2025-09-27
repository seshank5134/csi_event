import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../widgets/animated_sidebar.dart';
import 'admin_add_event.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  List<String> _getEventsForDay(List<QueryDocumentSnapshot> docs, DateTime day) {
    return docs
        .where((doc) {
          final date = (doc['date'] as Timestamp).toDate();
          return date.year == day.year && date.month == day.month && date.day == day.day;
        })
        .map((doc) => doc['title'] as String)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Calendar'),
        backgroundColor: Colors.deepPurpleAccent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: AnimatedSidebar(isAdmin: true),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('events').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final eventsDocs = snapshot.data!.docs;
          final eventsToday = _selectedDay != null ? _getEventsForDay(eventsDocs, _selectedDay!) : [];

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TableCalendar(
                  focusedDay: _focusedDay,
                  firstDay: DateTime.utc(2010, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarStyle: const CalendarStyle(
                    selectedDecoration: BoxDecoration(color: Colors.deepPurple, shape: BoxShape.circle),
                    todayDecoration: BoxDecoration(color: Colors.purpleAccent, shape: BoxShape.circle),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                ),
              ),
              Expanded(
                child: eventsToday.isEmpty
                    ? const Center(child: Text('No events for this day'))
                    : ListView.builder(
                        itemCount: eventsToday.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: ListTile(
                              leading: const Icon(Icons.event),
                              title: Text(eventsToday[index]),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurpleAccent,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AdminAddEvent()),
          );
        },
      ),
    );
  }
}
