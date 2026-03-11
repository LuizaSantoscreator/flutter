import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stranger Music Project',
      home: const CadastroScreen(),
    );
  }
}

// --- 1. TELA DE CADASTRO ---
class CadastroScreen extends StatelessWidget {
  const CadastroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          Center(
            child: _buildCard(
              title: 'CADASTRO',
              children: [
                _buildField('Nome'),
                const SizedBox(height: 15),
                _buildField('Email'),
                const SizedBox(height: 15),
                _buildField('Senha'),
                const SizedBox(height: 30),
                _buildButton('CADASTRAR', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- 2. TELA DE LOGIN ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          Center(
            child: _buildCard(
              title: 'LOGIN',
              children: [
                _buildField('Email'),
                const SizedBox(height: 15),
                _buildField('Senha'),
                const SizedBox(height: 30),
                _buildButton('ENTRAR', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- 3. TELA HOME (ÁLBUNS BLACKPINK) ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _buildBackground(), // Mantém o fundo com as artes de música
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),
                // Logo no topo
                Text(
                  '--- Music',
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                // Grid das Capas dos Álbuns (2x2)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    children: [
                      _buildAlbumCover('assets/images/lisa.jpg'), // Substitua pelos seus assets
                      _buildAlbumCover('assets/images/jennie.jpg'),
                      _buildAlbumCover('assets/images/jisoo.jpg'),
                      _buildAlbumCover('assets/images/rose.jpg'),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Texto Descritivo
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                  child: const Text(
                    'Os vinis da era solo das integrantes do BLACKPINK destacam a identidade e o estilo único de cada artista, tornando-se itens colecionáveis para fãs.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 30),
                // Botão Conhecer Mais
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('CONHECER MAIS', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumCover(String path) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
      ),
    );
  }
}

// --- COMPONENTES AUXILIARES (REUTILIZÁVEIS) ---

Widget _buildBackground() {
  return Container(
    width: double.infinity,
    height: double.infinity,
    decoration: const BoxDecoration(
      image: DecorationImage(image: AssetImage('assets/images/fundo_tela.jpg'), fit: BoxFit.cover),
    ),
  );
}

Widget _buildCard({required String title, required List<Widget> children}) {
  return Container(
    width: 340,
    padding: const EdgeInsets.all(30),
    decoration: BoxDecoration(color: const Color(0xFF3E0000).withOpacity(0.9), borderRadius: BorderRadius.circular(25)),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 25),
      ...children,
    ]),
  );
}

Widget _buildField(String hint) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
    child: Text(hint, style: const TextStyle(color: Colors.grey)),
  );
}

Widget _buildButton(String text, VoidCallback onPress) {
  return SizedBox(
    width: double.infinity,
    height: 45,
    child: ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE9E9EA), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      child: Text(text, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
    ),
  );
}