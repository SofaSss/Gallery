import 'package:flutter/material.dart';
import 'package:gallery/presentation/resources/app_colors/app_colors.dart';
import 'package:gallery/presentation/resources/themes/themes.dart';
import 'package:gallery/presentation/widgets/widgets.dart';

void main() {
  runApp(const Gallery());
}

class Gallery extends StatelessWidget {
  const Gallery({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: Themes.lightTheme,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return TabBarWidget(
      widget1:  Center(
        child:
        Column(
            children:[
              const TextButton(
                onPressed: null,
                child: Text('Text'),
              ),
              TextButton(
                onPressed: (){},
                child: Text('Text'),
              ),
              OutlinedButton(
                onPressed: (){},
                child: Text('Text'),
              ),
              const OutlinedButton(
                onPressed: null,
                child: Text('Text'),
              ),
              ElevatedButton(
                onPressed: (){},
                child: Text('Text'),
              ),
              const ElevatedButton(
                onPressed: null,
                child: Text('Text'),
              ),
            ]
        ),
      ),
      widget2: Center(
        child: TextField(
          style: Theme.of(context).inputDecorationTheme.inputDecoration,
        ),
      ),
    );
  }
}
