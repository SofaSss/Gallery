part of '../input_images_part.dart';

class Card extends StatefulWidget {
  const Card({
    super.key,
    required this.photoModel,
  });

  final PhotoModel photoModel;

  @override
  State<Card> createState() => _CardState();
}

class _CardState extends State<Card> with SingleTickerProviderStateMixin {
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
  Widget build(BuildContext context) {
    return BlocBuilder<NewScreenBloc, InputImagesWidgetState>(
      builder: (context, state) {
        return SizedBox(
          width: (MediaQuery.of(context).size.width / 2) - 20,
          height: (MediaQuery.of(context).size.width / 2) - 20,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.network(
              '${ApiConstants.baseUrl}media/${widget.photoModel.image?.name}',
              width: (MediaQuery.of(context).size.width / 2) - 20,
              height: (MediaQuery.of(context).size.width / 2) - 20,
              fit: BoxFit.cover,
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return Container(
                    decoration: const BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.grayLight,
                          blurRadius: 5,
                          offset: Offset(7, 7),
                        ),
                      ],
                    ),
                  child: child,
                  );
                } else {
                  return AnimatedBuilder(
                    animation: _animation,
                    builder: (BuildContext context, Widget? child) {
                      return  Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: const [
                              AppColors.grayLight,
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
        );
      },
    );
  }
}
