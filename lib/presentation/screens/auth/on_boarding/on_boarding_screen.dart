part of 'on_boarding_part.dart';

@RoutePage()
class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<OnBoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(
          top: 170,
          left: 12,
          right: 12,
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              AppIcons.logo,
              width: 135,
              height: 140,
            ),
            Padding(
              padding: const EdgeInsets.all(
                36.0,
              ),
              child: Text(
                context.localization.welcomeToGallery,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 50,
              ),
              child: ElevatedButton(
                onPressed: () {
                  context.router.push(
                    const SignUpRoute(),
                  );
                },
                style: ButtonStyle(
                  minimumSize: MaterialStateProperty.all(
                    const Size(
                      380,
                      50,
                    ),
                  ),
                ),
                child: Text(
                  context.localization.createAnAccount,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 20,
              ),
              child: OutlinedButton(
                onPressed: () {
                  context.router.push(
                    const SignInRoute(),
                  );
                },
                style: ButtonStyle(
                  minimumSize: MaterialStateProperty.all(
                    const Size(
                      380,
                      50,
                    ),
                  ),
                ),
                child: Text(
                  context.localization.iAlreadyHaveAnAccount,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
