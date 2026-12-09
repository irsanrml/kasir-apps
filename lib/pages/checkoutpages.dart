import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/reguler_form_input.dart';
import 'package:tugas5/components/subtitle_text.dart';
import 'package:tugas5/extensions/currency_extension.dart';
import 'package:tugas5/providers/cart_provider.dart';

import '../components/reguler_text.dart';
part 'sections/item_checkout_sections.dart';
part 'sections/bottom_sheet_payment_sections.dart';
part 'sections/bottom_sheet_discount_sections.dart';

class CheckoutPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Pesanan')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                SubtitleText(text: 'Pesanan'),
                InkWell(
                  child: SubtitleText(
                    text: '+ Diskon',
                    color: AppColors.primary,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return _BottomSheetDiscountSection();
                      },
                    );
                  },
                ),
              ],
            ),
            Divider(),
            _ItemCheckoutSection(),
            Divider(),
            SubtitleText(text: 'Detail Transaksi'),
            Divider(),
            Column(
              spacing: 8,
              children: [
                _buildTile(title: 'Jumlah pesanan', value: '${cart.totalQty}'),
                _buildTile(
                  title: 'Subtotal',
                  value: cart.subtotalPrice.currency,
                ),
                _buildTile(title: 'Pajak', value: cart.pajak.currency),
                _buildTile(title: 'Diskon', value: 'Rp. 0'),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                RegulerText.semiBold('Estimasi Tagihan'),
                RegulerText.semiBold(cart.totalPrice.currency),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Batalkan'),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Draft'),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) {
                      return _BottomSheetPaymentSection();
                    },
                  );
                },
                child: Text('Lanjutkan'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTile({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12,
      children: [
        RegulerText(text: title),
        RegulerText.semiBold(value),
      ],
    );
  }
}
