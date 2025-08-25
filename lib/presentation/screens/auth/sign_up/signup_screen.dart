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
        userUseCase: injection(),
      ),
      child: this,
    );
  }
}

class _SignUpScreenState extends State<SignUpScreen> {
  DateTime? selectedDate;
  final dateTimeHelper = DateTimeHelper();
  final birthdayController = TextEditingController();
  final userNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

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
                colorFilter: const ColorFilter.mode(AppColors.blue, BlendMode.srcIn),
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
          if (state.status.isLoaded) {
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
                      controller: userNameController,
                      tint: context.localization.userName,
                      icon: AppIcons.person,
                      enabled: true,
                    ),
                    BaseTextField(
                      controller: birthdayController,
                      tint: context.localization.birthday,
                      icon: AppIcons.calendar,
                      enabled: true,
                      onTap: () async {
                        FocusScope.of(context).requestFocus(
                          FocusNode(),
                        ); //чтоб клава не вылетала
                        final newDate = await DateTimeHelper.selectDate(
                          context,
                          selectedDate: selectedDate,
                        );
                        if (newDate != null) {
                          setState(
                            () {
                              selectedDate = newDate;
                              birthdayController.text = DateFormat.yMd().format(
                                selectedDate!,
                              );
                            },
                          );
                        }
                      },
                    ),
                    BaseTextField(
                      controller: phoneNumberController,
                      tint: context.localization.phoneNumber,
                      icon: AppIcons.phone,
                      enabled: true,
                      keyboardType: TextInputType.phone,
                      errorText: state.errors[InputErrorTypeEnum.phone]?.localize(locale),
                      inputFormatters: [
                        MaskTextInputFormatter(
                          mask: AppConstants.mask,
                          filter: {
                            "#": RegExp(
                              r'[0-9]',
                            ),
                          },
                          type: MaskAutoCompletionType.lazy,
                        ),
                      ],
                    ),
                    BaseTextField(
                      errorText: state.errors[InputErrorTypeEnum.email]?.localize(locale),
                      controller: emailController,
                      tint: context.localization.email,
                      icon: AppIcons.mail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    BaseTextField(
                      errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                      controller: passwordController,
                      tint: context.localization.password,
                      obscureText: true,
                    ),
                    BaseTextField(
                      errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                      controller: confirmPasswordController,
                      tint: context.localization.confirmPassword,
                      obscureText: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 40,
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<SignUpBloc>().add(
                                SignUpEvent.signUp(
                                  userName: userNameController.text.trim(),
                                  birthday: selectedDate,
                                  phone: phoneNumberController.text.trim(),
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  confirmPassword: confirmPasswordController.text.trim(),
                                ),
                              );
                        },
                        child: Text(context.localization.signUps),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context.router.push(
                          const SignInRoute(),
                        );
                      },
                      child: Text(context.localization.signIn),
                    ),
                  ],
                ),
              ),
            );
          } else if (state.status.isLoading) {
            return const Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 1.25,
                  color: AppColors.gray,
                ),
              ),
            );
          } else if (state.status.isToSignIn) {
            context.router.push(
              const SignInRoute(),
            );
          } else if (state.status.isFailure) {
            if (state.errorMessage != null) {
              WidgetsBinding.instance.addPostFrameCallback(
                (_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    customSnackBar(
                      iconColor: AppColors.errorRed,
                      context: context,
                      message: state.errorMessage!
                          .split('\n')
                          .where(
                            (message) => !message.contains('usernameCanonical'),
                          )
                          .join('\n'),
                    ),
                  );
                },
              );
              context.router.push(const SignUpRoute());
              return Container();
            }
            return const FailureWidget();
          }

          return Container();
        },
      ),
    );
  }
}
