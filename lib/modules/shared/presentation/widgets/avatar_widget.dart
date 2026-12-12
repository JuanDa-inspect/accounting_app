import 'dart:io';

import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final String imagePath;
  final double size;

  const AvatarWidget({
    super.key,
    required this.imagePath,
    this.size = 50.0,
  });

  @override
  Widget build(BuildContext context) {
    print(imagePath);
    print(imagePath.isEmpty);

    return ClipOval(
      child: imagePath.isEmpty
          ? Image.asset(
              'assets/shared/empty-photo.jpg',
              width: size,
              height: size,
              fit: BoxFit.cover,
            )
          : Image.file(
              File(imagePath),
              width: size,
              height: size,
              fit: BoxFit.cover,
            ),
    );
  }
}
