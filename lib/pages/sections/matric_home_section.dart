part of '../homepage.dart';

class _MatricHomeSection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Row(
                spacing: 16,
                children: [
                  Expanded(child: _buildlabel('Total Penjualan')),
                  RegulerText.semiBold('Semua waktu', size: 12),
                ],
              ),
              HeadingText(text: 'Rp. 1.000.000'),
            ],
          ),
          Divider(),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    _buildlabel('Transaksi'),
                    SubtitleText(text: '300.000'),
                  ],
                ),
              ),
              SizedBox(height: 42, child: VerticalDivider()),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    _buildlabel('Produk'),
                    SubtitleText(text: '888'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  RegulerText _buildlabel(String text) => RegulerText(text: text, size: 12);
}
