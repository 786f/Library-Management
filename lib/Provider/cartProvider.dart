



import 'package:flutter/material.dart';
import 'package:library_management_system/Widgets/booklistpopup.dart';

class CartProvider with ChangeNotifier {
  final List<CartBookModel> _confirmedBooks = [];

  void addConfirmedBookItem(CartBookModel book) {
    _confirmedBooks.add(book);
    notifyListeners();
  }

  Map<String, dynamic> getConfirmedBooksMap() {
    Map<String, dynamic> allBooksMap = {};
    for (var book in _confirmedBooks) {
      allBooksMap[book.bookId] = {
        'vendorId': book.vendorId,
        'quantity': book.quantity,
        'pricePerUnit': book.pricePerUnit,
        'total': book.total,
        'classes': book.classes.join(', ')
      };
    }
    return allBooksMap;
  }

  void clearConfirmedBooks() {
    _confirmedBooks.clear();
    notifyListeners();
  }
}
