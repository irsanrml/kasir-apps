import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/qty_selector.dart';
import 'package:tugas5/components/reguler_text.dart';
import 'package:tugas5/components/subtitle_text.dart';
import 'package:tugas5/model/produk_model.dart';

class KartuProduk extends StatelessWidget {
  const new({
    super.key,
    this.isProductPage = false,
    required this.data,
    this.quantity = 1,
  });

  final bool isProductPage;
  final ProdukModel data;
  final double quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.secondary.withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image.network(
                  'https://picsum.org/id/1001158676/800/600.jpg',
                ),
              ),
            ),
          ),
          SizedBox(height: 4),
          RegulerText(
            text: data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 2),
          SubtitleText(
            text:
                '${NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0).format(data.price)}/${data.unit}',
          ),
          QuantitySelector(),
        ],
      ),
    );
  }
}
