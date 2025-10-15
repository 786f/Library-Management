// ignore_for_file: deprecated_member_use

 import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_management_system/Screens/dashboard_screen.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/Provider/book_provider.dart';

class BookListing extends StatefulWidget {
  const BookListing({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BookListingState createState() => _BookListingState();
}

class _BookListingState extends State<BookListing> {
  List<String> availableGenres = [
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

  String? selectedGenre = 'Fiction'; // Default genre
  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();
    final bookProvider = Provider.of<BookProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Book"),
        backgroundColor: appColor.client_btn_color,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: appColor.backgroundColor,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Book Information",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: appColor.textColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    label: "Title",
                    controller: bookProvider.titleController,
                    icon: Icons.book,
                  ),
                  _buildTextField(
                    label: "Series",
                    controller: bookProvider.seriesController,
                    icon: Icons.bookmark,
                  ),
                  // Genre dropdown field
                  Text(
                    "Genres/Category",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: appColor.textColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButton<String>(
                    value: bookProvider.selectedGenres.isNotEmpty
                        ? bookProvider.selectedGenres.first
                        : null, // Display the first selected genre
                    hint: Text("Select Genre"),
                    onChanged: (String? newValue) {
                      if (newValue != null &&
                          !bookProvider.selectedGenres.contains(newValue)) {
                        bookProvider.addGenre(
                            newValue); // Add the genre using the provider
                      }
                    },
                    items: bookProvider.availableGenres
                        .map<DropdownMenuItem<String>>((String genre) {
                      return DropdownMenuItem<String>(
                        value: genre,
                        child: Text(genre),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 10),
                  _buildTextField(
                    label: "Language",
                    controller: bookProvider.languageController,
                    icon: Icons.language,
                  ),
                  _buildDatePickerField(
                    label: "Published Date",
                    controller: bookProvider.publishedDateController,
                    icon: Icons.date_range,
                    parentContext: context,
                  ),
                  _buildTextField(
                    label: "Author’s Name",
                    controller: bookProvider.authorController,
                    icon: Icons.person,
                  ),
                  _buildTextField(
                    label: "ISBN",
                    controller: bookProvider.isbnController,
                    icon: Icons.code,
                  ),
                  _buildTextField(
                    label: "Publication",
                    controller: bookProvider.publicationController,
                    icon: Icons.publish_rounded,
                  ),
                  _buildTextField(
                    label: "Book Edition",
                    controller: bookProvider.editionController,
                    icon: Icons.bookmark_border,
                  ),
                  _buildTextField(
                    label: "Price",
                    controller: bookProvider.priceController,
                    icon: Icons.currency_rupee_sharp,
                    keyboardType: TextInputType.number,
                  ),
                  _buildTextField(
                    label: "Quantity Label",
                    controller: bookProvider.copiesController,
                    icon: Icons.copy,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () async {
                      // Allow user to select or update image without any validation
                      final pickedFile = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                      );

                      if (pickedFile != null) {
                        bookProvider.setImage(File(pickedFile
                            .path)); // Set or update the selected image
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      height: 100, // Increase height to fit preview image
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Display the text if no image is selected
                          bookProvider.image == null
                              ? Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.camera_alt,
                                color: appColor.textColor,
                                size: 30,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Tap to select image',
                                  style: TextStyle(
                                    color: appColor.textColor,
                                    fontSize: 16,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                              : Column(
                            children: [
                              // Display "Image Added" message when image is selected
                              Text(
                                'Image added',
                                style: TextStyle(
                                  color: appColor.textColor,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(
                                  height:
                                  8), // Space between text and preview
                              // Display small preview of selected image
                              SizedBox(
                                width: 50, // Small preview size
                                height: 50,
                                child: Image.file(
                                  bookProvider.image!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      if (bookProvider.validateForm()) {
                        bookProvider.addBook();
                        _showSnackbar(context, "Book added successfully!");

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookDashboard(),
                          ),
                        );
                      } else {
                        _showSnackbar(context, "Please fill all the fields.");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColor.employee_btn_color,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Add Book",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildTextField({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  TextInputType keyboardType = TextInputType.text,
}) {
  final appColor = AppColor();
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: appColor.textColor),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white),
        labelText: label,
        labelStyle: TextStyle(color: appColor.textColor),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: appColor.textColor),
        ),
      ),
    ),
  );
}

// New method to show Date Picker for "Published Date"
Widget _buildDatePickerField({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  required BuildContext parentContext,
}) {
  final appColor = AppColor();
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
          controller.text =
          "${selectedDate.toLocal()}".split(' ')[0]; // Format the date
        }
      },
      child: AbsorbPointer(
        child: TextField(
          controller: controller,
          style: TextStyle(color: appColor.textColor),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.white),
            labelText: label,
            labelStyle: TextStyle(color: appColor.textColor),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: appColor.textColor),
            ),
          ),
        ),
      ),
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
