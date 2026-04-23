import 'package:flutter/material.dart';
import '../models/character.dart';
import '../screens/details_screen.dart';

class CharacterCard extends StatefulWidget {
  final Character character;
  const CharacterCard({super.key, required this.character});

  @override
  State<CharacterCard> createState() => _CharacterCardState();
}

class _CharacterCardState extends State<CharacterCard> {
  bool _isTapped = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isTapped = true),
      onTapUp: (_) {
        setState(() => _isTapped = false);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(character: widget.character),
          ),
        );
      },
      onTapCancel: () => setState(() => _isTapped = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        transform: Matrix4.diagonal3Values(
          _isTapped ? 0.95 : 1.0, 
          _isTapped ? 0.95 : 1.0, 
          1.0,
        ),
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isTapped ? Colors.greenAccent : Colors.transparent,
            width: 2,
          ),
          boxShadow: _isTapped
              ? [const BoxShadow(color: Colors.greenAccent, blurRadius: 10)]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // MUDANÇA AQUI: Imagem virou um círculo menor (100x100) com margem!
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Hero(
                tag: 'avatar-${widget.character.id}',
                child: ClipOval( 
                  child: Image.network(
                    widget.character.image, 
                    width: 100, 
                    height: 100, 
                    fit: BoxFit.cover
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.character.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.character.status,
                      style: TextStyle(
                        color: widget.character.status == 'Alive' ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}