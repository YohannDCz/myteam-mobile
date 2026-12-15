import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Max width of the page content, so the layout stays readable on tablets
/// and on the web.
const double kContentMaxWidth = 560;

/// A full-width coloured band of a page. Its height follows its content;
/// [decorations] are drawn behind it and clipped to the band.
class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.color,
    required this.child,
    this.decorations = const [],
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 88),
  });

  final Color color;
  final Widget child;
  final List<Widget> decorations;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Stack(
        children: [
          ...decorations,
          Padding(
            padding: padding,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A decorative background pattern, hidden from screen readers.
class Pattern extends StatelessWidget {
  const Pattern(this.asset, {super.key});

  final String asset;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(child: SvgPicture.asset(asset));
}
