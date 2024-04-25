part of 'general_page_part.dart';

@RoutePage()
class GeneralScreen extends StatefulWidget {
  const GeneralScreen({super.key});

  @override
  State<GeneralScreen> createState() => _GeneralScreenState();
}

class _GeneralScreenState extends State<GeneralScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight), // Устанавливаем желаемый размер для AppBar
        child: SearchAppBar(), // Вставляем ваш SearchAppBar с желаемым размером
      ),
      body: TabBarWidget(
        widget1: Center(
          child: Column(children: [
            const TextButton(
              onPressed: null,
              child: Text('Text'),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('Text'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Text'),
            ),
            const OutlinedButton(
              onPressed: null,
              child: Text('Text'),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Text'),
            ),
            const ElevatedButton(
              onPressed: null,
              child: Text('Text'),
            ),
            Row(
              children: [
                AppIcons.camera,
                AppIcons.action,
                AppIcons.back,
                AppIcons.calendar,
                AppIcons.error,
                AppIcons.eyeOff,
                AppIcons.eyeOn,
                AppIcons.home,
                AppIcons.mail,
                AppIcons.next,
                AppIcons.person,
                AppIcons.phone,
                AppIcons.profile,
                AppIcons.search,
                AppIcons.settings,
              ],
            ),
          ]),
        ),
        widget2: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Placeholder',
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const TextField(
                enabled: false,
                decoration: InputDecoration(
                  labelText: 'Placeholder',
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const TextField(
                enabled: false,
                decoration: InputDecoration(
                  errorText: 'Placeholder',
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              TextFieldWidget(
                tint: 'tint',
                icon: AppIcons.person,
                enabled: true,
                hasError: false,
              ),
              const TextFieldWidget(
                tint: 'tint',
                icon: Icon(Icons.coffee),
                enabled: false,
                hasError: false,
              ),
              const TextFieldWidget(
                tint: 'tint',
                icon: Icon(Icons.coffee),
                enabled: true,
                hasError: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
