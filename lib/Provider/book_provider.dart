import 'dart:io';
import 'package:flutter/material.dart';

import '../Api/Api.dart';
import '../Api/Netwokr.dart';

class BookProvider with ChangeNotifier {
  // Controllers for book details
  final TextEditingController titleController = TextEditingController();
  final TextEditingController seriesController = TextEditingController();
  final TextEditingController genreController = TextEditingController();
  final TextEditingController languageController = TextEditingController();
  final TextEditingController publishedDateController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController isbnController = TextEditingController();
  final TextEditingController publicationController = TextEditingController();
  final TextEditingController editionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController copiesController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();



  Map<String, List<String>> categoryWiseClasses = {


  };


  File? image;

  // Predefined genres
  final List<String> availableGenres = [
    'Fiction',
    'Non-fiction',
    'Science Fiction',
    'Romance',
    'Mystery',
    'Fantasy',
    'Thriller',
    'Biography',
    'History',
    'Self-Help',
  ];

  // Selected genres for the current book
  List<String> selectedGenres = [];

  // List of books
  List<Map<String, dynamic>> books = [
    // Thriller Books
    {
      'id': '1',
      'title': 'Book One',
      'author': 'Author One',
      'price': 500,
      'genres': 'Thriller',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '6',
      'title': 'New Book',
      'author': 'Author Trid',
      'price': 900,
      'genres': 'Thriller',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '8',
      'title': 'Additional Book',
      'author': 'Author Marian',
      'price': 1500,
      'genres': 'Thriller',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '10',
      'title': 'Thriller Tale',
      'author': 'Author Smith',
      'price': 750,
      'genres': 'Thriller',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '11',
      'title': 'Mystery of Night',
      'author': 'Author Lee',
      'price': 820,
      'genres': 'Thriller',
      'image': null,
      'edition': 2025,
    },

    // Romance Books
    {
      'id': '2',
      'title': 'Book Two',
      'author': 'Author Two',
      'price': 300,
      'genres': 'Romance',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '12',
      'title': 'Love Story',
      'author': 'Author Jones',
      'price': 450,
      'genres': 'Romance',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '13',
      'title': 'Romantic Sunset',
      'author': 'Author Miller',
      'price': 580,
      'genres': 'Romance',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '14',
      'title': 'Hearts United',
      'author': 'Author Taylor',
      'price': 620,
      'genres': 'Romance',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '15',
      'title': 'Forever Love',
      'author': 'Author Wilson',
      'price': 740,
      'genres': 'Romance',
      'image': null,
      'edition': 2025,
    },

    // Fantasy Books
    {
      'id': '3',
      'title': 'Book Three',
      'author': 'Author Three',
      'price': 400,
      'genres': 'Fantasy',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '16',
      'title': 'Magic Realm',
      'author': 'Author Brown',
      'price': 560,
      'genres': 'Fantasy',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '17',
      'title': 'Dragon’s Quest',
      'author': 'Author Clark',
      'price': 690,
      'genres': 'Fantasy',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '18',
      'title': 'Enchanted Lands',
      'author': 'Author Lopez',
      'price': 770,
      'genres': 'Fantasy',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '19',
      'title': 'Spellcaster',
      'author': 'Author Gonzalez',
      'price': 820,
      'genres': 'Fantasy',
      'image': null,
      'edition': 2025,
    },

    // History Books
    {
      'id': '4',
      'title': 'Book Four',
      'author': 'Author Four',
      'price': 600,
      'genres': 'History',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '20',
      'title': 'Ancient Times',
      'author': 'Author Hernandez',
      'price': 670,
      'genres': 'History',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '21',
      'title': 'Modern History',
      'author': 'Author Hall',
      'price': 740,
      'genres': 'History',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '22',
      'title': 'War Chronicles',
      'author': 'Author Young',
      'price': 880,
      'genres': 'History',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '23',
      'title': 'Cultural Heritage',
      'author': 'Author King',
      'price': 900,
      'genres': 'History',
      'image': null,
      'edition': 2025,
    },

    // Science Fiction Books
    {
      'id': '24',
      'title': 'Space Odyssey',
      'author': 'Author Scott',
      'price': 640,
      'genres': 'Science Fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '25',
      'title': 'Galaxy Wars',
      'author': 'Author Wright',
      'price': 720,
      'genres': 'Science Fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '26',
      'title': 'Time Machine',
      'author': 'Author Green',
      'price': 820,
      'genres': 'Science Fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '27',
      'title': 'Alien Invasion',
      'author': 'Author Adams',
      'price': 910,
      'genres': 'Science Fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '28',
      'title': 'Parallel Universe',
      'author': 'Author Nelson',
      'price': 980,
      'genres': 'Science Fiction',
      'image': null,
      'edition': 2025,
    },

    // Non-fiction Books
    {
      'id': '29',
      'title': 'True Stories',
      'author': 'Author Carter',
      'price': 550,
      'genres': 'Non-fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '30',
      'title': 'Life Lessons',
      'author': 'Author Mitchell',
      'price': 620,
      'genres': 'Non-fiction',
      'image': null,
    },
    {
      'id': '31',
      'title': 'Memoirs',
      'author': 'Author Perez',
      'price': 710,
      'genres': 'Non-fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '32',
      'title': 'World Affairs',
      'author': 'Author Roberts',
      'price': 780,
      'genres': 'Non-fiction',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '33',
      'title': 'Inspirations',
      'author': 'Author Phillips',
      'price': 860,
      'genres': 'Non-fiction',
      'image': null,
      'edition': 2025,
    },

    // Biography Books
    {
      'id': '34',
      'title': 'Famous Lives',
      'author': 'Author Evans',
      'price': 600,
      'genres': 'Biography',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '35',
      'title': 'Great Leaders',
      'author': 'Author Turner',
      'price': 680,
      'genres': 'Biography',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '36',
      'title': 'Personal Journeys',
      'author': 'Author Parker',
      'price': 760,
      'genres': 'Biography',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '37',
      'title': 'Historical Figures',
      'author': 'Author Collins',
      'price': 850,
      'genres': 'Biography',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '38',
      'title': 'Icons of Change',
      'author': 'Author Morris',
      'price': 920,
      'genres': 'Biography',
      'image': null,
      'edition': 2025,
    },

    // Self-Help Books
    {
      'id': '39',
      'title': 'Mindset Mastery',
      'author': 'Author Rogers',
      'price': 580,
      'genres': 'Self-Help',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '40',
      'title': 'Positive Thinking',
      'author': 'Author Reed',
      'price': 660,
      'genres': 'Self-Help',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '41',
      'title': 'Life Hacks',
      'author': 'Author Cook',
      'price': 740,
      'genres': 'Self-Help',
      'image': null,
      'edition': 2025,

    },
    {
      'id': '42',
      'title': 'Overcoming Obstacles',
      'author': 'Author Morgan',
      'price': 830,
      'genres': 'Self-Help',
      'image': null,
      'edition': 2025,
    },
    {
      'id': '43',
      'title': 'Achieve Your Goals',
      'author': 'Author Bailey',
      'price': 900,
      'genres': 'Self-Help',
      'image': null,
      'edition': 2025,
    },
  ];

