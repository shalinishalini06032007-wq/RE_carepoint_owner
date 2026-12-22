
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryColor = Color(0xFFB3262D);
  static const Color backgroundColor = Color(0xFFF5F1E8);

  String formatBookingDate(dynamic date) {
    if (date is Timestamp) {
      final bookingDate = date.toDate();
      return '${bookingDate.day}/${bookingDate.month}/${bookingDate.year}';
    }

    return 'Date not specified';
  }

  Widget statCard({
    required String title,
    required IconData icon,
    required Widget value,
  }) {
    return Expanded(
      child: Container(
        height: 115,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: primaryColor, size: 25),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 5),
            value,
          ],
        ),
      ),
    );
  }

  Widget appointmentCard(Map<String, dynamic> data) {
    final status = data['status'] ?? 'Pending';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
               Icon(
                Icons.two_wheeler,
                color: primaryColor,
                size: 25,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  data['service'] ?? 'Service',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: status == 'Pending'
                      ? Colors.orange.shade100
                      : Colors.green.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: status == 'Pending'
                        ? Colors.orange.shade900
                        : Colors.green.shade800,
                  ),
                ),
              ),
            ],
          ),
           SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.motorcycle,
                size: 17,
                color: Colors.grey,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  data['bikeModel'] ?? 'Bike not specified',
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(
                Icons.calendar_month,
                size: 17,
                color: Colors.grey,
              ),
              SizedBox(width: 7),
              Text(
                formatBookingDate(data['date']),
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 12),
          // Customer Arrival Time
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 18,
                  color: primaryColor,
                ),
                SizedBox(width: 8),
                Text(
                  data['time']?.toString() ?? 'Time not specified',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ROYAL ENFIELD',
                            style: TextStyle(
                              color: Colors.white70,
                              letterSpacing: 2,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 12),
                           Text(
                            'Welcome back!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Here's what's happening in your showroom.",
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.two_wheeler,
                      color: Colors.white,
                      size: 65,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Text(
                'Dashboard Overview',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 14),
              Row(
                children: [
                  statCard(
                    title: 'Bookings',
                    icon: Icons.calendar_month,
                    value: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('bookings')
                          .snapshots(),
                      builder: (context, snapshot) {
                        return Text(
                          snapshot.hasData
                              ? '${snapshot.data!.docs.length}'
                              : '...',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 12),
                  statCard(
                    title: 'Customers',
                    icon: Icons.people,
                    value: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('users')
                          .snapshots(),
                      builder: (context, snapshot) {
                        return Text(
                          snapshot.hasData
                              ? '${snapshot.data!.docs.length}'
                              : '...',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
               SizedBox(height: 12),
              // Pending Appointments
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('bookings')
                    .where('status', isEqualTo: 'Pending')
                    .snapshots(),
                builder: (context, snapshot) {
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color:  Color(0xFFFBE2E0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:  Icon(
                            Icons.pending_actions,
                            color: primaryColor,
                            size: 26,
                          ),
                        ),
                         SizedBox(width: 14),
                         Expanded(
                          child: Text(
                            'Pending Appointments',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          snapshot.hasData
                              ? '${snapshot.data!.docs.length}'
                              : '...',
                          style:  TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
               SizedBox(height: 25),
               Text(
                'Latest Appointments',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 5),
               Text(
                'Recently received service bookings',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
               SizedBox(height: 14),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('bookings')
                    .orderBy('createdAt', descending: true)
                    .limit(2)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return  Center(
                      child: CircularProgressIndicator(
                        color: primaryColor,
                      ),
                    );
                  }
                  if (snapshot.hasError) {
                    return  Text('Something went wrong');
                  }
                  final bookings = snapshot.data?.docs ?? [];

                  if (bookings.isEmpty) {
                    return Container(
                      width: double.infinity,
                      padding:  EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child:  Column(
                        children: [
                          Icon(
                            Icons.event_busy,
                            size: 40,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text('No appointments yet'),
                        ],
                      ),
                    );
                  }
                  return Container(
                    width: double.infinity,
                    padding:  EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: bookings.map((doc) {
                        final data =
                            doc.data() as Map<String, dynamic>;

                        return Padding(
                          padding:  EdgeInsets.only(bottom: 10),
                          child: appointmentCard(data),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
               SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
