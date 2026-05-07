import 'package:flutter/material.dart';

class MusicImage extends StatelessWidget {
  final String image;
  const MusicImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 239,
      width: 224,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(36)),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.fill),
      ),
    );
  }
}
