import 'package:flutter/cupertino.dart';
import 'package:library_management_system/Modals/Bookmodal.dart';

import '../Api/Api.dart';
import '../Api/Netwokr.dart';
class BookListingProvider extends ChangeNotifier{
List<Bookmodal> _BookRecords=[];
bool _LoadMoreBook=false;
bool _hasMoreBook=true;
List<Bookmodal> get BookRecords=>_BookRecords;
bool get LoadMoreBook=>_LoadMoreBook;
int _page=1;
bool get hasMoreBook=>_hasMoreBook;
 Future<void> BookListing()async{
   _LoadMoreBook=true;
   notifyListeners();
  try{
    var resp=await Network.getRequest(endpoint: 'booklist?page=${_page}');
    if (resp != null && resp['bookList'] != null) {
      List<BookList> newBooks = (resp['bookList'] as List)
          .map((book) => BookList.fromJson(book))
          .toList();

      if (newBooks.isNotEmpty) {
        _BookRecords.add(Bookmodal(bookList: newBooks));
        _page++;
      } else {
        _hasMoreBook = false;
      }
    } else {
      _hasMoreBook = false;
    }

  }
  catch(e){
    throw Exception('Failed to send data: $e');

  }
  finally{
    _LoadMoreBook=false;
    notifyListeners();
  }
}
}