  // Cart items
  final List<Map<String, dynamic>> cartItems = [];


  // Adds an image for a book
  void setImage(File? pickedImage) {
    image = pickedImage;
    notifyListeners();
  }
  void ResetImageSelection(){
    image = null;
    // notifyListeners();
  }

  // Adds a genre to the selected genres list
  void addGenre(String genre) {
    if (!selectedGenres.contains(genre)) {
      selectedGenres.add(genre);
      notifyListeners();
    }
  }

  // Removes a genre from the selected genres list
  void removeGenre(String genre) {
    selectedGenres.remove(genre);
    notifyListeners();
  }

  // Adds a book to the book list
  void addBook() {
    if (!validateForm()) {
      return; // Prevent adding the book if the form is invalid
    }

    final newBook = {
      'id': DateTime.now().toIso8601String(),
      'title': titleController.text,
      'series': seriesController.text,
      'genres': List<String>.from(selectedGenres),
      'language': languageController.text,
      'publishedDate': publishedDateController.text,
      'author': authorController.text,
      'isbn': isbnController.text,
      'publication': publicationController.text,
      'edition': editionController.text,
      'price': priceController.text,
      'copies': copiesController.text,
      'subject': subjectController.text,
      'image': image,
      'subject_id': subject_id,
      'price': priceController.text,
    };

    books.add(newBook);

    // Clear the form and genres after adding the book
    clearForm();
    notifyListeners();
  }

