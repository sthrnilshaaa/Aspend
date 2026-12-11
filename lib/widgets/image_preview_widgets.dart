import 'dart:io';
import 'package:flutter/material.dart';
import '../core/const/app_dimensions.dart';

class ImagePreviewWithInteraction extends StatefulWidget {
  final String imagePath;
  const ImagePreviewWithInteraction({super.key, required this.imagePath});

  @override
  State<ImagePreviewWithInteraction> createState() =>
      _ImagePreviewWithInteractionState();
}

class _ImagePreviewWithInteractionState
    extends State<ImagePreviewWithInteraction>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) =>
                FullScreenImageDialog(imagePath: widget.imagePath),
          );
        },
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Hero(
            tag: widget.imagePath,
            child: Container(
              margin: const EdgeInsets.only(right: AppDimensions.paddingSmall),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusSmall),
                image: DecorationImage(
                  image: FileImage(File(widget.imagePath)),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FullScreenImageDialog extends StatelessWidget {
  final String imagePath;
  const FullScreenImageDialog({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    // Single-image callers (e.g. the compact 100x100 preview above) still
    // get the plain single-image viewer; multi-image attachment rows use
    // [FullScreenImageGallery] below instead so they can swipe between them.
    return FullScreenImageGallery(imagePaths: [imagePath], initialIndex: 0);
  }
}

/// Swipeable full-screen viewer for a transaction's attachment photos.
/// Opened with the tapped photo's index so it starts on the right one.
class FullScreenImageGallery extends StatefulWidget {
  final List<String> imagePaths;
  final int initialIndex;

  const FullScreenImageGallery({
    super.key,
    required this.imagePaths,
    this.initialIndex = 0,
  });

  @override
  State<FullScreenImageGallery> createState() =>
      _FullScreenImageGalleryState();
}

class _FullScreenImageGalleryState extends State<FullScreenImageGallery> {
  late final PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.imagePaths.length - 1);
    _controller = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final multiple = widget.imagePaths.length > 1;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.imagePaths.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final path = widget.imagePaths[i];
              return GestureDetector(
                onTap: () => Navigator.pop(context),
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: Center(
                    child: Hero(
                      tag: path,
                      child: Image.file(
                        File(path),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          if (multiple)
            Positioned(
              bottom: 32,
              child: Text(
                '${_index + 1} / ${widget.imagePaths.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.close,
                  color: Colors.white, size: AppDimensions.iconSizeXLarge + 2),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
