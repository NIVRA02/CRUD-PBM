import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'add_pegawai_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List pegawai = [];

  final String url =
      "http://192.168.1.8/api_pegawai/read.php";

  @override
  void initState() {
    super.initState();
    getPegawai();
  }

  Future getPegawai() async {
    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          pegawai = jsonDecode(response.body);
        });
      }
    } catch (e) {
      print(e);
    }
  }

  Future deletePegawai(String id) async {
    await http.post(
      Uri.parse(
        "http://192.168.1.8/api_pegawai/delete.php",
      ),
      body: {
        "id": id,
      },
    );

    getPegawai();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Pegawai"),
      ),

      body: RefreshIndicator(
        onRefresh: () => getPegawai(),
        child: pegawai.isEmpty
            ? const Center(
          child: Text(
            "Belum ada data pegawai",
            style: TextStyle(fontSize: 18),
          ),
        )
            : ListView.builder(
          itemCount: pegawai.length,
          itemBuilder: (context, index) {

            final data = pegawai[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    data["nama"][0],
                  ),
                ),

                title: Text(
                  data["nama"],
                ),

                subtitle: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                        "Posisi : ${data["posisi"]}"),
                    Text(
                        "Gaji : ${data["gaji"]}"),
                  ],
                ),

                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    deletePegawai(
                      data["id"],
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),

      floatingActionButton:
      FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const AddPegawaiScreen(),
            ),
          );

          getPegawai();
        },
      ),
    );
  }
}