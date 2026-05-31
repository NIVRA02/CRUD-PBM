import 'package:flutter/material.dart';

class AddPegawaiScreen extends StatefulWidget {
  const AddPegawaiScreen({super.key});

  @override
  State<AddPegawaiScreen> createState() =>
      _AddPegawaiScreenState();
}

class _AddPegawaiScreenState
    extends State<AddPegawaiScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tambah Pegawai",
        ),
      ),

      body: const Center(
        child: Text(
          "Form Tambah Pegawai",
          style: TextStyle(
            fontSize: 22,
          ),
        ),
      ),
    );
  }
}