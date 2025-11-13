import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uts_pemob/models/contact.dart';

class KontakPage extends StatelessWidget {
  const KontakPage({super.key});

  final List<Contact> contacts = const [
    Contact(name: 'John Doe', phoneNumber: '081234567890', avatarUrl: 'https://i.pravatar.cc/150?img=1'),
    Contact(name: 'Jane Smith', phoneNumber: '089876543210', avatarUrl: 'https://i.pravatar.cc/150?img=2'),
    Contact(name: 'Michael Johnson', phoneNumber: '08111222333', avatarUrl: 'https://i.pravatar.cc/150?img=3'),
    Contact(name: 'Emily Davis', phoneNumber: '08555666777', avatarUrl: 'https://i.pravatar.cc/150?img=4'),
    Contact(name: 'Chris Lee', phoneNumber: '08781234567', avatarUrl: 'https://i.pravatar.cc/150?img=5'),
    Contact(name: 'David Brown', phoneNumber: '081234567891', avatarUrl: 'https://i.pravatar.cc/150?img=6'),
    Contact(name: 'Sarah Wilson', phoneNumber: '081234567892', avatarUrl: 'https://i.pravatar.cc/150?img=7'),
    Contact(name: 'James Taylor', phoneNumber: '081234567893', avatarUrl: 'https://i.pravatar.cc/150?img=8'),
    Contact(name: 'Patricia Martinez', phoneNumber: '081234567894', avatarUrl: 'https://i.pravatar.cc/150?img=9'),
    Contact(name: 'Robert Anderson', phoneNumber: '081234567895', avatarUrl: 'https://i.pravatar.cc/150?img=10'),
    Contact(name: 'Linda Thomas', phoneNumber: '081234567896', avatarUrl: 'https://i.pravatar.cc/150?img=11'),
    Contact(name: 'William Jackson', phoneNumber: '081234567897', avatarUrl: 'https://i.pravatar.cc/150?img=12'),
    Contact(name: 'Elizabeth White', phoneNumber: '081234567898', avatarUrl: 'https://i.pravatar.cc/150?img=13'),
    Contact(name: 'Richard Harris', phoneNumber: '081234567899', avatarUrl: 'https://i.pravatar.cc/150?img=14'),
    Contact(name: 'Susan Martin', phoneNumber: '081234567810', avatarUrl: 'https://i.pravatar.cc/150?img=15'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Daftar Kontak', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.purple.shade900,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return _buildContactTile(contacts[index]);
        },
      ),
    );
  }
}

Widget _buildContactTile(Contact contact) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Card(
      color: Colors.grey.shade900.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      shadowColor: Colors.purple.withOpacity(0.4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(contact.avatarUrl),
          radius: 25,
        ),
        title: Text(
          contact.name,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        subtitle: Text(
          contact.phoneNumber,
          style: GoogleFonts.poppins(color: Colors.grey.shade400),
        ),
        trailing: Icon(Icons.phone, color: Colors.purple.shade300),
      ),
    ),
  );
}
