import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/state/secure_change_notifier.dart';
import 'package:sandbox_secure_storage/state/test_change_notifier.dart';
import 'package:sandbox_secure_storage/widget/app_text_field.dart';
import 'package:sandbox_secure_storage/widget/read_secret_section.dart';
import 'package:sandbox_secure_storage/widget/reset_section.dart';
import 'package:sandbox_secure_storage/widget/text_field_model.dart';
import 'package:sandbox_secure_storage/widget/write_secret_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sandbox Secure Storage',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter secure storage sandbox'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ChangeNotifierProvider(
        create: (context) => TestChangeNotifier(),
        child: ChangeNotifierProvider(
          create: (context) => SecureChangeNotifier(),
          builder: (context, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: AppTextField(controller: _controller),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: TextFieldModel(),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: WriteSecretSection(),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ReadSecretSection(),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ResetSection(controller: _controller),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
