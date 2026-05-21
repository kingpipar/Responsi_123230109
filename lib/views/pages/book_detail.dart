import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/book.dart';

class BookDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Book book = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(book.title ?? 'Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (book.cover != null && book.cover!.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      book.cover!,
                      height: 500,
                      width: 500,
                      fit:BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 100),
                    ),
                  )
                else
                  const Icon(Icons.person, size: 100),
                const SizedBox(height: 4),
                Text(
                  book.title ?? 'Unknown',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  book.originalTitle != null && book.originalTitle!.isNotEmpty ? 'Original Title: ${book.originalTitle}' : 'Original Title: -',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Release Date: ${book.releaseDate ?? '-'}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Description : ${book.description ?? '-'}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Pages: ${book.pages ?? '-'}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                    onPressed: () => Get.back(),
                    child: const Text('Back'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
