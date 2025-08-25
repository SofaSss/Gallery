part of 'base_widgets_part.dart';

class BaseTextField extends StatefulWidget {
  const BaseTextField({
    super.key,
    required this.tint,
    this.enabled = true,
    this.errorText,
    this.controller,
    this.onTap,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
    this.icon,
    this.setIcon = true,
    this.isBigText = false,
    this.onSubmitted,
  });

  final String tint;
  final String? icon;
  final bool setIcon;
  final bool enabled;
  final bool obscureText;
  final String? errorText;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool isBigText;

  @override
  State<BaseTextField> createState() => _BaseTextFieldState();
}

class _BaseTextFieldState extends State<BaseTextField> {
  late bool obscureText = widget.obscureText;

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
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        obscureText: obscureText,
        controller: widget.controller,
        enabled: widget.enabled,
        style: TextStyle(
          color: getTextColor(),
        ),
        minLines: widget.isBigText ? 7 : 1,
        maxLines: widget.isBigText ? 10 : 1,
        decoration: InputDecoration(
          alignLabelWithHint: true,
          labelText: widget.tint,
          errorText: widget.errorText,
          suffixIcon: widget.setIcon
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: IconButton(
                    icon: SvgPicture.asset(
                      widget.icon ?? (obscureText ? AppIcons.eyeOff : AppIcons.eyeOn),
                      color: getSuffixIconColor(),
                    ),
                    onPressed: () {
                      if (widget.icon == null) {
                        setState(
                          () {
                            obscureText = !obscureText;
                          },
                        );
                      }
                    },
                  ),
                )
              : null,
          suffixIconConstraints: const BoxConstraints(
            minWidth: 22,
            minHeight: 22,
          ),
        ),
        onTap: widget.onTap,
        onSubmitted: widget.onSubmitted,
      ),
    );
  }
}
