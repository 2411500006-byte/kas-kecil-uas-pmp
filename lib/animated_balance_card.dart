import 'package:flutter/material.dart';

class AnimatedBalanceCard extends StatefulWidget {
  final double saldo;
  const AnimatedBalanceCard({super.key, required this.saldo});

  @override
  State<AnimatedBalanceCard> createState() => _AnimatedBalanceCardState();
}

class _AnimatedBalanceCardState extends State<AnimatedBalanceCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        width: double.infinity,
        height: _expanded ? 150 : 110,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _expanded ? Colors.teal : Colors.teal.shade700,
          borderRadius: BorderRadius.circular(_expanded ? 24 : 16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Total Saldo",
                style: TextStyle(color: Colors.white70)),
            Text(
              "Rp ${widget.saldo.toStringAsFixed(0)}",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
            if (_expanded)
              const Text("Ketuk lagi untuk mengecilkan",
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}