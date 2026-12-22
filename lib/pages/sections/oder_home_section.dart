part of '../homepage.dart';

class _OrderHomeSection extends StatelessWidget {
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
              Expanded(child: SubtitleText(text: 'Total Order')),
              RegulerText(text: 'Lihat semua', color: AppColors.primary),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 4,
            children: [_buildItem(), Divider(), _buildItem()],
          ),
        ],
      ),
    );
  }

  Widget _buildItem() {
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              RegulerText.semiBold('#ORD-123'),
              RegulerText(text: 'Tunai - 10.10 - Selesai'),
            ],
          ),
        ),
        SubtitleText(text: 'Rp. 100.000'),
      ],
    );
  }
}
