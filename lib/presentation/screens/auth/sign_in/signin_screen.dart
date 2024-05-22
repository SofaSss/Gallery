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
        injection(),
        injection(),
      ),
      child: this,
    );
  }
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  late bool _rememberMe;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  void _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      emailController.text = prefs.getString('username') ?? '';
      passwordController.text = prefs.getString('password') ?? '';
      _rememberMe = prefs.getBool('rememberMe') ?? false;
    });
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
                color: AppColors.blue,
                // colorFilter: const ColorFilter.mode(AppColors.blue, BlendMode.lighten),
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
      body: BlocBuilder<SignInBloc, SignInState>(
        builder: (context, state) {
          switch (state.status) {
            case SignInStatus.loaded:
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
                        tint: context.localization.password,
                        controller: passwordController,
                        errorText: state.errors[InputErrorTypeEnum.password]?.localize(locale),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 50,
                        ),
                        child: ElevatedButton(
                          onPressed: () async{
                            context.read<SignInBloc>().add(
                                  SignInEvent.signIn(
                                    email: emailController.text,
                                    password: passwordController.text,
                                  ),
                                );
                            _rememberMe = true;
                            final prefs = await SharedPreferences.getInstance();
                            prefs.setString('username', emailController.text);
                            prefs.setString('password', passwordController.text);
                            prefs.setBool('rememberMe', _rememberMe);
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
            case SignInStatus.failure:
              return Center(
                child: Text(context.localization.errorHasOccurred),
              );
            case SignInStatus.loading:
              context.router.push(const MainRoute());
          }
          return Container();
        },
      ),
    );
  }
}
