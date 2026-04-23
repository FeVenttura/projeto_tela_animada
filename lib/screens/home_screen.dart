import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/api_service.dart';
import '../widgets/character_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _buscaController = TextEditingController();
  final ApiService _apiService = ApiService();
  List<Character> _personagens = [];
  bool _isLoading = false;
  String _erro = '';

  @override
  void initState() {
    super.initState();
    _buscar();
  }

  Future<void> _buscar([String nome = '']) async {
    setState(() {
      _isLoading = true;
      _erro = '';
    });

    try {
      final resultados = await _apiService.fetchCharacters(nome);
      setState(() => _personagens = resultados);
    } catch (e) {
      setState(() {
        _erro = e.toString().replaceAll("Exception: ", "");
        _personagens = [];
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DOSSIÊ RICK AND MORTY',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.greenAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
            child: Image.asset(
              'assets/images/png-logo.png',
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _buscaController,
                    decoration: InputDecoration(
                      hintText: 'Busque seu personagem favorito...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                    ),
                    onSubmitted: _buscar,
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => _buscar(_buscaController.text),
                  child: const Text('Buscar'),
                ),
              ],
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          if (_erro.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                _erro,
                style: const TextStyle(color: Colors.redAccent, fontSize: 18),
              ),
            ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.0,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _personagens.length,
              itemBuilder: (context, index) =>
                  CharacterCard(character: _personagens[index]),
            ),
          ),
        ],
      ),
    );
  }
}
