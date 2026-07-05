import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text("Prediction History"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection("history")
            .orderBy("createdAt", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No prediction history yet",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          final histories = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: histories.length,

            itemBuilder: (context, index) {

              final item =
                  histories[index].data() as Map<String, dynamic>;

              final bool highRisk =
                  item["result"] == "High Risk";

              final Timestamp timestamp =
                  item["createdAt"];

              final DateTime date =
                  timestamp.toDate();

              return Container(
                margin: const EdgeInsets.only(bottom: 18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                    ),
                  ],
                ),

                child: ListTile(
                  contentPadding: const EdgeInsets.all(18),

                  leading: CircleAvatar(
                    radius: 28,

                    backgroundColor:
                        (highRisk ? Colors.red : Colors.green)
                            .withOpacity(0.15),

                    child: Icon(
                      highRisk
                          ? Icons.warning
                          : Icons.check_circle,

                      color:
                          highRisk ? Colors.red : Colors.green,
                    ),
                  ),

                  title: Text(
                    item["result"],

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    DateFormat("dd MMM yyyy")
                        .format(date),
                  ),

                  trailing: Text(
                    "${item["probability"]}%",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color:
                          highRisk ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}