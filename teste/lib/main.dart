import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 0, 0),
        ),
      ),
      home: const MyHomePage(title: 'Minha Aplicação de Boas-Vindas'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),

        
        actions: [
          IconButton(
            icon: const Icon(Icons.add
            ), color: Colors.black,
            onPressed: () {
              debugPrint('Ícone da AppBar clicado!');
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bem-vindo ao mundo Flutter!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              'Vamos construir algo incrível juntos!',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            ElevatedButton(
              onPressed: () {
                debugPrint('Olá, meu nome é Kauã!');
              },
              child: const Text('Mostrar nome'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _handleButtonPress,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _handleButtonPress() {
    debugPrint('Botão pressionado!');
  }
}