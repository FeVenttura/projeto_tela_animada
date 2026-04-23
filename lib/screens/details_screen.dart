import 'dart:math';
import 'package:flutter/material.dart';
import '../models/character.dart';
import '../widgets/portal_painter.dart';

class DetailsScreen extends StatefulWidget {
  final Character character;
  const DetailsScreen({super.key, required this.character});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    // MUDANÇA: Acelerei para 4 segundos para o portal girar de forma mais perceptível
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.character.name)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // MUDANÇA: Portal com 320px de tamanho e Imagem com 140px.
              // Isso garante que o portal fique enorme e super visível atrás do personagem!
              SizedBox(
                width: 320,
                height: 320,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _rotationAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _rotationAnimation.value,
                          child: CustomPaint(
                            size: const Size(
                              320,
                              320,
                            ), // Tamanho do Canvas gigante
                            painter: PortalPainter(),
                          ),
                        );
                      },
                    ),
                    Hero(
                      tag: 'avatar-${widget.character.id}',
                      child: ClipOval(
                        child: Image.network(
                          widget.character.image,
                          width:
                              140, // Imagem bem menor para não tampar a animação
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _buildDetailRow('Status', widget.character.status),
              _buildDetailRow('Espécie', widget.character.species),
              _buildDetailRow('Gênero', widget.character.gender),
              _buildDetailRow('Origem', widget.character.origin),
              _buildDetailRow('Localização', widget.character.location),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.greenAccent,
              fontSize: 18,
            ),
          ),
          Flexible(child: Text(value, style: const TextStyle(fontSize: 18))),
        ],
      ),
    );
  }
}
