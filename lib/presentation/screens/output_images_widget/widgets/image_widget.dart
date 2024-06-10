part of '../output_images_part.dart';

class ImageWidget extends StatefulWidget {
  const ImageWidget({
    super.key,
    required this.photoModel,
  });

  final PhotoModel photoModel;

  @override
  State<ImageWidget> createState() => _ImageWidgetState();
}

class _ImageWidgetState extends State<ImageWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = ColorTween(begin: AppColors.gray, end: AppColors.white).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OutputImagesBloc, OutputImagesState>(
      builder: (context, state) {
        final double sizeCard = (context.screenSize.width / 2) - 20;
        return GestureDetector(
          onTap: () {
            context.router.push(
              DetailedImageRoute(
                id: widget.photoModel.id!,
              ),
            );
          },
          child: SizedBox(
            width: sizeCard,
            height: sizeCard,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.network(
                '${ApiConstants.baseUrl}media/${widget.photoModel.image?.name}',
                width: sizeCard,
                height: sizeCard,
                fit: BoxFit.cover,
                errorBuilder: (context, exception, stackTrace) {
                  return Container(
                    color: AppColors.gray,
                    child: Center(
                      child: SvgPicture.asset(
                        AppIcons.failureLogo,
                        // color: AppColors.gray,
                        colorFilter: const ColorFilter.mode(
                          AppColors.gray,
                          BlendMode.color,
                        ),
                      ),
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  } else {
                    return AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: const [
                                AppColors.gray,
                                AppColors.white,
                              ],
                              stops: [_controller.value, _controller.value + 1],
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.grayLight,
                                blurRadius: 5,
                                offset: Offset(7, 7),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                },
              ),
              // ),
            ),
          ),
        );
      },
    );
  }
}
