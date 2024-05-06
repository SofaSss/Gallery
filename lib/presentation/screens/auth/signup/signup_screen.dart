part of 'signup_part.dart';

@RoutePage()
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  DateTime selectedDate = DateTime.now();
  TextEditingController birthdayController = TextEditingController();
  bool showDate = false;

  Future<DateTime> _selectDate(BuildContext context) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(
        2000,
      ),
      lastDate: DateTime(
        2025,
      ),
    );
    if (selected != null && selected != selectedDate) {
      setState(
        () {
          selectedDate = selected;
          birthdayController.text = selected.format('dd-MM-yyyy');
        },
      );
    }
    return selectedDate;
  }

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
                //colorFilter: const ColorFilter.mode(AppColors.blue, BlendMode.color),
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
                tint: context.localization.userName,
                icon: SvgPicture.asset(
                  AppIcons.person,
                ),
                enabled: true,
                hasError: false,
              ),
              BaseTextField(
                controller: birthdayController,
                tint: context.localization.birthday,
                icon: IconButton(
                  padding: const EdgeInsets.only(
                    left: 100,
                  ),
                  icon: SvgPicture.asset(
                    AppIcons.calendar,
                  ),
                  onPressed: () {
                    _selectDate(context);
                    showDate = true;
                  },
                ),
                enabled: true,
                hasError: false,
              ),
              BaseTextField(
                tint: context.localization.phoneNumber,
                icon: SvgPicture.asset(
                  AppIcons.phone,
                ),
                enabled: true,
                hasError: false,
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
              BaseTextField(
                tint: context.localization.confirmPassword,
                icon: SvgPicture.asset(
                  AppIcons.eyeOn,
                ),
                enabled: true,
                hasError: false,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 40,
                ),
                child: ElevatedButton(
                  onPressed: () {},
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
      ),
    );
  }
}