  bool validateForm() {
    return true;
    // bool isValid=false;
    // bool isValid = titleController.text
    //     .trim()
    //     .isNotEmpty &&
    //     seriesController.text
    //         .trim()
    //         .isNotEmpty &&
    //     selectedGenres.isNotEmpty && // Ensure at least one genre is selected
    //     languageController.text
    //         .trim()
    //         .isNotEmpty &&
    //     publishedDateController.text
    //         .trim()
    //         .isNotEmpty &&
    //     authorController.text
    //         .trim()
    //         .isNotEmpty &&
    //     isbnController.text
    //         .trim()
    //         .isNotEmpty &&
    //     publicationController.text
    //         .trim()
    //         .isNotEmpty &&
    //     editionController.text
    //         .trim()
    //         .isNotEmpty &&
    //     priceController.text
    //         .trim()
    //         .isNotEmpty &&
    //     copiesController.text
    //         .trim()
    //         .isNotEmpty &&
    //     image != null; // Ensure an image is selected

    // Validate price and copies as valid numbers only if they are not empty
    // if (priceController.text.isNotEmpty) {
    //   double? price = double.tryParse(priceController.text);
    //   if (price == null) {
    //     isValid = false; // Invalid price
    //   }
    // } else {
    //   isValid = false; // Price is required
    // }

    // if (copiesController.text.isNotEmpty) {
    //   int? copies = int.tryParse(copiesController.text);
    //   if (copies == null) {
    //     isValid = false; // Invalid number of copies
    //   }
    // } else {
    //   isValid = false; // Copies is required
    // }

    // return isValid;
  }

  // Clears the form and resets genres
  void clearForm() {
    titleController.clear();
    seriesController.clear();
    genreController.clear();
    languageController.clear();
    publishedDateController.clear();
    authorController.clear();
    isbnController.clear();
    publicationController.clear();
    editionController.clear();
    priceController.clear();
    copiesController.clear();
    selectedGenres.clear();
    subjectController.clear();
    priceController.clear();
    image ;
  }

  // Adds a book to the cart based on its unique id
  void addToCart(Map<String, dynamic> book, int quantity) {
    final index = cartItems.indexWhere((item) => item['id'] == book['id']);
    if (index != -1) {
      // Update the quantity if the book is already in the cart
      cartItems[index]['quantity'] += quantity;
    } else {
      // Add the book to the cart with the specified quantity
      cartItems.add({
        ...book,
        'quantity': quantity,
      });
    }
    notifyListeners();
  }

  // Removes a book from the cart based on its unique id
  void removeFromCart(String id) {
    cartItems.removeWhere((item) => item['id'] == id);
    notifyListeners();
  }

