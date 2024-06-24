part of 'signin_part.dart';

@RoutePage()
class SignInScreen extends StatefulWidget implements AutoRouteWrapper {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => SignInBloc(
        storage: injection(),
        userUseCase: injection(),
      ),
      child: this,
    );
  }
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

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
      body: BlocConsumer<SignInBloc, SignInState>(
        listener: (context, state) {
          if (state.status.isSuccess) {
            context.router.replaceAll(
              [
                const MainRoute(),
              ],
            );
          }
        },
        builder: (context, state) {
          switch (state.status) {
            case Status.loaded:
              return SingleChildScrollView(
                child: Center(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 140,
                        ),
                        child: Text(
                          context.localization.signIn,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(
                          bottom: 55,
                        ),
                        child: Divider(
                          indent: 155,
                          endIndent: 155,
                          thickness: 3,
                          color: AppColors.main,
                        ),
                      ),
                      BaseTextField(
                        tint: context.localization.email,
                        icon: AppIcons.mail,
                        controller: emailController,
                        errorText: state.errors[InputErrorTypeEnum.email]?.localize(locale),
                      ),
                      BaseTextField(
                        errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                        controller: passwordController,
                        tint: context.localization.password,
                        obscureText: true,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 50,
                        ),
                        child: ElevatedButton(
                          onPressed: () async {
                            context.read<SignInBloc>().add(
                                  SignInEvent.signIn(
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  ),
                                );
                          },
                          child: Text(context.localization.signIn),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.router.push(
                            const SignUpRoute(),
                          );
                        },
                        child: Text(context.localization.signUp),
                      ),
                    ],
                  ),
                ),
              );
            case Status.failure:
              if (state.errorMessage != null) {
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBar(
                        iconColor: AppColors.errorRed,
                        context: context,
                        message: state.errorMessage!,
                      ),
                    );
                  },
                );
                context.router.push(
                  const SignInRoute(),
                );
                return Container();
              }
              return const FailureWidget();

            case Status.loading:
              return const BaseCircularProgressIndicator();

            default:
              return const Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(),
                ),
              );
          }
        },
      ),
    );
  }
}
