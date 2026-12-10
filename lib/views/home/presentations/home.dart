import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Color(0xFFE8F0FE),
              child: Icon(Icons.person),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hallo...',
                  style: TextStyle(
                    letterSpacing: 0.12,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color(0xFF44474E),
                  ),
                ),
                Text(
                  'user name',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0XFF181c1e),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 16, right: 16),
              child: Container(
                width: double.infinity,
                height: 165,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF001A41), Color(0xFF0050CC)],
                    stops: [0.0, 1.0],
                  ),
                ),
              ),
            ),
            SizedBox(height: 11),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 16, right: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                            spreadRadius: 0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.only(left: 10, right: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Spacer(),
                            Text(
                              "Pengeluaran hari ini",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF44474E),
                                fontSize: 12,
                              ),
                            ),
                            Spacer(),
                            Text(
                              '1.000.000',

                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                color: Color(0xFF0050CC),
                              ),
                            ),
                            Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 11),

                  Expanded(
                    child: Container(
                      width: 170.5,
                      height: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC07024),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(14),
                          bottomRight: Radius.circular(12),
                          topLeft: Radius.circular(14),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                            spreadRadius: 0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.only(left: 5),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(9),
                          topLeft: Radius.circular(9),
                          bottomRight: Radius.circular(12),
                        ),
                        child: Container(
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Spacer(),
                              Row(
                                children: const [
                                  SizedBox(width: 16),
                                  Icon(
                                    Icons.loyalty,
                                    color: Color(0xFFC07024),
                                    size: 13.32,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Minggu ini',
                                    style: TextStyle(
                                      color: Color(0xFFC07024),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Spacer(),
                                ],
                              ),
                              const Spacer(),

                              Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Text(
                                  '1.200.000',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFFC07024),
                                  ),
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
