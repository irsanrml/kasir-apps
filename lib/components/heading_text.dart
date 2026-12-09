import 'package:material_ui/material_ui.dart';
import 'package:tugas5/extensions/theme_extension.dart';

class HeadingText extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    this.color,
    this.size,
    this.textAlign,
    this.weight,
  });

  final String text;
  final Color? color;
  final double? size;
  final TextAlign? textAlign;
  final FontWeight? weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.theme.textTheme.headlineSmall?.copyWith(
        fontSize: size,
        color: color,
        fontWeight: weight,
      ),
    );
  }
}
