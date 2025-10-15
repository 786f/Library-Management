import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Api/Api.dart';
import 'package:library_management_system/Loader.dart';
import 'package:library_management_system/Provider/login_provider.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';
import '../Utils/FontStyle.dart';
class AddSubCategory extends StatefulWidget {
  final String Catid;
  final String CategoryName;
  AddSubCategory({required this.Catid, required this.CategoryName});

  @override
  _AddSubCategoryState createState() => _AddSubCategoryState();
}

class _AddSubCategoryState extends State<AddSubCategory> {
  final TextEditingController subCategoryController = TextEditingController();


  Map<String, List<String>> subSubCategoryMap = {};
  Set<String> expandedSubCats = {};
   late Future<Map<String, dynamic>> futureData;

  Future<Map<String, dynamic>> fetchSubCategoriesAndSubjects() async {
    final subCatData = await Api.SubCategoryList(widget.Catid);

    Map<String, List<String>> subjectMap = {};

    if (subCatData['Sub_Category'] != null) {
      for (var subCat in subCatData['Sub_Category']) {
        final subCatId = subCat['id'].toString();
        final subjectData = await Api.SubSubCategoryList(subCatId);
      //  print('qw ${subjectData}');

        List<String> subjects = [];
        if ( subjectData['Subjects'] != null) {
          subjects = List<String>.from(
            subjectData['Subjects'].map((item) => item['subject_name'] ?? item.toString()),
          );
        }
         // print('ll ${subjects}');
        subjectMap[subCatId] = subjects;
        print( 'aa ${subjectMap[subCatId]}' );
      }
    }

    return {
      'subCategories': subCatData['Sub_Category'],
      'subjectMap': subjectMap,
    };
  }

