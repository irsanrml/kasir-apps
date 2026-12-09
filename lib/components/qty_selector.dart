import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/components.dart';
//import 'package:tugas5/model/cart_item_model.dart';
import 'package:tugas5/model/produk_model.dart';
import 'package:tugas5/providers/cart_provider.dart';

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({super.key, required this.data});

  final ProdukModel data;

  Null get toCart => null;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final quantity = cart.productQty(data.id);

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Tombol Minus
          IconButton(
            onPressed: quantity > 0
                ? () {
                    context.read<CartProvider>().removeFromCart(data.id);
                  }
                : null,
            icon: const Icon(LucideIcons.minus, color: Colors.white, size: 20),
          ),
          RegulerText.semiBold(
            quantity.toStringAsFixed(0),
            color: Colors.white,
          ),
          // Tombol Plus
          IconButton(
            onPressed: () {
              context.read<CartProvider>().addToCart(data.toCart());
            },
            icon: const Icon(LucideIcons.plus, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
