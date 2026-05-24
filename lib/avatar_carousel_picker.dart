import 'dart:io';

import 'package:flutter/material.dart';
import 'package:avatar_carousel_picker/avatar_item.dart';

class AvatarCarouselPicker extends StatefulWidget {
  /// Accepts:
  /// - List<String>
  /// - List<AvatarItem>
  final List<dynamic> avatars;

  final int selectedIndex;

  /// Optional custom selected image
  final String? customAvatarPath;
  final BoxFit imageFit;
  final ValueChanged<int> onChanged;
  final int initialIndex;
  final VoidCallback? onAddCustomAvatar;

  final double avatarWidth;
  final double avatarHeight;
  final double itemSpacing;

  final double viewportFraction;

  final Color indicatorColor;

  final Color selectedBorderColor;

  final double borderRadius;

  final double selectedBorderWidth;

  const AvatarCarouselPicker({
    super.key,
    required this.avatars,
    required this.selectedIndex,
    required this.onChanged,
    this.customAvatarPath,
    this.onAddCustomAvatar,
    this.avatarWidth = 120,
    this.avatarHeight = 120,
    this.viewportFraction = 0.35,
    this.indicatorColor = Colors.blue,
    this.selectedBorderColor = Colors.blue,
    this.borderRadius = 20,
    this.initialIndex = 0,
    this.selectedBorderWidth = 3,
    this.imageFit = BoxFit.cover,
    this.itemSpacing = 8,
  });

  @override
  State<AvatarCarouselPicker> createState() => _AvatarCarouselPickerState();
}

class _AvatarCarouselPickerState extends State<AvatarCarouselPicker> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
      initialPage: widget.initialIndex.clamp(0, widget.avatars.length - 1),
    );
  }

  @override
  void didUpdateWidget(covariant AvatarCarouselPicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _pageController.animateToPage(
        widget.selectedIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Normalize input (String OR AvatarItem)
  List<AvatarItem> get _baseAvatars {
    return widget.avatars.map((e) {
      if (e is String) {
        return AvatarItem.asset(e);
      }
      return e as AvatarItem;
    }).toList();
  }

  /// Add custom avatar at end if available
  List<AvatarItem> get _allAvatars {
    if (widget.customAvatarPath == null || widget.customAvatarPath!.isEmpty) {
      return _baseAvatars;
    }

    return [..._baseAvatars, AvatarItem.file(widget.customAvatarPath!)];
  }

  Widget _buildAvatar(AvatarItem avatar, bool isSelected) {
    Widget image;

    switch (avatar.type) {
      case AvatarSourceType.asset:
        image = Image.asset(avatar.path, fit: widget.imageFit);
        break;

      case AvatarSourceType.file:
        image = Image.file(File(avatar.path), fit: widget.imageFit);
        break;

      case AvatarSourceType.network:
        image = Image.network(avatar.path, fit: widget.imageFit);
        break;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: isSelected
              ? Border.all(
                  color: widget.selectedBorderColor,
                  width: widget.selectedBorderWidth,
                )
              : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            isSelected ? widget.borderRadius - 3 : widget.borderRadius,
          ),
          child: SizedBox.expand(child: image),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatars = _allAvatars;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TriangleIndicator(color: widget.indicatorColor),

        const SizedBox(height: 16),

        SizedBox(
          height: widget.avatarHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: avatars.length,
            onPageChanged: widget.onChanged,
            itemBuilder: (context, index) {
              final avatar = avatars[index];
              final isSelected = index == widget.selectedIndex;

              return AnimatedContainer(
                margin: EdgeInsets.only(left: 10),
                duration: const Duration(milliseconds: 200),
                width: widget.avatarWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
                child: _buildAvatar(avatar, isSelected),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        Transform.rotate(
          angle: 3.14159,
          child: _TriangleIndicator(color: widget.indicatorColor),
        ),

        if (widget.onAddCustomAvatar != null) ...[
          const SizedBox(height: 20),
          TextButton(
            onPressed: widget.onAddCustomAvatar,
            child: const Text('Add Custom Avatar'),
          ),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

/// Triangle indicator widget
class _TriangleIndicator extends StatelessWidget {
  final Color color;

  const _TriangleIndicator({required this.color});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _TriangleClipper(),
      child: Container(width: 24, height: 12, color: color),
    );
  }
}

/// Triangle clipper
class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height);
    path.lineTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
