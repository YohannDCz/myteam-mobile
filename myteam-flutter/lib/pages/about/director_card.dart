import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/content.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// A director's card. The round button flips it between the portrait and the
/// director's quote, as the design asks for.
class DirectorCard extends StatefulWidget {
  const DirectorCard(this.director, {super.key});

  final DirectorData director;

  @override
  State<DirectorCard> createState() => _DirectorCardState();
}

class _DirectorCardState extends State<DirectorCard> {
  bool _showQuote = false;

  static const _cardMinHeight = 253.0;
  static const _buttonSize = 56.0;
  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final director = widget.director;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Stack(
        children: [
          // The card grows with its content; the button overlaps its bottom edge.
          Padding(
            padding: const EdgeInsets.only(bottom: _buttonSize / 2),
            child: AnimatedContainer(
              duration: _duration,
              constraints: const BoxConstraints(minHeight: _cardMinHeight),
              width: double.infinity,
              color: _showQuote ? AppColors.drawerGreen : AppColors.deepJungleGreen,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, _buttonSize),
              child: AnimatedSize(
                duration: _duration,
                alignment: Alignment.topCenter,
                child: AnimatedSwitcher(
                  duration: _duration,
                  layoutBuilder: (current, previous) => current ?? const SizedBox.shrink(),
                  child: _showQuote
                      ? _Quote(director, key: const ValueKey('quote'))
                      : _Portrait(director, key: const ValueKey('portrait')),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Semantics(
                button: true,
                label: _showQuote ? 'Hide ${director.name}’s details' : 'Show ${director.name}’s details',
                child: Material(
                  shape: const CircleBorder(),
                  color: _showQuote ? AppColors.rapturesBlue : AppColors.coral,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() => _showQuote = !_showQuote),
                    child: SizedBox.square(
                      dimension: _buttonSize,
                      child: Center(
                        child: AnimatedRotation(
                          turns: _showQuote ? 0.125 : 0,
                          duration: _duration,
                          child: SvgPicture.asset('assets/icons/icon-cross.svg', width: 16, height: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait(this.director, {super.key});

  final DirectorData director;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.avatarRing),
          child: CircleAvatar(radius: 46, backgroundImage: AssetImage(director.avatar)),
        ),
        const SizedBox(height: 16),
        Text(director.name, style: AppTextStyles.h3.copyWith(color: AppColors.rapturesBlue)),
        Text(director.role, style: AppTextStyles.role),
      ],
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote(this.director, {super.key});

  final DirectorData director;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(director.name, style: AppTextStyles.h3.copyWith(color: AppColors.rapturesBlue)),
        const SizedBox(height: 8),
        Text(director.quote, textAlign: TextAlign.center, style: AppTextStyles.body2),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16,
          children: [
            Semantics(label: 'Twitter', child: SvgPicture.asset('assets/icons/icon-twitter.svg')),
            Semantics(label: 'LinkedIn', child: SvgPicture.asset('assets/icons/icon-linkedin.svg')),
          ],
        ),
      ],
    );
  }
}
