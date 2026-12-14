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
          crossAxisAlignment: CrossAxisAlignment.start,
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
                child: Padding(
                  padding: EdgeInsetsGeometry.only(right: 16, left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Total Pengeluaran Bulan Ini',
                            style: TextStyle(
                              letterSpacing: 0.12,
                              color: Color(0xB3FFFFFF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.visibility,
                              color: Color(0xB3FFFFFF),
                            ),
                          ),
                        ],
                      ),

                      Text(
                        'Rp.100.000.000',
                        style: TextStyle(
                          color: Color(0XFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.56,
                          fontSize: 28,
                        ),
                      ),
                      SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x1AFFFFFF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundColor: Color(0xFFFFDCC3),
                              radius: 8,
                              child: Icon(
                                Icons.star,
                                size: 10,
                                color: Color(0xFF0050CC),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Membership Level : Standard",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFFFFDCC3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
                              'Rp.1.000.000',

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
                                  'Rp.1.200.000',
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
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 16, right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Grafik Pengeluaran',
                    style: TextStyle(
                      color: Color(0xFF181C1E),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(color: Colors.amber),
                  ),
                  SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0XFFF1F4F7),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: InkWell(
                      onTap: () {},
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(
                              left: 20,
                              top: 10,
                              right: 20,
                              bottom: 5,
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.history, color: Color(0XFF0050CC)),
                                SizedBox(width: 8),
                                Text(
                                  "Daftar Pengeluaran Terakhir",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20,
                                    color: Color(0XFF181C1E),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 5,
                            separatorBuilder: (context, index) => Divider(
                              color: Colors.grey[400],
                              thickness: 1,
                              indent: 20,
                              endIndent: 20,
                            ),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 20,
                                  top: 10,
                                  right: 21,
                                  bottom: 10,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.shopping_basket,
                                      color: Color(0xFF0050CC),
                                    ),
                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'transaksi 1 example',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                          Text(
                                            'tanggalFormat',
                                            style: const TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 16),

                                    Text(
                                      "- Rp 500.000",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0XFFBA1A1A),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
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