  @override
  void initState() {
    super.initState();
    futureData = fetchSubCategoriesAndSubjects();
  }

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: const Text('Sub-Category', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.all(16),
            child: Center(
              child: Text(widget.CategoryName, style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Colors.black54)),
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: futureData,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loader(color: Colors.black, size: 80.0);
                } else if (snapshot.hasData) {
                  final data = snapshot.data!;
                  final subCategoryList = data['subCategories'] as List<dynamic>;
                  subSubCategoryMap = Map<String, List<String>>.from(data['subjectMap']);
                  // print(subSubCategoryMap);
                  // print(data);

                  if (subCategoryList.isEmpty) {
                    return Center(
                      child: Text("No Any SubCategory Listed Yet", style: FontStyleBoook.DataNotFoundMessage()),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 70),
                    itemCount: subCategoryList.length,
                    itemBuilder: (context, index) {
                      final subCatId = subCategoryList[index]['id'].toString();
                      final categoryName = subCategoryList[index]['name'] ?? 'No name';
                      final subjectList = subSubCategoryMap[subCatId] ?? [];
                      print('sub ${subjectList}');

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            title: Text(categoryName, style: const TextStyle(fontWeight: FontWeight.bold)),
                            trailing: Icon(
                              expandedSubCats.contains(subCatId) ? Icons.remove_circle : Icons.add_circle,
                            ),
                            onTap: () {
                              setState(() {
                                if (expandedSubCats.contains(subCatId)) {
                                  expandedSubCats.remove(subCatId);
                                } else {
                                  expandedSubCats.add(subCatId);
                                }
                              });
                            },
                            onLongPress: () => _showSubjectBottomSheet(
                              context,
                              subCatId,
                              categoryName,
                              subjectList,
                            ),
                          ),
                          if (expandedSubCats.contains(subCatId))
                            Padding(
                              padding: const EdgeInsets.only(left: 20, bottom: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: subjectList.isNotEmpty
                                    ? subjectList
                                    .map((subName) => Text('- $subName', style: const TextStyle(color: Colors.black, fontSize: 15)))
                                    .toList()
                                    : [const Text("No Sub-Sub Category added.", style: TextStyle(color: Colors.grey))],
                              ),
                            ),
                        ],
                      );
                    },
                  );
                } else {
                  return Center(child: Text("No Any Subcategory Found"));
                }
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: appColor.client_btn_color,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: TextButton(
                onPressed: _showAddSubCategoryBottomSheet,
                child: const Text(
                  '+ ADD SUB-CATEGORY',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  void _showAddSubCategoryBottomSheet() {
    final appColor = AppColor();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25.0))),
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
            const Text('ADD SUB-CATEGORY', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            TextField(
              controller: subCategoryController,
              decoration: InputDecoration(
                labelText: 'Sub-Category',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(color: const Color(0xFF5b6bf5).withOpacity(0.5)),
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
              builder: (cntx, pro, __) => pro.isLoading
                  ? const SpinKitFadingCircle(size: 20, color: Colors.black)
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColor.client_btn_color,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
                ),
                onPressed: () async {
                  pro.setLoading(true);
                  Map<String, dynamic> data = {
                    'cat': widget.Catid.trim(),
                    'sub_cat': subCategoryController.text.trim()
                  };
                  await Api.addSubCategory(context, data);
                  pro.setLoading(false);
                  Navigator.pop(context);
                },
                child: const Text('Submit', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showSubjectBottomSheet(
      BuildContext context,
      String subCatId,
      String categoryName,
      List<String> subjectList,
      ) {
    final TextEditingController subjectController = TextEditingController();
    final appColor = AppColor();
    List<String> tempList = List.from(subjectList);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 16,
            left: 16,
            right: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(categoryName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: subjectController,
                        decoration: InputDecoration(
                          labelText: 'Add Sub-Sub-Category',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: const Color(0xFF5b6bf5).withOpacity(0.5)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: const BorderSide(color: Color(0xFF5b6bf5)),
                          ),
                        ),
                        cursorColor: const Color(0xFF5b6bf5),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle, color: Color(0xFF5b6bf5)),
                      onPressed: () async {
                        final subjectName = subjectController.text.trim();
                        if (subjectName.isEmpty) return;

                        try {
                          final response = await Api.addSubject(subCatId, subjectName);

                          if (response['status'] == true) {
                            subjectController.clear();

                            final updatedList = await Api.SubSubCategoryList(subCatId);
                            if (updatedList['status'] == true && updatedList['Subjects'] != null) {
                              List<String> fetchedSubjects = List<String>.from(
                                updatedList['Subjects'].map((item) => item['name'] ?? item.toString()),
                              );

                              setModalState(() {
                                tempList = fetchedSubjects;
                              });

                              setState(() {
                                subSubCategoryMap[subCatId] = fetchedSubjects;
                                expandedSubCats.add(subCatId);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Subject "$subjectName" added successfully')),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(response['message'] ?? 'Failed to add subject')),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('An error occurred: $e')),
                          );
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),


                tempList.isNotEmpty
                    ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: tempList.map((subName) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.arrow_right, size: 20),
                        Expanded(child: Text('- $subName', style: const TextStyle(fontSize: 14))),
                      ],
                    ),
                  )).toList(),
                )
                    : const Text("No Sub-Sub Category added."),

                const SizedBox(height: 24),


                Consumer<LoginProvider>(
                  builder: (cntx, pro, __) => pro.isLoading
                      ? const SpinKitFadingCircle(color: Colors.black, size: 40.0)
                      : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColor.client_btn_color,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
                    ),
                    onPressed: () async {
                      pro.setLoading(true);
                      try {
                        final updatedList = await Api.SubSubCategoryList(subCatId);
                        if (updatedList['status'] == true && updatedList['Subjects'] != null) {
                          setState(() {
                            subSubCategoryMap[subCatId] = List<String>.from(
                              updatedList['Subjects'].map((item) => item['name'] ?? item.toString()),
                            );
                            expandedSubCats.add(subCatId);
                          });
                        }
                        Navigator.pop(context);
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error submitting data')),
                        );
                      } finally {
                        pro.setLoading(false);
                      }
                    },
                    child: const Text('Submit', style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
