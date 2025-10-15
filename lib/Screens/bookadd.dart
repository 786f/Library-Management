import 'dart:io';
import 'package:path/path.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_management_system/Api/Api.dart';
import 'package:library_management_system/Loader.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Screens/dashboard_screen.dart';
import 'package:library_management_system/Utils/FontStyle.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/Widgets/ProgressInTextBox.dart';
import 'package:provider/provider.dart';

import '../Provider/login_provider.dart';
import '../sidebar.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class BookAdd extends StatefulWidget {
  BookAdd({super.key});
  @override
  State<BookAdd> createState() => _BookAddState();
}

class _BookAddState extends State<BookAdd> {
  final TextEditingController subjectController = TextEditingController();

  //final List<String> subjects = ['Maths', 'Hindi', 'English', 'Science', 'History'];
  final List<String> classes =
      List.generate(12, (index) => 'Class ${index + 1}');

  String? selectedSubject;
  List<String> selectedClasses = [];
  @override
  int i = 0;
  // var CategoryList;
  late Future<List> CategoryList;
  void initState() {
    BookProvider();
    super.initState();
    CategoryList = Api.getCateGory();

    super.initState();
  }

  final List<Map<String, dynamic>> categories = [];
  final List<Map<String, dynamic>> SubCategoriesData = [];
  // final List<String> categories = [
  //   'Contemporary Romance',
  //   'Historical Romance',
  //   'Dark Romance',
  //   'Erotic Romance',
  //   'Paranormal Romance',
  //   'Sci-Fi Romance',
  //   'Fantasy Romance',
  //   'Urban Fantasy Romance',
  //   'Romantic Suspense',
  // ];

  String? selectedCategory = '';
  String? selectedSubCategory = '';
  late List<Map<String, dynamic>> availableGenres;
  List<Map<String, dynamic>> availableSaubCat = [];
  Map<String, List<String>> subjectMap = {};
  List<String> currentSubjectList = [];
  String? selectedSubCategoryId;

  //
  // List<String> availableGenres = [
  //   'Fiction',
  //   'Non-fiction',
  //   'Science Fiction',
  //   'Romance',
  //   'Mystery',
  //   'Fantasy',
  //   'Thriller',
  //   'Biography',
  //   'History',
  //   'Self-Help',
  // ];