  // Clears the cart
  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }


  List<Map<String, dynamic>> confirmedBooks = [];

  void addConfirmedBook(Map<String, dynamic> bookData) {
    confirmedBooks.add(bookData);
    notifyListeners();
  }

  // Gets the total number of items in the cart
  double getCartItemCount() {
    return cartItems.fold(0, (sum, item) {
      final quantity = item['quantity'] is int
          ? item['quantity']
          : (item['quantity'] as num).toInt();
      return sum + quantity;
    });
  }

  // Calculates the total price of the cart
  double calculateTotalPrice() {
    return cartItems.fold(0.0, (sum, item) {
      final price = double.tryParse(item['price'].toString()) ?? 0.0;
      final quantity = item['quantity'] is int
          ? item['quantity']
          : (item['quantity'] as num).toInt();
      return sum + (price * quantity);
    });
  }

  void incrementBookQuantity(int item) {
    books[item]['quantity']++;
    notifyListeners();
  }

  void decrementBookQuantity(int item) {
    if (books[item]['quantity'] > 1) {
      books[item]['quantity']--;
      notifyListeners();
    }
  }
   String bookListingCatId="";
  void SetBookListingCatId(bookCateGory){
    bookListingCatId=bookCateGory;
    notifyListeners();
  }
  List<Map<String,dynamic>>  _BookSubCate=[];
  List<Map<String,dynamic>>  get bookSubCate => _BookSubCate;
  bool _isSubcategory=false;

  var subject_id='';
  bool get isSubCatLoading=>_isSubcategory;
  Future<void> SubCategoryList(String Cat_id)
  async{
    try{
      _isSubcategory=true;
      var resp=await Network.postRequest(endpoint: 'getSubCategory',
          postData:{
            'cat_id':Cat_id
          } );
// print(resp['Sub_Category']);
      _BookSubCate = List<Map<String, dynamic>>.from(resp['Sub_Category']);
      // return resp;
    }
    catch(e){
      print('testnew${e}');
      throw Exception('Failed to send data: $e');
    }
    finally{
      _isSubcategory=false;
      notifyListeners();
    }

  }




  Map<String, List<Map<String, String>>> subSubCategoryMap = {};
  List<Map<String, dynamic>> _currentSubjectList = [];
  List<Map<String,dynamic>>  get currentSubjectList => _currentSubjectList;
  String? selectedSubjectId = "";
  void SetSubjectId(subcat){
    selectedSubjectId=subcat;
    notifyListeners();
  }


  bool _isSub=false;
  bool get isSubLoading=>_isSub;
  String? selectedSubject = '';
  Map<String, List<Map<String, String>>> subjectMap = {};

  //Map<String, List<String>> subSubCategoryMap = {};


  Future<void> SubjectList(String subcat_id)
  async{
    try{
      _isSub=true;
      var resp=await Network.postRequest(endpoint: 'SubjectList',
          postData:{
            'subcat_id':subcat_id
          } );
      print('hh');
print(resp['Subjects']);
      _currentSubjectList = List<Map<String, dynamic>>.from(resp['Subjects']);
      print(_currentSubjectList);
      // return resp;
    }
    catch(e){

      throw Exception('Failed to send data: $e');
    }
    finally{
      _isSub=false;
      notifyListeners();
    }

  }



  Future<Map<String, dynamic>> fetchSubCategoriesAndSubjects(String Catid) async {
    final subCatData = await Api.SubCategoryList(Catid);

    Map<String, List<Map<String, String>>> subjectMap = {};






    if (subCatData['Sub_Category'] != null) {
      for (var subCat in subCatData['Sub_Category']) {
        final subCatId = subCat['id'].toString();
        final subjectData = await Api.SubSubCategoryList(subCatId);

        List<Map<String, String>> subjects = [];
        if (subjectData['Subjects'] != null) {
          subjects = List<Map<String, String>>.from(
            subjectData['Subjects'].map((item) => {
              'id': item['id'].toString(),
              'subject': item['subject_name'].toString(),
            }),
          );
        }


        subjectMap[subCatId] = subjects;
      }
    }
    // final subjectData = await Api.SubSubCategoryList(subCatId);
    //
    // List<Map<String, String>> subjects = [];
    // if (subjectData['Subjects'] != null) {
    //   subjects = List<Map<String, String>>.from(
    //     subjectData['Subjects'].map((item) => {
    //       'id': item['id'].toString(),
    //       'subject': item['subject_name'].toString(),
    //     }),
    //   );
    // }

    return {
      'subCategories': subCatData['Sub_Category'],
      'subjectMap': subjectMap,
    };
  }

  static Future<List<String>> getUniqueClassesFromBooks() async {
    try {
      var resp = await Network.getRequest(endpoint: 'booklist');
      print(resp);

      List bookList = resp['bookList'];


      final classSet = <String>{};

      for (var book in bookList) {
        final classValue = book['class'];
        if (classValue != null && classValue.toString().isNotEmpty) {

          classSet.addAll(classValue.toString().split(',').map((e) => e.trim()));
        }
      }
      print( classSet);
      return classSet.toList();
    } catch (e) {
      throw Exception('Failed to fetch class list: $e');
    }
  }


  List<Map<String, dynamic>> bookList = [];
  bool isLoading = false;
  String? selectedBookId;
  List<String> uniqueClasses = [];
  Map<String, dynamic> getBookById(String bookId) {
    try {
      return bookList.firstWhere(
            (book) => book['id'].toString() == bookId,
        orElse: () => {},
      );
    } catch (e) {
      print('Error in getBookById: $e');
      return {};
    }
  }
  Map<String, List<String>> subjectClassMap = {};
  void addSubjectClasses(String subjectId, List<String> classes) {
    subjectClassMap[subjectId] = classes;
  }
  void buildSubjectClassMap(List<dynamic> books) {
    subjectClassMap.clear();

    for (var book in books) {
      String subjectId = book['subject_id'].toString();
      String classStr = book['class'] ?? '';
      List<String> classList = classStr.split(',').map((e) => e.trim()).toList();

      if (subjectClassMap.containsKey(subjectId)) {
        subjectClassMap[subjectId]!.addAll(classList);
        subjectClassMap[subjectId] = subjectClassMap[subjectId]!.toSet().toList(); // Remove duplicates
      } else {
        subjectClassMap[subjectId] = classList;
      }
    }

    notifyListeners();
  }



  Future<void> fetchBooks() async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await Api.BookListing();
      bookList = List<Map<String, dynamic>>.from(data);


      final classSet = <String>{};
      for (var book in bookList) {
        final classField = book['class'];
        if (classField != null) {
          final classes = classField.toString().split(',');
          for (var cls in classes) {
            classSet.add(cls.trim());
          }
        }
      }
      uniqueClasses = classSet.toList();
    } catch (e) {
      print("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  void setSelectedBookId(String? id) {
    selectedBookId = id;
    notifyListeners();
  }

  void setSelectedSubjectId(String newSubjectId) {
    selectedSubjectId = newSubjectId;
  }
}
String selectedSubjectId = '';

void setSelectedSubjectId(String id) {
  selectedSubjectId = id;







}

