import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dismissible_page/dismissible_page.dart';
import 'package:flutter/material.dart';

class ViewFullImage extends StatelessWidget {
  const ViewFullImage({super.key, required this.imageUrl, this.tag});
  final String imageUrl;
  final String? tag;

  bool _isNetworkImage(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  bool _isAssetsImage(String path) {
    return path.startsWith('assets/');
  }

 bool _isBase64Image(String path) {
  // Remove any data URI prefix like 'data:image/png;base64,'
  final base64Part = path.contains('base64,')
      ? path.split('base64,').last
      : path;

  // RegEx to match valid Base64 characters (optional padding '=' at the end)
  final base64Regex = RegExp(r'^[A-Za-z0-9+/]+={0,2}$');

  return base64Regex.hasMatch(base64Part);
}

  @override
  Widget build(BuildContext context) {
    return DismissiblePage(
      onDismissed: () {
        Navigator.of(context).pop();
      },
      direction: DismissiblePageDismissDirection.multi,
      isFullScreen: false,
      child: Hero(
        tag: tag ?? imageUrl,
        child: _buildImage(imageUrl),
      ),
    );
  }

  Widget _buildImage(String path) {
    if (_isNetworkImage(path)) {
      return CachedNetworkImage(imageUrl: path, fit: BoxFit.fitWidth);
    } else if (_isAssetsImage(path)) {
      return Image.asset(path, fit: BoxFit.fitWidth);
    } else if (_isBase64Image(path)) {
      try {
        return Image.memory(
          base64Decode(path),
          fit: BoxFit.fitWidth,
        );
      } catch (e) {
        return const Center(child: Text("Invalid Base64"));
      }
    } else {
      return Image.file(File(path), fit: BoxFit.fitWidth);
    }
  }
}