  String? selectedGenre = '';
  var getSubct;
  @override
  void dispose() {
    subjectController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context, listen: false);
    // if(i==0){
    //   bookProvider.ResetImageSelection();
    // }
    i++;
    final appColor = AppColor();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: const Text(
            'Add Book',
            style: TextStyle(
                fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: appColor.employee_btn_color,
          elevation: 5,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: appColor.backgroundColor,
        ),
        child: Center(
          child: FutureBuilder(
              future: CategoryList,
              builder: (context, snapshot) {
                // print('dfd');
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loader(color: Colors.black);
                } else if (snapshot.hasData) {
                  var CategoryDetails = snapshot.data;
                  // print(CategoryDetails);
                  availableGenres =
                      List<Map<String, dynamic>>.from(CategoryDetails!);
                  // for(var catename)
// print(availableGenres);
                  if (CategoryDetails != null) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          _buildTextField(
                            label: "Title",
                            controller: bookProvider.titleController,
                            icon: Icons.book,
                            appColor: appColor,
                          ),
                          _buildTextField(
                            label: "Series",
                            controller: bookProvider.seriesController,
                            icon: Icons.bookmark,
                            appColor: appColor,
                          ),
                          Consumer<BookProvider>(builder: (cntx, BookPRo, __) {
                            return _buildDropdownField(
                              label: "Category",
                              availableGenres: availableGenres,
                              selectedGenre: selectedGenre,
                              appColor: appColor,
                              onChanged: (String? newValue) async {
                                selectedGenre = newValue;
                                bookProvider.SubCategoryList(newValue!);
                                BookPRo.SetBookListingCatId(newValue);
                                // final result = await BookPRo.fetchSubCategoriesAndSubjects(newValue);
                                //
                                //   BookPRo.subSubCategoryMap = result['subjectMap'];
                              },
                              Type: true,
                            );
                          }),
                          Consumer<BookProvider>(builder: (cntx, BookPRo, __) {
                            // bool IsCategoryChange=BookPRo.bookListingCatId!=null && BookPRo.bookListingCatId!="" && BookPRo.bookListingCatId.isNotEmpty;
                            // if(IsCategoryChange){
                            //   Api.SubCategoryList(BookPRo.bookListingCatId).then((subcatData) {
                            //     availableSaubCat=subcatData['Sub_Category'];
                            //   print(subcatData['Sub_Category']);
                            //   }).catchError((error) {
                            //   });
                            //   print(BookPRo.bookListingCatId);
                            // }
                            // print(BookPRo.bookSubCate);
                            if (BookPRo.isSubCatLoading) {
                              return LoadingMessageWidget(
                                message: 'Please Wait',
                                isLoading: true,
                              );
                            } else if (BookPRo.bookSubCate.isEmpty) {
                              return LoadingMessageWidget(
                                message: 'No Any SubCategory Found',
                                isLoading: false,
                              );
                            } else {

                              return _buildDropdownField(
                                Type: false,
                                label: "Sub-Category",
                                availableGenres: BookPRo.bookSubCate,
                                selectedGenre: selectedSubCategory,
                                appColor: appColor,
                                onChanged: (String? newValue) {
                                  // print(selectedSubCategory);
                                  bookProvider.SubjectList(newValue!);
                                  BookPRo.SetSubjectId(newValue);
                                  selectedSubCategory = newValue;
                                },
                              );
                            }
                          }),

                          SizedBox(height: 15),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Consumer<BookProvider>(
                                      builder: (cntx, BookPRo, __) {
                                        if (BookPRo.isSubLoading) {
                                          return LoadingMessageWidget(message: 'Please Wait', isLoading: true);
                                        } else if (BookPRo.currentSubjectList.isEmpty) {
                                          return LoadingMessageWidget(message: 'No Subject Found', isLoading: false);
                                        } else {
                                          return _buildDropdownField(
                                            Type: false,
                                            label: "Subject",
                                            availableGenres: BookPRo.currentSubjectList,
                                            selectedGenre: BookPRo.selectedSubjectId,
                                            appColor: appColor,
                                            onChanged: (String? newValue) {
                                              print('id: ${newValue}');
                                              BookPRo.SetSubjectId(newValue);
                                              if (newValue == null) return;

                                              BookPRo.selectedSubjectId = newValue;

                                              final selectedMap = BookPRo.currentSubjectList
                                                  .firstWhere(
                                                (element) =>
                                                    element['id'] == newValue,
                                                orElse: () => {'subject': ''},
                                              );

                                              final selectedName =
                                                  selectedMap['name'] ?? '';

                                              BookPRo.selectedSubject =
                                                  selectedName;
                                              BookPRo.subjectController.text =
                                                  selectedName;

                                              print(BookPRo
                                                  .subjectController.text);

                                              print('ID: $newValue');
                                              print(' Name: $selectedName');

                                              //  BookPRo.notifyListeners();
                                            },
                                          );
                                        }
                                      },
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 60,
                                      child: MultiSelectDialogField(
                                        items: classes
                                            .map((cls) =>
                                                MultiSelectItem<String>(cls, cls))
                                            .toList(),
                                        title: const Text("Classes"),
                                        buttonText: const Text("Select Classes"),
                                        buttonIcon: Icon(Icons.class_,
                                            color: appColor.employee_btn_color),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(
                                            color: appColor.employee_btn_color
                                                .withOpacity(0.5),
                                          ),
                                        ),
                                        onConfirm: (values) {
                                          setState(() {
                                            selectedClasses =
                                                values.cast<String>();
                                          });
                                        },
                                        chipDisplay:
                                            MultiSelectChipDisplay.none(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Center(
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: selectedClasses.map((cls) {
                                return Chip(
                                  label: Text(cls),
                                  backgroundColor: Colors.blue.shade100,
                                  deleteIcon: const Icon(Icons.close),
                                  onDeleted: () {
                                    setState(() {
                                      selectedClasses.remove(cls);
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),

                          _buildTextField(
                            label: "Publication",
                            controller: bookProvider.publicationController,
                            icon: Icons.publish_rounded,
                            appColor: appColor,
                          ),
                          _buildTextField(
                            label: "Author’s Name",
                            controller: bookProvider.authorController,
                            icon: Icons.person,
                            appColor: appColor,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildDatePickerField(
                                  label: "Published Date",
                                  controller: bookProvider.publishedDateController,
                                  icon: Icons.date_range,
                                  appColor: appColor,
                                  parentContext: context,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildTextField(
                                  label: "Price/Unit",
                                  controller: bookProvider.priceController,
                                  icon: Icons.money,
                                  appColor: appColor,
                                ),
                              ),
                            ],
                          ),
                          _buildTextField(
                            label: "ISBN CODE",
                            controller: bookProvider.isbnController,
                            icon: Icons.code,
                            appColor: appColor,
                          ),

                          Row(
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  label: "Language",
                                  controller: bookProvider.languageController,
                                  icon: Icons.language,
                                  appColor: appColor,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildTextField(
                                  label: "Edition",
                                  controller: bookProvider.editionController,
                                  icon: Icons.bookmark_border,
                                  appColor: appColor,
                                ),
                              ),
                            ],
                          ),

                          Consumer<BookProvider>(builder: (cntx, BookP, __) {
                            return _selectImage(
                              label: 'Select Book Image',
                              icon: Icons.image,
                              appColor: appColor,
                              bookProvider: BookP,
                            );
                          }),
                          // const SizedBox(height: 20),
                          Consumer<BookProvider>(
                            builder: (cntx, BookP, __) {
                              print(BookP.image);
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                height: BookP.image == null ? 100 : 200,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.white.withOpacity(0.5)),
                                ),
                                child: BookP.image == null
                                    ? const Center(child: Text("No image selected", style: TextStyle(color: Colors.white)))
                                    : Center(
                                  child: Image.file(
                                    BookP.image!,
                                    width: 180,
                                    height: 180,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 30),
                          Consumer<LoginProvider>(builder: (cntx, prov, __) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: prov.isLoading
                                  ? Loader(
                                      color: Colors.black,
                                      size: 44,
                                    )
                                  : Center(
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          if (bookProvider.validateForm()) {
                                            prov.setLoading(true);

                                            String subjectId = bookProvider
                                                .selectedSubjectId
                                                .toString();
                                            String subjectName = bookProvider
                                                .subjectController.text
                                                .trim();

                                            // if ((subjectId.isEmpty || subjectId == '') && subjectName.isEmpty) {
                                            //   prov.setLoading(false);
                                            //   Api.AppDialog(cntx, 'message');
                                            //   return;
                                            // }

                                            //
                                            // if (selectedSubCategory == null || selectedSubCategory!.isEmpty) {
                                            //   prov.setLoading(false);
                                            //   Api.AppDialog(cntx, 'message');
                                            //   return;
                                            // }

                                            try {
                                             // var subjectResp =
                                                  // await Api.addSubject(
                                                  //     subjectId, subjectName);

                                              // if (subjectResp['status'] == 1) {
                                              //   String newSubjectId =
                                              //       subjectResp['id']
                                              //           .toString();
                                              //   bookProvider
                                              //       .setSelectedSubjectId(
                                              //           newSubjectId);

                                                // subjectId = subjectResp['id'] ?? '';
                                                Map<String, dynamic> Bookadd = {
                                                 if (bookProvider.image != null) 'images': bookProvider.image,
                                                  'title': bookProvider.titleController.text.trim(),
                                                  'series': bookProvider.seriesController.text.trim(),
                                                  'category': selectedGenre,
                                                  'sub_category': selectedSubCategory,
                                                  'language': bookProvider.languageController.text.trim(),
                                                  'published_date': bookProvider.publishedDateController.text.trim(),
                                                  'authorname': bookProvider.authorController.text.trim(),
                                                  'isbn': bookProvider.isbnController.text.trim(),
                                                  'publication': bookProvider.publicationController.text.trim(),
                                                  'bookedition': bookProvider.editionController.text.trim(),
                                                  'subject_id': bookProvider.selectedSubjectId,
                                                  'class': selectedClasses.join(',').trim(),
                                                  'price': bookProvider.priceController.text.trim(),
                                                };

                                                // Map<String, dynamic> Bookadd = {
                                                //   'image': bookProvider.image,
                                                //   'title': bookProvider.titleController.text,
                                                //   'series': bookProvider.seriesController.text,
                                                //   'category': selectedGenre,
                                                //   'sub_category': selectedSubCategory,
                                                //   'language': bookProvider.languageController.text,
                                                //   'pdate': bookProvider.publishedDateController.text,
                                                //   'authoer_name': bookProvider.authorController.text,
                                                //   'isbn': bookProvider.isbnController.text,
                                                //   'publication': bookProvider.publicationController.text,
                                                //   'bookedition': bookProvider.editionController.text,
                                                //   //'subject': bookProvider.subjectController.text.trim(),
                                                //   'subject_id': bookProvider.selectedSubjectId,
                                                //   'class': selectedClasses.join(','),
                                                // };

                                                var resps =
                                                    await Api.addBook(Bookadd);
                                                prov.setLoading(false);
                                                print(resps);
                                                Api.AppDialog(
                                                    cntx, resps['message']);
                                                print(resps['message']);
                                              // } else {
                                              //   prov.setLoading(false);
                                              //   Api.AppDialog(
                                              //       cntx,
                                              //       subjectResp['message'] ??
                                              //           "Failed to add subject");
                                              // }
                                            } catch (e) {
                                              prov.setLoading(false);
                                              Api.AppDialog(cntx, "Error: $e");
                                              print("Error: $e");
                                            }
                                          } else {
                                            Api.AppDialog(cntx,
                                                "Please fill all the fields");
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              appColor.employee_btn_color,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.3,
                                            vertical: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.02,
                                          ),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12)),
                                        ),
                                        child: const Text("Add Book",
                                            style: TextStyle(
                                                fontSize: 18,
                                                color: Colors.white)),
                                      ),
                                    ),
                            );
                          }),
                        ],
                      ),
                    );
                  } else {
                    return Text(
                      "No Any Category Found \n Please Add Category First",
                      style: FontStyleBoook.DataNotFoundMessage(),
                    );
                  }
                } else {
                  return Text(
                    "No Any Category Found \n Please Add Category First",
                    style: FontStyleBoook.DataNotFoundMessage(),
                  );
                }
              }),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required AppColor appColor,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: appColor.textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: appColor.employee_btn_color),
          labelText: label,
          labelStyle: TextStyle(color: appColor.textColor),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide:
                BorderSide(color: appColor.employee_btn_color.withOpacity(0.5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: appColor.employee_btn_color),
          ),
        ),
      ),
    );
  }

  Widget _selectImage({
    required String label,
    required bookProvider,
    // required TextEditingController controller,
    required IconData icon,
    required AppColor appColor,
    // TextInputType keyboardType = TextInputType.text,
  }) {
    String selectionMsg = "";
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        onTap: () async {
          final pickedFile =
              await ImagePicker().pickImage(source: ImageSource.gallery);
          // print(pickedFile);
          if (pickedFile != null) {
            // selectionMsg = basename(File(pickedFile.path));
            bookProvider.setImage(File(pickedFile.path));
            selectionMsg = "Image is Selected";
          }
        },
        readOnly: true,
        // controller: controller,
        // keyboardType: keyboardType,
        initialValue: selectionMsg,
        style: TextStyle(color: appColor.textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: appColor.employee_btn_color),
          labelText: label,
          labelStyle: TextStyle(color: appColor.textColor),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide:
                BorderSide(color: appColor.employee_btn_color.withOpacity(0.5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: appColor.employee_btn_color),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required AppColor appColor,
    required BuildContext parentContext,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: () async {
          final selectedDate = await showDatePicker(
            context: parentContext,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime(2101),
          );
          if (selectedDate != null) {
            controller.text = "${selectedDate.toLocal()}".split(' ')[0];
          }
        },
        child: AbsorbPointer(
          child: TextField(
            controller: controller,
            style: TextStyle(color: appColor.textColor),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: appColor.employee_btn_color),
              labelText: label,
              labelStyle: TextStyle(color: appColor.textColor),
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(
                    color: appColor.employee_btn_color.withOpacity(0.5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(color: appColor.employee_btn_color),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required bool Type,
    required String label,
    required List<Map<String, dynamic>> availableGenres,
    required String? selectedGenre,
    required AppColor appColor,
    required ValueChanged<String?> onChanged,
  }) {
    final dropdownItems = availableGenres.map((item) {
      final id = item['id'].toString();
      final name = Type ? item['category'] : item['name'];

      return DropdownMenuItem<String>(
        value: id,
        child: Text(
          name,
          style: TextStyle(color: appColor.textColor),
        ),
      );
    }).toList();

    final hasValidSelection =
        dropdownItems.any((item) => item.value == selectedGenre);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        value: hasValidSelection ? selectedGenre : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: appColor.textColor),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide:
                BorderSide(color: appColor.employee_btn_color.withOpacity(0.5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: appColor.employee_btn_color),
          ),
        ),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
        items: dropdownItems,
        onChanged: onChanged,
      ),
    );
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
