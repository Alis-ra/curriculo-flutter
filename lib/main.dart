import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Paleta azul do IFRO centralizada no tema do app
    final cores = ColorScheme.fromSeed(
      seedColor: Colors.blue,
    );

    return MaterialApp(
      title: 'Meu currículo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: cores,
        appBarTheme: AppBarTheme(
          backgroundColor: cores.primary,
          foregroundColor: cores.onPrimary,
        ),
      ),
      home: const TelaCurriculo(),
    );
  }
}

class TelaCurriculo extends StatefulWidget {
  const TelaCurriculo({super.key});

  @override
  State<TelaCurriculo> createState() => _TelaCurriculoState();
}

class _TelaCurriculoState extends State<TelaCurriculo> {
  // Variáveis de estado (fora do build para não zerarem ao redesenhar)
  int indice = 0;
  bool mostrarHabilidades = false;

  @override
  Widget build(BuildContext context) {
    final List<Widget> telas = [
      _construirAbaPerfil(),
      _construirAbaProjetos(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu currículo'),
      ),
      body: telas[indice],
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice,
        onDestinationSelected: (i) {
          setState(() {
            indice = i;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.code_outlined),
            selectedIcon: Icon(Icons.code),
            label: 'Projetos',
          ),
        ],
      ),
    );
  }

  // Aba 0: Perfil (Foto redonda, identificação, seções e botão de habilidades)
  Widget _construirAbaPerfil() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto redonda no topo
            Center(
              child: ClipOval(
                child: Image.asset(
                  'assets/image/daraPH.jpeg',
                  width: 130,
                  height: 130,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Dara Aguiar de Sousa',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Análise e Desenvolvimento de Sistemas - IFRO',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.email_outlined, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'dara.aguiar@estudante.ifro.edu.br',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),

            const Divider(height: 32, thickness: 1, color: Colors.black12),

            const Secao(
              titulo: 'Formação',
              texto:
                  'Tecnologia em Análise e Desenvolvimento de Sistemas (ADS) — IFRO Campus Ji-Paraná\n'
                  'Certificações Financeiras ANBIMA CPA-10 e CPA-20',
            ),

            const Divider(height: 32, thickness: 1, color: Colors.black12),

            const Secao(
              titulo: 'Experiência Profissional',
              texto:
                  'Analista de Suporte Técnico NOC — Uni Internet (Uni Telecom Ltda)\n'
                  'Atuação em redes GPON/EPON, roteamento MikroTik, BGP e diagnósticos de conectividade.',
            ),

            const Divider(height: 32, thickness: 1, color: Colors.black12),

            // Botão interativo para mostrar e esconder as habilidades
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  mostrarHabilidades = !mostrarHabilidades;
                });
              },
              icon: Icon(
                mostrarHabilidades ? Icons.visibility_off : Icons.visibility,
              ),
              label: Text(
                mostrarHabilidades ? 'Esconder habilidades' : 'Ver habilidades',
              ),
            ),

            if (mostrarHabilidades)
              const Padding(
                padding: EdgeInsets.only(top: 16),
                child: Secao(
                  titulo: 'Habilidades',
                  texto:
                      '• Dart e Flutter\n'
                      '• Git e GitHub\n'
                      '• Redes de Computadores (OLTs, MikroTik, IPv4/IPv6)\n'
                      '• Python, R, PowerShell e Bancos de Dados SQL',
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Aba 1: Projetos (Lista com ListView e ListTile)
  Widget _construirAbaProjetos() {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: const [
        ListTile(
          leading: Icon(Icons.phone_android),
          title: Text('App de Currículo'),
          subtitle: Text('Flutter • Tema, Abas e Estado'),
        ),
        Divider(height: 1),
        ListTile(
          leading: Icon(Icons.security),
          title: Text('Análise de Segurança em Frameworks de API'),
          subtitle: Text('TCC IFRO • Node.js, Django e Spring Boot (OWASP Top 10)'),
        ),
        Divider(height: 1),
        ListTile(
          leading: Icon(Icons.bar_chart),
          title: Text('Dashboard Estatístico Interativo'),
          subtitle: Text('RStudio • Análise exploratória publicada no RPubs'),
        ),
        Divider(height: 1),
        ListTile(
          leading: Icon(Icons.storage),
          title: Text('API de Gestão de Processos'),
          subtitle: Text('C# • Backend com AutoMapper e MySQL'),
        ),
      ],
    );
  }
}

class Secao extends StatelessWidget {
  const Secao({
    super.key,
    required this.titulo,
    required this.texto,
  });

  final String titulo;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          texto,
          style: const TextStyle(
            fontSize: 16,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}