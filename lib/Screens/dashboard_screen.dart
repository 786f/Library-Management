import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:library_management_system/Provider/book_provider.dart';

import '../Widgets/book_listing.dart';
import 'addbook.dart';

class BookDashboard extends StatelessWidget {
  const BookDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    // Group books by genre
    final booksByGenre = <String, List<Map<String, dynamic>>>{};
    for (var book in bookProvider.books) {
      final genres = book['genres'] as List<String>? ?? ['Unknown'];
      for (var genre in genres) {
        if (!booksByGenre.containsKey(genre)) {
          booksByGenre[genre] = [];
        }
        booksByGenre[genre]!.add(book);
      }
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: const Text(
            "Book Dashboard",
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: const Color(0xFFDEB887), // Light wood color
          elevation: 5,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.black),
          actions: [
            IconButton(onPressed:() {
Navigator.push(context, MaterialPageRoute(builder: (context)=>BookListing()));
            }, icon: const Icon(Icons.add, color: Colors.black))
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: booksByGenre.entries.map((entry) {
              final genre = entry.key;
              final books = entry.value;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Genre Title
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      genre,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Horizontally scrollable book row
                  SizedBox(
                    height: 180, // Adjust height to fit book cards
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: books.length,
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return GestureDetector(
                          onTap: () {
                            _showBookDetailsDialog(context, book);
                          },
                          child: Container(
                            width: 120, // Adjust card width
                            margin: const EdgeInsets.only(right: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Book Image
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: book['image'] != null
                                            ? FileImage(book['image'])
                                            : const AssetImage(
                                                    'assets/sherlock.jpg')
                                                as ImageProvider,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Book Name
                                Text(
                                  book['title'] ?? 'Unknown Title',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showBookDetailsDialog(BuildContext context, Map<String, dynamic> book) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Book Image
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: book['image'] != null
                          ? FileImage(book['image'])
                          : const AssetImage('assets/sherlock.jpg')
                              as ImageProvider,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Book Details
                Text(
                  book['title'] ?? 'Unknown Title',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Author: ${book['author'] ?? 'Unknown Author'}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Price: ₹${book['price'] ?? 'N/A'}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
