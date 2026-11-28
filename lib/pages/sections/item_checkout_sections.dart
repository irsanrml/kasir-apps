part of '../checkoutpages.dart';

class _ItemCheckoutSection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Row(
          spacing: 12,
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.white.withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image.network(
                  'https://picsum.org/id/61665491/800/600.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  RegulerText.semiBold('Jeruk Mandarin'),
                  RegulerText(text: '60.000 / kg'),
                ],
              ),
            ),
            InkWell(
              onTap: () {},
              child: Icon(LucideIcons.squareMinus, color: AppColors.danger),
            ),
            RegulerText.semiBold('1'),
            InkWell(
              onTap: () {},
              child: Icon(LucideIcons.squarePlus, color: AppColors.primary),
            ),
          ],
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 12);
      },
      itemCount: 2,
    );
  }
}
