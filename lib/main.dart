import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatefulWidget {
  const MeuApp({super.key});

  @override
  State<MeuApp> createState() => _MeuAppState();
}

class _MeuAppState extends State<MeuApp> {
  bool botao = false; 
  int indice = 0; 

  @override
  Widget build(BuildContext context) {
  
    final cores = ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 243, 33, 163));

    final estiloTitulo = TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: cores.primary,
    );

    final List<Widget> telas = [
     
      SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/imagens/eu.png'),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kauane I. Marcolino',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: cores.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Análise e Desenvolvimento de Sistemas',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        children: [
                          Icon(Icons.email),
                          SizedBox(width: 8),
                          Flexible(child: Text('kauane.marcolino@gmail.com')),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Seção: Formação
            Text('Formação', style: estiloTitulo),
            const SizedBox(height: 4),
            const Text(
              'Análise e Desenvolvimento de Sistemas, IFRO',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),

            // Botão: Habilidades
            ElevatedButton(
              onPressed: () {
                setState(() {
                  botao = !botao;
                });
              },
              child: const Text('Minhas Habilidades'),
            ),
            if (botao) ...[
              const SizedBox(height: 16),
              Text('Habilidades', style: estiloTitulo),
              const SizedBox(height: 4),
              const Text(
                'Dart e Flutter\nGit e GitHub',
                style: TextStyle(fontSize: 18),
              ),
            ],
            const SizedBox(height: 24),

            // Seção: Objetivo
            Text('Objetivo', style: estiloTitulo),
            const SizedBox(height: 4),
            const Text(
              'Atuar na área e terminar a faculdade.',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),

      // 1: Projetos
      ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.description),
            title: Text('Currículo no celular'),
            subtitle: Text('Aula 2: Column, Row e rolagem'),
          ),
          ListTile(
            leading: Icon(Icons.touch_app),
            title: Text('Currículo com foto e botão'),
            subtitle: Text('Aula 3: imagem, botão e setState'),
          ),
          ListTile(
            leading: Icon(Icons.tab),
            title: Text('Currículo com abas'),
            subtitle: Text('Aula 4: tema, NavigationBar e ListView'),
          ),
        ],
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: cores,
        appBarTheme: AppBarTheme(
          backgroundColor: cores.primary,
          foregroundColor: cores.onPrimary,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Meu currículo')),
        body: telas[indice],
        bottomNavigationBar: NavigationBar(
          selectedIndex: indice,
          onDestinationSelected: (i) {
            setState(() {
              indice = i;
            });
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.person), label: 'Perfil'),
            NavigationDestination(icon: Icon(Icons.work), label: 'Projetos'),
          ],
        ),
      ),
    );
  }
}
