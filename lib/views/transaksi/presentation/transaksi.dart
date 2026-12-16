import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Transaksi extends StatelessWidget {
  Transaksi({super.key});
  final _nominalController = TextEditingController();
  final _catatanController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              'Tambah Transaksi',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0050CC),
              ),
            ),
            Spacer(),
            Icon(Icons.receipt_long, color: Color(0xFF0050CC)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              Text(
                'Nominal Transaksi',
                style: TextStyle(
                  color: Color(0xFF44474E),
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _nominalController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: "100.000",
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Color(0xFF9E9E9E),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Color(0xFFE0E3E6)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(
                      color: Color(0xFFE0E0E0),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(
                      color: Color(0XFF0050CC),
                      width: 2.0,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 2.0),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nominal transaksi harus di isi !";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              const Text(
                "Kategori",
                style: TextStyle(
                  color: Color(0xFF44474E),
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: null,
                isExpanded: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Color(0xFFE0E3E6)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(
                      color: Color(0xFFE0E0E0),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(
                      color: Color(0XFF0050CC),
                      width: 2.0,
                    ),
                  ),

                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),

                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 2.0),
                  ),
                  errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
                ),
                items:
                    [
                      'Pilih Kategori',
                      'Belanja pokok',
                      'E-Commerce',
                      'Hiburan & Gaya Hidup',
                      'Internet & Komunikasi',
                      'Kesehatan',
                      'Kuliner & Makanan',
                      'Pendidikan',
                      'Sosial & Donasi',
                      'Tagihan Rumah Tangga',
                      'Transportasi',
                      'Lain-lain',
                    ].map((String val) {
                      return DropdownMenuItem<String>(
                        value: val == 'Pilih Kategori' ? null : val,
                        child: Text(
                          val,
                          style: TextStyle(
                            color: val == 'Pilih Kategori'
                                ? Colors.grey
                                : const Color(0xFF181C1E),
                            fontSize: 14,
                          ),
                        ),
                      );
                    }).toList(),
                onChanged: (val) {},
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value == 'Pilih Kategori') {
                    return 'Tentukan kategori transaksi !';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              Text("Catatan/Deskripsi"),
              SizedBox(height: 8),
              TextFormField(
                controller: _catatanController,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 5,

                decoration: InputDecoration(
                  hintText: 'Tulis detail catatan atau deskripsi di sini...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(
                      color: Color(0xFFE0E3E6),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Colors.red, width: 2),
                  ),
                ),
              ),

              SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0XFF0050CC),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  // _simpanTransaksi();
                },
                child: const Text(
                  "Simpan Transaksi",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
