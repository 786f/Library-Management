

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Provider/client_signup.dart';
import '../Widgets/cardpage.dart';
import 'User Registration/employee_sign_up.dart';

class EmployeeList extends StatefulWidget {
  const EmployeeList({super.key});

  @override
  State<EmployeeList> createState() => _EmployeeListState();
}

class _EmployeeListState extends State<EmployeeList> {

  TextEditingController search = TextEditingController();
  List<dynamic> employeeList = [];
  List<dynamic> filteredEmployees = [];
  bool isLoading = true;
  String? selectedClientName;
  @override


  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClientSignUpProvider>(context, listen: false).employeelist();
    });
    search.addListener(_filterEmployees);
  }
  void _filterEmployees() {
    final query = search.text.toLowerCase();
    setState(() {
      filteredEmployees = employeeList.where((employee) {
        final name = employee['name'].toString().toLowerCase();

        return name.contains(query);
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
              'Employees',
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
      body: Consumer<ClientSignUpProvider>(
        builder: (context, pro, __) {
          if (pro.clientLoading) {
            return const Center(
              child: SpinKitFadingCircle(color: Colors.black),
            );
          }

          employeeList = pro.employeeList;
          if (filteredEmployees.isEmpty) {
            filteredEmployees = employeeList;
          }

          return Column(
            children: [
              Expanded(
                child: filteredEmployees.isEmpty
                    ? const Center(
                  child: Text(
                    "No Employee Found",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: filteredEmployees.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        showEmployeeDetails(context, filteredEmployees[index]);
                      },
                      child: CardPage(
                          name: filteredEmployees[index]['name'],
                          email: filteredEmployees[index]['email'],
                          address: filteredEmployees[index]['address'],
                          p_number: filteredEmployees[index]['p_number'],
                          onDelete: () {
                            String id = filteredEmployees[index]['id'];
                            var deleteEmployee = filteredEmployees[index];

                            final clientProvider = Provider.of<ClientSignUpProvider>(context, listen: false);
                            clientProvider.deleteEmployee(index);

                            Api.DeleteEmp(id, context).then((response) {
                              if (response['status'] == 0) {

                                clientProvider.restoreEmployee(index, deleteEmployee);

                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Failed to delete: ${response['message']}"))
                                );
                              }
                            });
                          }


                      ),
                    );

                  },

                ),

              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>EmployeeSignUp()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Header.backgroundColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "+ Add Employee",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  ),
                ),
              ),
            ],
          );
        },
      ),


    );

  }
  void showEmployeeDetails(BuildContext context, dynamic employee) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0.0),
          ),
          title: Text('Employees Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Name: ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text("${employee['name']}",style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),)
                ],
              ),
              Row(
                children: [
                  Text("Email: ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text(' ${employee['email']}',style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),),
                ],
              ),
              Row(
                children: [
                  Text("Address: ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text('${employee['address']}',style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),)
                ],
              ),
              Row(
                children: [
                  Text("Phone: ",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text(' ${employee['p_number']}',style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),)
                ],
              ),
              Row(
                children: [
                  Text("Aadhaar Number: ",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text('${employee['adhaar']}',style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),)
                ],
              ),
              Row(
                children: [
                  Text("Pan Number: ",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  Text('${employee['pencard']}',style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),)
                ],
              ),


            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

}