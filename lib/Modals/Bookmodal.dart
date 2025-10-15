class Bookmodal {
  List<BookList>? bookList;

  Bookmodal({this.bookList});

  Bookmodal.fromJson(Map<String, dynamic> json) {
    if (json['bookList'] != null) {
      bookList = <BookList>[];
      json['bookList'].forEach((v) {
        bookList!.add(new BookList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.bookList != null) {
      data['bookList'] = this.bookList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BookList {
  String? title;
  String? bookId;
  String? id;
  String? series;
  String? images;
  String? category;
  String? subCategory;
  String? language;
  String? publishedDate;
  String? authorName;
  String? isbn;
  String? publication;
  String? bookedition;
  String? priceWithCurrencySymbol;
  int? price;
  int? tStocks;
  String? createdOn;

  BookList(
      {this.title,
        this.bookId,
        this.id,
        this.series,
        this.images,
        this.category,
        this.subCategory,
        this.language,
        this.publishedDate,
        this.authorName,
        this.isbn,
        this.publication,
        this.bookedition,
        this.priceWithCurrencySymbol,
        this.price,
        this.tStocks,
        this.createdOn});

  BookList.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    bookId = json['book_id'];
    id = json['id'];
    series = json['series'];
    images = json['images'];
    category = json['category'];
    subCategory = json['sub_category'];
    language = json['language'];
    publishedDate = json['published_date'];
    authorName = json['author_name'];
    isbn = json['isbn'];
    publication = json['publication'];
    bookedition = json['bookedition'];
    priceWithCurrencySymbol = json['priceWithCurrencySymbol'];
    price = json['price'];
    tStocks = json['t_stocks'];
    createdOn = json['created_on'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['book_id'] = this.bookId;
    data['id'] = this.id;
    data['series'] = this.series;
    data['images'] = this.images;
    data['category'] = this.category;
    data['sub_category'] = this.subCategory;
    data['language'] = this.language;
    data['published_date'] = this.publishedDate;
    data['author_name'] = this.authorName;
    data['isbn'] = this.isbn;
    data['publication'] = this.publication;
    data['bookedition'] = this.bookedition;
    data['priceWithCurrencySymbol'] = this.priceWithCurrencySymbol;
    data['price'] = this.price;
    data['t_stocks'] = this.tStocks;
    data['created_on'] = this.createdOn;
    return data;
  }
}
