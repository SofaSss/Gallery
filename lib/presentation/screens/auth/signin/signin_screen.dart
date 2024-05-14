part of 'signin_part.dart';

@RoutePage()
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        child: Center(
          child: Column(children: [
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
              icon: SvgPicture.asset(
                AppIcons.mail,
              ),
              enabled: true,
              hasError: false,
            ),
            BaseTextField(
              tint: context.localization.password,
              icon: SvgPicture.asset(
                AppIcons.eyeOn,
              ),
              enabled: true,
              hasError: false,
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 50,
              ),
              child: ElevatedButton(
                onPressed: () {},
                child: Text(context.localization.signIn),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(context.localization.signUp),
            ),
          ]),
        ),
      ),
    );
  }
}
