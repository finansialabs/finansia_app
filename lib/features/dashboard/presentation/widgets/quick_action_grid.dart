import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/quick_action_data.dart';
import '../../../kpr/presentation/pages/kpr_calculator_page.dart'; // ✅ IMPORT ROUTING KPR

class QuickActionGrid extends StatefulWidget {
  const QuickActionGrid({super.key});

  @override
  State<QuickActionGrid> createState() => _QuickActionGridState();
}

class _QuickActionGridState extends State<QuickActionGrid> {
  bool _isExpanded = false;

  // ✅ KPR disisipkan di Index ID '5'
  final List<QuickActionData> _actions = [
    const QuickActionData(
        id: '1',
        icon: Icons.download_rounded,
        label: "Pemasukan",
        color: Colors.green),
    const QuickActionData(
        id: '2',
        icon: Icons.upload_rounded,
        label: "Pengeluaran",
        color: Colors.red),
    const QuickActionData(
        id: '3',
        icon: Icons.swap_horiz_rounded,
        label: "Transfer",
        color: Colors.blue),
    const QuickActionData(
        id: '4',
        icon: Icons.account_balance_wallet_rounded,
        label: "Dompet",
        color: Colors.purple),
    const QuickActionData(
        id: '5',
        icon: Icons.real_estate_agent_rounded,
        label: "KPR",
        color: Colors.orange), // ✅ MENU KPR
    const QuickActionData(
        id: '6',
        icon: Icons.bar_chart_rounded,
        label: "Laporan",
        color: Colors.teal),
    const QuickActionData(
        id: '7',
        icon: Icons.receipt_long_rounded,
        label: "Tagihan",
        color: Colors.amber),
    const QuickActionData(
        id: '8',
        icon: Icons.document_scanner_rounded,
        label: "AI Scan",
        color: Colors.indigo),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      final item = _actions.removeAt(oldIndex);
      _actions.insert(newIndex, item);
    });
  }

  void _handleActionTap(QuickActionData item) {
    // ✅ LOGIKA NAVIGASI
    if (item.label == "KPR") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const KprCalculatorPage()),
      );
    }
    // TODO: Tambahkan navigasi modul lain di sini nanti
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Aksi Cepat",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.neutral900),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      child: _isExpanded
                          ? const Text(
                              "Tekan lama dan geser untuk memindahkan",
                              style: TextStyle(
                                  fontSize: 11, color: AppColors.textSecondary),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            )
                          : const SizedBox.shrink(),
                    )
                  ],
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                child: Text(
                  _isExpanded ? "Tutup" : "Lihat Semua",
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedSize(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            child: GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
                mainAxisSpacing: 16,
                crossAxisSpacing: 8,
              ),
              itemCount: _isExpanded ? _actions.length : 4,
              itemBuilder: (context, index) => _buildDraggableActionItem(index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableActionItem(int index) {
    final item = _actions[index];
    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => true,
      onAcceptWithDetails: (details) => _onReorder(details.data, index),
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;
        return LongPressDraggable<int>(
          data: index,
          feedback: Material(
            color: Colors.transparent,
            child: Transform.scale(
              scale: 1.1,
              child: _buildActionIcon(item, isHovered: true),
            ),
          ),
          childWhenDragging: Opacity(
            opacity: 0.3,
            child: _buildActionIcon(item, isHovered: false),
          ),
          child: _buildActionIcon(item, isHovered: isHovered),
        );
      },
    );
  }

  Widget _buildActionIcon(QuickActionData item, {required bool isHovered}) {
    return GestureDetector(
      onTap: () => _handleActionTap(item), // ✅ TRIGGER NAVIGASI DI SINI
      child: Container(
        decoration: BoxDecoration(
          color: isHovered ? AppColors.neutral200 : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: item.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(item.icon, color: item.color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: AppColors.neutral700,
                  fontSize: 11,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
