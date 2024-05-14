part of 'base_widgets_part.dart';

class BaseTextField extends StatefulWidget {
  const BaseTextField({
    super.key,
    required this.tint,
    required this.icon,
    required this.enabled,
    this.errorText,
    this.controller,
    this.onTap,
  });

  final String tint;
  final String icon;
  final bool enabled;
  final String? errorText;
  final TextEditingController? controller;
  final VoidCallback? onTap;

  @override
  State<BaseTextField> createState() => _BaseTextFieldState();
}

class _BaseTextFieldState extends State<BaseTextField> {
  Color getSuffixIconColor() {
    if (widget.errorText != null) {
      return AppColors.errorRed;
    }
    if (widget.enabled == false) {
      return AppColors.grayLight;
    }
    return AppColors.gray;
  }

  Color getTextColor() {
    if (widget.errorText != null) {
      return AppColors.errorRed;
    }
    if (widget.enabled == false) {
      return AppColors.grayLight;
    }
    return AppColors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
      child: TextField(
        controller: widget.controller,
        enabled: widget.enabled,
        style: TextStyle(
          color: getTextColor(),
        ),
        decoration: InputDecoration(
          labelText: widget.tint,
          errorText: widget.errorText,
          suffixIcon: Padding(
              padding: const EdgeInsetsDirectional.only(end: 10),
              child: SvgPicture.asset(
                widget.icon,
                color: getSuffixIconColor(),
              )),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 22,
            minHeight: 22,
          ),
        ),
        onTap: widget.onTap,
      ),
    );
  }
}
