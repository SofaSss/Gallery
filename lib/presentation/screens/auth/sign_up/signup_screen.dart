part of 'signup_part.dart';

@RoutePage()
class SignUpScreen extends StatefulWidget implements AutoRouteWrapper {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => SignUpBloc(
        injection(),
      ),
      child: this,
    );
  }
}

class _SignUpScreenState extends State<SignUpScreen> {
  DateTime selectedDate = DateTime.now();
  TextEditingController birthdayController = TextEditingController();
  bool showDate = false;

  Future<DateTime> _selectDate(BuildContext context) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(
        2029,
      ),
    );
    if (selected != null && selected != selectedDate) {
      setState(
        () {
          selectedDate = selected;
          birthdayController.text = selected.format();
        },
      );
    }
    return selectedDate;
  }

  final _userNameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locale = context.localization;

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        toolbarHeight: 30,
        leading: GestureDetector(
          onTap: () {
            context.router.maybePop();
          },
          child: Row(
            children: [
              SvgPicture.asset(
                AppIcons.back,
                // colorFilter: ColorFilter.mode(AppColors.blue,  srcOut),
                color: AppColors.blue,
                // colorFilter: const ColorFilter.mode(AppColors.blue, BlendMode.color),
              ),
              TextButton(
                onPressed: () {
                  context.router.maybePop();
                },
                child: Text(
                  context.localization.cancel,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(
            5.0,
          ), // Высота линии
          child: Divider(
            height: 1,
            color: AppColors.gray,
          ),
        ),
      ),
      body: BlocBuilder<SignUpBloc, SignUpState>(
        builder: (context, state) {
          switch (state.status) {
            case SignUpStatus.failure:
              bool isPhoneError = false;
              bool isEmailError = false;

              isPhoneError = state.errors[InputErrorTypeEnum.phone] != null;
              isEmailError = state.errors[InputErrorTypeEnum.email] != null;

              print(isPhoneError);
              print(isEmailError);

            case SignUpStatus.loaded:
              return SingleChildScrollView(
                child: Center(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 40,
                        ),
                        child: Text(
                          context.localization.signUp,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(
                          bottom: 55,
                        ),
                        child: Divider(
                          indent: 146,
                          endIndent: 146,
                          thickness: 3,
                          color: AppColors.main,
                        ),
                      ),
                      BaseTextField(
                        errorText: state.errors[InputErrorTypeEnum.userName]?.localize(locale),
                        controller: _userNameController,
                        tint: context.localization.userName,
                        icon: AppIcons.person,
                        enabled: true,
                      ),
                      BaseTextField(
                        controller: birthdayController,
                        tint: context.localization.birthday,
                        icon: AppIcons.calendar,
                        enabled: true,
                        onTap: () {
                          FocusScope.of(context).requestFocus(FocusNode()); //чтоб клава не вылетала
                          _selectDate(context);
                          showDate = true;
                        },
                      ),
                      BaseTextField(
                        controller: _phoneNumberController,
                        tint: context.localization.phoneNumber,
                        icon: AppIcons.phone,
                        enabled: true,
                        errorText: state.errors[InputErrorTypeEnum.phone]?.localize(locale),
                      ),
                      BaseTextField(
                        errorText: state.errors[InputErrorTypeEnum.email]?.localize(locale),
                        controller: _emailController,
                        tint: context.localization.email,
                        icon: AppIcons.mail,
                        enabled: true,
                      ),
                      BaseTextField(
                        errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                        controller: _passwordController,
                        tint: context.localization.password,
                        icon: AppIcons.eyeOn,
                        enabled: true,
                      ),
                      BaseTextField(
                        errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                        controller: _confirmPasswordController,
                        tint: context.localization.confirmPassword,
                        icon: AppIcons.eyeOn,
                        enabled: true,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 40,
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<SignUpBloc>().add(
                                  SignUpEvent.signUp(
                                    userName: _userNameController.text,
                                    birthday: selectedDate,
                                    phone: _phoneNumberController.text,
                                    email: _emailController.text,
                                    password: _passwordController.text,
                                    confirmPassword: _confirmPasswordController.text,
                                  ),
                                );
                          },
                          child: Text(context.localization.signUp),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(context.localization.signIn),
                      ),
                    ],
                  ),
                ),
              );
            case SignUpStatus.loading:
              return Container(
                color: AppColors.blue,
              );
          }
          return Container();
        },
      ),
    );
  }
}
