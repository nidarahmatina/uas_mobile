import 'package:flutter/material.dart';

class RencanaPage extends StatefulWidget {
  const RencanaPage({super.key});

  @override
  State<RencanaPage> createState() => _RencanaPageState();
}

class _RencanaPageState extends State<RencanaPage> {
  final List<String> _rencanaList = [];
  final TextEditingController _controller = TextEditingController();

  void _tambahRencana() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _rencanaList.add(text);
      });
      _controller.clear();
    }
  }

  void _hapusRencana(int index) {
    setState(() {
      _rencanaList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final accent = Colors.blueGrey;

    return Scaffold(
      backgroundColor: Colors.white, // ✅ latar belakang putih
      appBar: AppBar(
  backgroundColor: Colors.blueGrey,
  centerTitle: true, // judul di tengah
  title: const Text(
    'Rencana Perjalanan',
    style: TextStyle(
      color: Colors.white, // warna teks putih
      fontWeight: FontWeight.bold,
    ),
  ),
),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Tambah rencana baru',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.blueGrey),
                  onPressed: _tambahRencana,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _rencanaList.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada rencana perjalanan.\nTambahkan rencana terlebih dahulu.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _rencanaList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(_rencanaList[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.blueGrey),
                              onPressed: () => _hapusRencana(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
