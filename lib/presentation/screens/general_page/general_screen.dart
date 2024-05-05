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
      appBar: const PreferredSize(
        preferredSize:  Size.fromHeight(kToolbarHeight),
        child: SearchAppBar(),
      ),
      body: TabBarWidget(
        newWidget: Center(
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
          ]),
        ),
        popularWidget: Center(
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
                icon: SvgPicture.asset(AppIcons.person) ,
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
