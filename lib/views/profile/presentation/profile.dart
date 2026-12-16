import 'package:flutter/material.dart';
import 'package:sintakqu/views/profile/presentation/keamanan.dart';
import 'package:sintakqu/views/profile/presentation/pengaturan_akun.dart';
import 'package:sintakqu/views/profile/presentation/pusat_bantuan.dart';
import 'package:sintakqu/views/profile/presentation/tema_aplikasi.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Memastikan panah back tersembunyi
        backgroundColor: const Color(0XFFF7FAFD),
        elevation: 0,
        title: Row(
          children: [
            const Text(
              "Profile",
              style: TextStyle(
                color: Color(0xFF0050CC),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_none,
                color: Color(0xFF0050CC),
              ),
              onPressed: () {},
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: const Color(0xFFE0E3E6), height: 1.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 16, right: 16),
          child: Column(
            children: [
              SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Text(
                      'Nama Usernya',
                      style: TextStyle(
                        color: Color(0xFF181C1E),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    SizedBox(height: 12),
                    Container(
                      width: 151,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Color(0XFFDAE1FF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.only(
                          left: 12,
                          right: 12,
                          top: 4,
                          bottom: 4,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.verified,
                              color: Color(0XFF003FA4),
                              size: 15,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Standard Account',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0XFF003FA4),
                                letterSpacing: 0.12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    CircleAvatar(
                      backgroundColor: Color(0XFF0033CC),
                      radius: 60,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.add_a_photo,
                          size: 50,
                          color: Color(0XFFFFFFFF),
                        ),
                      ),
                    ),

                    SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0XFFC5C6CF),
                          width: 0.5,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.only(
                          left: 16,
                          right: 16,
                          top: 6,
                          bottom: 6,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'PENGATURAN',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0Xff44474E),
                                letterSpacing: 0.6,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Divider(),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              focusColor: Color(0XffC5C6CF),
                              title: Text(
                                'Pengaturan Akun',
                                style: TextStyle(fontSize: 12),
                              ),
                              leading: CircleAvatar(
                                radius: 25,
                                child: const Icon(
                                  Icons.settings_accessibility,
                                  color: Color(0XFF0050CC),
                                ),
                              ),

                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PengaturanAkun(),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 4),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              focusColor: Color(0XffC5C6CF),
                              title: Text(
                                'Keamanan',
                                style: TextStyle(fontSize: 12),
                              ),
                              leading: CircleAvatar(
                                radius: 25,
                                child: const Icon(
                                  Icons.security_outlined,
                                  color: Color(0XFF0050CC),
                                ),
                              ),

                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Keamanan(),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 4),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              focusColor: Color(0XffC5C6CF),
                              title: Text(
                                'Pusat Bantuan',
                                style: TextStyle(fontSize: 12),
                              ),
                              leading: CircleAvatar(
                                radius: 25,
                                child: const Icon(
                                  Icons.question_mark_outlined,
                                  color: Color(0XFF0050CC),
                                ),
                              ),

                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PusatBantuan(),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 4),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              focusColor: Color(0XffC5C6CF),
                              title: Text(
                                'Tema aplikasi',
                                style: TextStyle(fontSize: 12),
                              ),
                              leading: CircleAvatar(
                                radius: 25,
                                child: const Icon(
                                  Icons.color_lens_outlined,
                                  color: Color(0XFF0050CC),
                                ),
                              ),

                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (contex) => TemaAplikasi(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 233, 16, 16),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        // _simpanTransaksi();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.exit_to_app, size: 30),
                          SizedBox(width: 8),
                          const Text(
                            "KELUAR DARI APLIKASI",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'SintakQu App Version 1.0.0',
                      style: TextStyle(fontSize: 10, color: Color(0xff75777F)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
