


import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Provider/client_signup.dart';
import '../Utils/colors.dart';
import '../Widgets/cardpage.dart';
import 'User Registration/client_sign_up.dart';

class ClientListing extends StatefulWidget {
  const ClientListing({super.key});

  @override
  State<ClientListing> createState() => _ClientListingState();
}

class _ClientListingState extends State<ClientListing> {

  TextEditingController search = TextEditingController();
  List<dynamic> clientsList = [];
  List<dynamic> filteredClients = [];
  bool isLoading = true;
  String? selectedClientName;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClientSignUpProvider>(context, listen: false).clientlist();

    });
  //  fetchClients();
    search.addListener(_filterClients);
  }

  // void fetchClients() async {
  //   var response = await Provider.of<ClientSignUpProvider>(context, listen: false).clientlist();
  //   if (response != null) {
  //     setState(() {
  //       clientsList = response;
  //       filteredClients = response;
  //       isLoading = false;
  //     });
  //   } else {
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  // }

  void _filterClients() {
    final query = search.text.toLowerCase();
    setState(() {
      filteredClients = clientsList.where((client) {
        final name = client['name'].toString().toLowerCase();

        return name.contains(query);
      }).toList();
    });
  }
  // void _deleteEmployee(int index) {
  //   setState(() {
  //     clientsList.removeAt(index);
  //     filteredClients = List.from(clientsList);
  //   });
  // }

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
              'Clients',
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

          clientsList = pro.clientList;
          if (filteredClients.isEmpty) {
            filteredClients = clientsList;
          }

          return Column(
            children: [
              Expanded(
                child: filteredClients.isEmpty
                    ? const Center(
                  child: Text(
                    "No Clients Found",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: filteredClients.length,
                  itemBuilder: (context, index) {
                    return CardPage(
                      name: filteredClients[index]['name'],
                      email: filteredClients[index]['email'],
                      address: filteredClients[index]['address'],
                      p_number: filteredClients[index]['p_number'],

                        onDelete: () {
                          String id = filteredClients[index]['id'];
                          var deletedClient = filteredClients[index];

                          final clientProvider = Provider.of<ClientSignUpProvider>(context, listen: false);
                          clientProvider.deleteClient(index);

                          Api.DeleteCln(id, context).then((response) {
                            if (response['status'] == 0) {

                              clientProvider.restoreClient(index, deletedClient);


                            }
                          });
                        }



                      // onDelete: () {
                      //   String id = filteredClients[index]['id'];
                      //   Api.DeleteCln(id, context);
                      // },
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
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ClientSignUp()));
                      //fetchClients();
                      },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Header.backgroundColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "+ Add Clients",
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
}
