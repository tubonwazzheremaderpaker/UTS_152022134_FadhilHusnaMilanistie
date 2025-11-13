import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BiodataPage extends StatefulWidget {
  const BiodataPage({super.key});

  @override
  State<BiodataPage> createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _keteranganController = TextEditingController();

  String? _selectedJurusan;
  String? _selectedJenisKelamin; // This will be used for Radio Buttons
  DateTime? _selectedDate;

  final List<String> _jurusan = ['Teknik Informatika', 'Sistem Informasi', 'Manajemen'];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: Colors.purple.shade300,
              onPrimary: Colors.white,
              surface: Colors.grey.shade900,
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: Colors.grey.shade900,
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  void dispose() {
    _alamatController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // The AppBar is removed to allow the custom header to be at the very top
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildForm(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.purple.shade900,
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 5),
          )
        ],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20, top: 50), // Added top padding for status bar
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.purple.shade300, width: 4),
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/poto.jpeg'),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Fadhil Husna Milanistie',
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              'Mahasiswa',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.purple.shade200),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const SizedBox(height: 10),
          _buildFormCard(
            children: [
              _buildTextFormField(_alamatController, 'Alamat', Icons.home, 3),
              const SizedBox(height: 20),
              _buildDropdownFormField(_selectedJurusan, 'Jurusan', Icons.school, _jurusan, (val) => setState(() => _selectedJurusan = val)),
              const SizedBox(height: 20),
              _buildGenderRadio(), // Radio buttons for gender
              const SizedBox(height: 20),
              _buildDatePicker(context),
              const SizedBox(height: 20),
              _buildTextFormField(_keteranganController, 'Keterangan', Icons.notes, 4),
            ],
          ),
          const SizedBox(height: 24),
          _buildSaveButton(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFormCard({required List<Widget> children}) {
    return Card(
      color: Colors.grey.shade900.withOpacity(0.8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 8,
      shadowColor: Colors.purple.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  Widget _buildGenderRadio() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Jenis Kelamin", style: TextStyle(color: Colors.purple.shade200, fontSize: 16)),
        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: Text('Laki-laki', style: TextStyle(color: Colors.white)),
                value: 'Laki-laki',
                groupValue: _selectedJenisKelamin,
                onChanged: (value) => setState(() => _selectedJenisKelamin = value),
                activeColor: Colors.purple.shade300,
                contentPadding: EdgeInsets.zero,
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                title: Text('Perempuan', style: TextStyle(color: Colors.white)),
                value: 'Perempuan',
                groupValue: _selectedJenisKelamin,
                onChanged: (value) => setState(() => _selectedJenisKelamin = value),
                activeColor: Colors.purple.shade300,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildTextFormField(TextEditingController controller, String label, IconData icon, int maxLines) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(label, icon),
      maxLines: maxLines,
    );
  }

  Widget _buildDropdownFormField(String? value, String label, IconData icon, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: _inputDecoration(label, icon),
      dropdownColor: Colors.grey.shade900,
      style: const TextStyle(color: Colors.white),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return InkWell(
      onTap: () => _selectDate(context),
      child: InputDecorator(
        decoration: _inputDecoration('Tanggal Lahir', Icons.calendar_today),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedDate == null ? 'Pilih tanggal' : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.purple.shade200),
      prefixIcon: Icon(icon, color: Colors.purple.shade200),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.purple.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.purple.shade400, width: 2),
      ),
      filled: true,
      fillColor: Colors.black.withOpacity(0.3),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          backgroundColor: Colors.purple.shade600,
          foregroundColor: Colors.white,
          elevation: 5,
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Data biodata tersimpan', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.purple.shade400,
            ),
          );
        },
        child: Text('Simpan Biodata', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
