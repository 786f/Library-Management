import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Provider/login_provider.dart';
import 'package:library_management_system/Screens/addsubcategory.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Utils/FontStyle.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  TextEditingController cate = TextEditingController();
  TextEditingController subcat = TextEditingController();
  TextEditingController search = TextEditingController();

  List<dynamic> categoryList = [];
  List<dynamic> filteredCategories = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
   fetchCategories();
    search.addListener(_filterCategories);
  }

  void fetchCategories() async {
    var response = await Api.getCateGory();
    if (response != null) {
      setState(() {
        categoryList = response;
        filteredCategories = response;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _filterCategories() {
    final query = search.text.toLowerCase();
    setState(() {
      filteredCategories = categoryList.where((category) {
        final title = category['category'].toString().toLowerCase();
        return title.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              'Publication',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: SizedBox(
                height: 30,
                width: 100,
                child: TextField(
                  controller: search,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    filled: true,
                    fillColor: appColor.backgroundColor,
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: const Icon(Icons.search),
                  ),
                  cursorColor: const Color(0xFF5b6bf5),
                ),
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(
        child: SpinKitFadingCircle(
          color: Colors.black,
        ),
      )
          : filteredCategories.isEmpty
          ? Center(
        child: Text(
          "No Categories Found",
          style: FontStyleBoook.DataNotFoundMessage(),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.only(bottom: 70),
        itemCount: filteredCategories.length,
        itemBuilder: (context, index) {
          return ListTile(
              title: Text(
                filteredCategories[index]['category'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_drop_down_sharp),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddSubCategory(
                      Catid: filteredCategories[index]['id'],
                      CategoryName: filteredCategories[index]['category'],
                    ),
                  ),
                );
              });
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: appColor.client_btn_color,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25.0),
              ),
            ),
            builder: (context) => Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 16,
                left: 16,
                right: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'ADD CATEGORY',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: cate,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                            color: const Color(0xFF5b6bf5).withOpacity(0.5)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: Color(0xFF5b6bf5)),
                      ),
                    ),
                    cursorColor: const Color(0xFF5b6bf5),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: subcat,
                    decoration: InputDecoration(
                      labelText: 'Sub-Category',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                            color: const Color(0xFF5b6bf5).withOpacity(0.5)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(color: Color(0xFF5b6bf5)),
                      ),
                    ),
                    cursorColor: const Color(0xFF5b6bf5),
                  ),
                  const SizedBox(height: 24),
                  Consumer<LoginProvider>(
                    builder: (cntx, pro, __) {
                      return pro.isLoading
                          ? const SpinKitFadingCircle(
                        color: Colors.black,
                        size: 40.0,
                      )
                          : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColor.client_btn_color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 50),
                        ),
                        onPressed: () async {
                          pro.setLoading(true);
                          Map<String, dynamic> addCate = {
                            'category': cate.text,
                            'sub_cat': subcat.text
                          };
                          await Api.addCategory(cntx, addCate);
                          pro.setLoading(false);
                          // Navigator.pop(context);
                          fetchCategories();
                        },
                        child: const Text(
                          'Submit',
                          style: TextStyle(
                              fontSize: 16, color: Colors.white),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
        label: const Text(
          'ADD CATEGORY',
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
        icon: const Icon(Icons.add,color: Colors.white,),
      ),
    );
  }
}
