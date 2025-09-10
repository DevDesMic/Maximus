import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: Text(
          "Accounts",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _accountCard(),
            const SizedBox(height: 20),
            _transactionTabs(),
            const SizedBox(height: 15),
            _transactionHeader(),
            const SizedBox(height: 10),
            _transactionItem(
              icon: Icons.music_note,
              title: 'Spotify',
              subtitle: 'Services',
              amount: '-\$12.00',
              color: Colors.red,
              logo:
                  'https://upload.wikimedia.org/wikipedia/commons/2/26/Spotify_logo_with_text.svg',
            ),
            const SizedBox(height: 10),
            _transactionItem(
              icon: Icons.account_balance_wallet,
              title: 'X',
              subtitle: 'Services',
              amount: '+\$80',
              color: Colors.green,
              logo:
                  'https://upload.wikimedia.org/wikipedia/commons/5/53/X_logo_2023.svg',
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text(
                "Insan",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Switch Account",
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text("Available Balance", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Row(
            children: const [
              Icon(Icons.attach_money, size: 32),
              SizedBox(width: 5),
              Text(
                "2500",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // ✅ FIXED: put action buttons in a Row
          Row(
            children: [
              _actionButton(Icons.add, "Top Up"),
              const SizedBox(width: 10),
              _actionButton(Icons.arrow_upward, "Transfer"),
              const SizedBox(width: 10),
              _actionButton(Icons.history, "History"),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _actionButton(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20),
            const SizedBox(height: 5),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _transactionTabs() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          _tabItem("Transaction", isActive: true),
          _tabItem("Receipts"),
          _tabItem("Quotation"),
        ],
      ),
    );
  }

  Widget _tabItem(String label, {bool isActive = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.grey.shade300 : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _transactionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Today, 9 Feb 2025",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Icon(Icons.download_rounded),
      ],
    );
  }

  Widget _transactionItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required Color color,
    required String logo,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Image.network(
            logo,
            height: 30,
            width: 30,
            errorBuilder: (context, error, stackTrace) {
              return Icon(icon, color: Colors.grey, size: 30);
            },
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
