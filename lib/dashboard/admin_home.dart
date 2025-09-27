import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../widgets/event_card.dart';
import '../widgets/animated_sidebar.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  XFile? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  Future<String?> _uploadImage(XFile image) async {
    try {
      final ref = FirebaseStorage.instance.ref('events/${DateTime.now().millisecondsSinceEpoch}');
      await ref.putFile(File(image.path));
      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  Future<void> _addEvent() async {
    if (_titleController.text.isEmpty || _timeController.text.isEmpty || _pickedImage == null) return;
    final imageUrl = await _uploadImage(_pickedImage!);
    if (imageUrl != null) {
      await FirebaseFirestore.instance.collection('events').add({
        'title': _titleController.text,
        'time': _timeController.text,
        'imageUrl': imageUrl,
        'date': DateTime.now(),
      });
      _titleController.clear();
      _timeController.clear();
      setState(() => _pickedImage = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AnimatedSidebar(isAdmin: true),
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Event Title')),
                    const SizedBox(height: 8),
                    TextField(controller: _timeController, decoration: const InputDecoration(labelText: 'Event Time')),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ElevatedButton(onPressed: _pickImage, child: const Text('Pick Image')),
                        const SizedBox(width: 16),
                        _pickedImage != null
                            ? Image.file(File(_pickedImage!.path), width: 80, height: 80, fit: BoxFit.cover)
                            : const Text('No image selected'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: _addEvent, child: const Text('Add Event'))
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('events').orderBy('date', descending: true).snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                final events = snapshot.data!.docs;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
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
            )
          ],
        ),
      ),
    );
  }
}
