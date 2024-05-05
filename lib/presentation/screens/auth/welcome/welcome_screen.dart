part of 'welcome_part.dart';

@RoutePage()
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 170, left: 12),
        child: Column(
          children: [
            SvgPicture.asset(
              AppIcons.logo,
              width: 135,
              height: 140,
            ),
            Padding(
              padding: const EdgeInsets.all(36.0),
              child: Text(
                S.of(context).welcomeToGallery,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 50),
              child: ElevatedButton(
                onPressed: () {
                  //  context.pushRoute(const SignupRoute());
                  AutoRouter.of(context).push(
                    const SignUpRoute(),
                  );
                },
                style: ButtonStyle(
                  minimumSize: MaterialStateProperty.all(
                    const Size(380, 50),
                  ),
                ),
                child: Text(
                  S.of(context).createAnAccount,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: OutlinedButton(
                onPressed: () {
                  context.router.push(
                    const SignInRoute(),
                  );
                },
                style: ButtonStyle(
                  minimumSize: MaterialStateProperty.all(
                    const Size(380, 50),
                  ),
                ),
                child: Text(S.of(context).iAlreadyHaveAnAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
