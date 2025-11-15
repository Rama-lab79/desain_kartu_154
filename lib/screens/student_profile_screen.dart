import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../widgets/student_profile_card.dart';

class StudentProfileScreen extends StatelessWidget {
  final Student student = Student(
    name: "Ahmad Rizki",
    nim: "1234567890",
    programStudi: "Teknik Informatika",
    photoUrl: "👨‍🎓",
    email: "ahmad.rizki@university.ac.id",
    semester: "6",
    phone: "+62 812-3456-7890",
  );

  StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text("Profil Mahasiswa"),
        backgroundColor: Colors.blue[700],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            StudentProfileCard(student: student),
            SizedBox(height: 20),
            _buildInfoSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Informasi Tambahan"),
            SizedBox(height: 12),
            _buildInfoRow("Email", student.email),
            _buildInfoRow("Semester", "Semester ${student.semester}"),
            _buildInfoRow("Telepon", student.phone),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 80, child: Text("$label:")),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
