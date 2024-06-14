part of 'editing_profile_part.dart';

@RoutePage()
class EditingProfileScreen extends StatefulWidget implements AutoRouteWrapper {
  const EditingProfileScreen({super.key});

  @override
  State<EditingProfileScreen> createState() => _EditingProfileScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateProfileBloc(
        userUseCase: injection(),
        tokenUseCases: injection(),
      )..add(
          const UpdateProfileEvent.getCurrentUser(),
        ),
      child: this,
    );
  }
}

class _EditingProfileScreenState extends State<EditingProfileScreen> {
  DateTime? selectedDate;
  final birthdayController = TextEditingController();
  final userNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateProfileBloc, UpdateProfileState>(
      listener: (context, state) {
        if (state.status.isFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: SizedBox(
                width: context.screenSize.width - 20,
                height: 45,
                child: const Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: 3.0),
                      child: Icon(
                        Icons.info,
                        color: AppColors.white,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        'В данный момент редактирование профиля недоступно',
                        // softWrap: true,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              backgroundColor: AppColors.gray,
            ),
          );
          context.router.push(
            const HomeRoute(),
          );
        } else if (state.status.isSuccess) {
          context.router.replaceAll(
            [
              const OnBoardingRoute(),
            ],
          );
        } else {
          userNameController.text = state.userName ?? '';
          birthdayController.text = state.birthday ?? '';
          phoneNumberController.text = state.phone ?? '';
          emailController.text = state.email ?? '';
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leadingWidth: 100,
            toolbarHeight: 44,
            leading: GestureDetector(
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.back,
                    colorFilter: const ColorFilter.mode(
                      AppColors.blue,
                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    context.localization.cancel,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
              onTap: () {
                _showExitDialog(context: context);
              },
            ),
            actions: [
              TextButton(
                onPressed: () {
                  context.read<UpdateProfileBloc>().add(
                        UpdateProfileEvent.updateProfile(
                          userName: userNameController.text,
                          birthday: birthdayController.text,
                          email: emailController.text,
                          phone: phoneNumberController.text,
                        ),
                      );
                  context.read<UpdateProfileBloc>().add(
                        UpdateProfileEvent.updatePassword(
                          oldPassword: oldPasswordController.text,
                          newPassword: newPasswordController.text,
                        ),
                      );
                },
                child: Text(
                  context.localization.save,
                  style: const TextStyle(
                    color: AppColors.main,
                  ),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(
                color: AppColors.grayLight,
                height: 1.0,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.status.isLoaded) ...[
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 35),
                    child: Text(
                      context.localization.personalData,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ),
                  BaseTextField(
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
                    controller: emailController,
                    tint: context.localization.email,
                    icon: AppIcons.mail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  BaseTextField(
                    controller: phoneNumberController,
                    tint: context.localization.phoneNumber,
                    icon: AppIcons.phone,
                    enabled: true,
                    keyboardType: TextInputType.phone,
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
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                      left: 10,
                    ),
                    child: Text(
                      context.localization.password,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ),
                  BaseTextField(
                    controller: oldPasswordController,
                    tint: context.localization.oldPassword,
                    obscureText: true,
                  ),
                  BaseTextField(
                    controller: newPasswordController,
                    tint: context.localization.newPassword,
                    obscureText: true,
                  ),
                  BaseTextField(
                    controller: confirmPasswordController,
                    tint: context.localization.confirmPassword,
                    obscureText: true,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        context.localization.youCan,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      TextButton(
                        onPressed: () {
                          _showExitDialog(
                            context: context,
                            event: const UpdateProfileEvent.deleteUser(),
                          );
                        },
                        child: Text(
                          context.localization.deleteYourAccount,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          _showExitDialog(
                            context: context,
                            event: const UpdateProfileEvent.signOut(),
                          );
                        },
                        child: Text(
                          context.localization.signOut,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ],
                if (state.status.isLoading) ...[
                  const BaseCircularProgressIndicator(),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
