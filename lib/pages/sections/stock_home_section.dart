part of '../homepage.dart';

class _StockHomeSection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 4,
            children: [
              Expanded(child: SubtitleText(text: 'Kesehatan Stok')),
              RegulerText(text: 'Kelola produk', color: AppColors.primary),
            ],
          ),
          RegulerText(text: 'Pantau ketersediaan dari 876 produk', size: 12),
          Row(
            spacing: 12,
            children: [
              _buildCard(value: '7 stock menipis', color: AppColors.warning),
              _buildCard(value: '3 stock menipis', color: AppColors.danger),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required String value, required Color color}) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: RegulerText.semiBold(value, color: color),
      ),
    );
  }
}
