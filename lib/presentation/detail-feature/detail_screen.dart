import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/bg_app.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Rumah Minimalis'),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        body: Column(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Container(
                margin: const EdgeInsets.all(16.0),
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.3,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Image.network(
                  'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=400',
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Text(
                      'Jl. Raya Cikarang Barat No. 123, Kabupaten Bekasi',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    Gap(16),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    Gap(8),
                    Divider(color: Colors.grey.shade400, thickness: 0.5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Facilities',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'See All',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xDF736256),
                            ),
                          ),
                        ),
                      ],
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 1.2,
                          ),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        final facilities = [
                          {'name': 'Wifi', 'icon': Icons.wifi},
                          {'name': 'Ac', 'icon': Icons.ac_unit},
                          {'name': 'Lemari', 'icon': Icons.kitchen},
                          {'name': 'Kulkas', 'icon': Icons.free_breakfast},
                          {'name': 'Kasur', 'icon': Icons.bed},
                          {'name': 'Televisi', 'icon': Icons.tv},
                        ];
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Color(0xDF736256),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                facilities[index]['icon'] as IconData,
                                size: 24,
                                color: Colors.white,
                              ),
                              Gap(8),
                              Text(
                                facilities[index]['name'] as String,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Gap(16),
                    Divider(color: Colors.grey.shade400, thickness: 0.5),
                    Gap(8),
                    Row(
                      children: [
                        Icon(Icons.star, size: 24, color: Colors.yellow),
                        Text(
                          '4.8',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Gap(8),
                        Text(
                          'Penilaian Pelanggan',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Gap(16),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundImage: NetworkImage(
                                      'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=400',
                                    ),
                                  ),
                                  Gap(8),
                                  Text('username ${index + 1}', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),),
                                ],
                              ),
                              Gap(8),
                              StarRating(
                                rating: 4.8,
                                mainAxisAlignment: MainAxisAlignment.start,
                              ),
                              Gap(8),
                              Text(
                                'lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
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
    );
  }
}
