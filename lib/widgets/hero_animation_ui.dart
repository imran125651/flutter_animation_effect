import 'package:flutter/material.dart';

class HeroAnimationUi extends StatefulWidget {
  final String imageUrl;
  final String title;
  const HeroAnimationUi({
    super.key,
    required this.imageUrl,
    required this.title,
  });

  @override
  State<HeroAnimationUi> createState() => _HeroAnimationUiState();
}

class _HeroAnimationUiState extends State<HeroAnimationUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hero Animation"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: widget.imageUrl,
              child: Image.network(
                widget.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.title, style: TextStyle(fontSize: 14)),
            ),

            Hero(
              tag: '${widget.imageUrl}icon',
              child: Icon(Icons.heart_broken, size: 80, color: Colors.red)
            ),
          ],
        ),
      )
    );
  }
}
