import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/event.dart';
import '../widgets/animated_sidebar.dart';
import 'event_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final List<Event> _events = [
    Event(
      title: "Music Concert",
      description: "A live music concert.",
      imageUrl: "https://picsum.photos/300",
      date: DateTime.now(),
    ),
    Event(
      title: "Art Exhibition",
      description: "Modern art exhibition.",
      imageUrl: "https://picsum.photos/301",
      date: DateTime.now().add(const Duration(days: 1)),
    ),
  ];

  List<Event> _getEventsForDay(DateTime day) {
    return _events
        .where((e) =>
            e.date.year == day.year &&
            e.date.month == day.month &&
            e.date.day == day.day)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Events Calendar"),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: AnimatedSidebar(), // ✅ Updated to use AnimatedSidebar without const
      body: Column(
        children: [
          TableCalendar(
            focusedDay: _focusedDay,
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: _getEventsForDay(_selectedDay ?? _focusedDay)
                  .map((event) => _eventCard(context, event))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _eventCard(BuildContext context, Event event) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(event.imageUrl,
                height: 180, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(event.description),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                EventDetailsScreen(event: event)),
                      );
                    },
                    child: const Text("Register"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
