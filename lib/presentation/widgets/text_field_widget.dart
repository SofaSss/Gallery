part of 'widgets_part.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({super.key,
    required this.tint,
    required this.icon,
    required this.enabled,
    this.errorText = 'Ошибка',
    required this.hasError,
    this.controller});

  final String tint;
  final Widget icon;
  final bool enabled;
  final String errorText;
  final bool hasError;
  final TextEditingController? controller;


  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  Color getSuffixIconColor() {
    if (widget.enabled == true && widget.hasError == false) {
      return AppColors.gray;
    } else if (widget.enabled == false && widget.hasError == false) {
      return AppColors.grayLight;
    } else {
      return AppColors.errorRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
      child: TextField(
        controller: widget.controller,
        enabled: widget.enabled,
        decoration: InputDecoration(
          labelText: widget.tint,
          errorText: (widget.hasError) ? widget.errorText : null,
          suffixIcon: Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: widget.icon,
          ),
          suffixIconColor: getSuffixIconColor(),
          suffixIconConstraints: const BoxConstraints(
              minWidth: 22, minHeight: 22),
        ),
      ),
    );
  }
}
