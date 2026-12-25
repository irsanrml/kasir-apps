import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/kartu_produk.dart';
import 'package:tugas5/components/reguler_form_input.dart';
import 'package:tugas5/components/reguler_text.dart';
import 'package:tugas5/helpers/database_helper.dart';
import 'package:tugas5/model/produk_model.dart';
import 'package:tugas5/pages/checkoutpages.dart';
import 'package:tugas5/pages/product.dart';
import 'package:tugas5/providers/cart_provider.dart';

class KasirPage extends StatefulWidget {
  const new({super.key});

  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  final searchController = TextEditingController();

  final List<ProdukModel> products = [
    ProdukModel(
      id: 1,
      productId:'SKU-001',
      image: 'https://picsum.org/id/1001158676/800/600.jpg',
      name: 'Kentang Premium',
      price: 5000,
      unit: 'Kg',
    ),
    ProdukModel(
      id: 2,
      productId:'SKU-002',
      image: 'https://picsum.org/id/61665491/800/600.jpg',
      name: 'Jeruk Santang',
      price: 30000,
      unit: 'Kg',
    ),
    ProdukModel(
      id: 3,
      productId:'SKU-003',
      image: 'https://picsum.org/id/1000571532/800/600.jpg',
      name: 'Tomat',
      price: 1000,
      unit: 'Ons',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Kasir'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductPage()),
                );
              },
              icon: Icon(LucideIcons.package),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegulerFormInput(
              controller: searchController,
              hintText: 'Search by product name or SKU',
              icon: Icon(LucideIcons.search, size: 22),
            ),
          ),
          Expanded(
            child: FutureBuilder(future: DatabaseHelper.instance.readProducts(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              final products = snapshot.data ?? [];
              if (products.isEmpty) {
                return Center(
                  child: RegulerText(
                    text: 'Data tidak ditemukan.',
                    textAlign: TextAlign.center,
                    ),
                    );
              
            }

            return GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return KartuProduk(
                  data: product,
                  quantity: cart.productQty(product.id),
                  onRefresh: (){},
                );
              },
            );
            },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.items.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutPage()),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        Icon(LucideIcons.shoppingCart, color: AppColors.white),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RegulerText.semiBold(
                                '${cart.items.length} Item',
                                color: AppColors.white,
                              ),
                              RegulerText.semiBold(
                                NumberFormat.currency(
                                  locale: 'id',
                                  symbol: 'Rp',
                                ).format(cart.subtotalPrice),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                        Icon(LucideIcons.chevronsRight, color: AppColors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
