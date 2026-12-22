
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Appointments',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('bookings')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFB3262D),
                        ),
                      );
                    }

                    if (snapshot.hasError) {
                      return const Center(
                        child: Text('Something went wrong'),
                      );
                    }

                    if (!snapshot.hasData ||
                        snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text('No appointments found'),
                      );
                    }

                    final bookings = snapshot.data!.docs;

                    return ListView.builder(
                      itemCount: bookings.length,
                      itemBuilder: (context, index) {
                        final data = bookings[index].data()
                            as Map<String, dynamic>;

                        final userId = data['userId'] ?? '';

                        return Container(
                          margin: const EdgeInsets.only(bottom: 15),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.two_wheeler,
                                    color: Color(0xFFB3262D),
                                    size: 28,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      data['bikeModel'] ?? '',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    data['status'] ?? 'Pending',
                                    style: const TextStyle(
                                      color: Color(0xFFB3262D),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              const Divider(height: 25),

                              FutureBuilder<DocumentSnapshot>(
                                future: FirebaseFirestore.instance
                                    .collection('users')
                                    .doc(userId)
                                    .get(),
                                builder: (context, userSnapshot) {
                                  if (userSnapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return const Text(
                                      'Loading customer details...',
                                    );
                                  }

                                  if (!userSnapshot.hasData ||
                                      !userSnapshot.data!.exists) {
                                    return const Text(
                                      'Customer details unavailable',
                                    );
                                  }

                                  final userData =
                                      userSnapshot.data!.data()
                                          as Map<String, dynamic>;

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Customer: ${userData['name'] ?? ''}',
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Phone: ${userData['phone'] ?? ''}',
                                      ),
                                    ],
                                  );
                                },
                              ),

                              const SizedBox(height: 12),

                              Text(
                                'Service: ${data['service'] ?? ''}',
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month,
                                    size: 18,
                                    color: Color(0xFFB3262D),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    data['date'] is Timestamp
                                        ? (data['date'] as Timestamp)
                                            .toDate()
                                            .toString()
                                            .split(' ')[0]
                                        : '',
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.access_time,
                                    size: 18,
                                    color: Color(0xFFB3262D),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(data['time'] ?? ''),
                                ],
                              ),

                              const SizedBox(height: 18),

                              if ((data['status'] ?? 'Pending') ==
                                  'Pending')
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          await FirebaseFirestore
                                              .instance
                                              .collection('bookings')
                                              .doc(bookings[index].id)
                                              .update({
                                            'status': 'Accepted',
                                          });
                                        },
                                        style:
                                            ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFFB3262D),
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Accept'),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () async {
                                          await FirebaseFirestore
                                              .instance
                                              .collection('bookings')
                                              .doc(bookings[index].id)
                                              .update({
                                            'status': 'Rejected',
                                          });
                                        },
                                        child: const Text('Reject'),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
