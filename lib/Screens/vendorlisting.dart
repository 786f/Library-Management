import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import '../Api/Api.dart';
import '../Provider/VendorProvider.dart';
import '../Utils/colors.dart';
import '../Widgets/cardpage.dart';
import 'User Registration/vendor_sign_up.dart';

class VendorListing extends StatefulWidget {
  const VendorListing({super.key});

  @override
  State<VendorListing> createState() => _VendorListingState();
}


class _VendorListingState extends State<VendorListing> {

  TextEditingController search = TextEditingController();
  List<dynamic> vendorsList = [];
  List<dynamic> filteredVendors = [];
  bool isLoading = true;
  String? selectedVendorName;


  @override
  void initState() {
    super.initState();
    fetchVendor();
    search.addListener(_filterVendors);
  }

  void fetchVendor() async {
    final vendorProvider = Provider.of<VendorProvider>(context, listen: false);
    await vendorProvider.VendorList();
    setState(() {
      vendorsList = vendorProvider.vendorsList;
      filteredVendors = vendorsList;
      isLoading = false;
    });
  }

  void _filterVendors() {
    final query = search.text.toLowerCase();
    setState(() {
      filteredVendors = vendorsList
          .where((vendor) => vendor['name'].toLowerCase().contains(query))
          .toList();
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
              'Vendors',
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

      body: Consumer<VendorProvider>(
        builder: (context, pro, __) {
          if (pro.vendorLoading) {
            return const Center(
              child: SpinKitFadingCircle(color: Colors.black),
            );
          }

          vendorsList = pro.vendorsList;
          if (filteredVendors.isEmpty) {
            filteredVendors = vendorsList;
          }

          return Column(
            children: [
              Expanded(
                child: filteredVendors.isEmpty
                    ? const Center(
                  child: Text(
                    "No Vendors Found",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: filteredVendors.length,
                  itemBuilder: (context, index) {
                    return CardPage(
                      name: filteredVendors[index]['name'],
                      email: filteredVendors[index]['email'],
                      address: filteredVendors[index]['address'],
                      p_number: filteredVendors[index]['p_number'],
                        onDelete: () async {
                          String id = filteredVendors[index]['id'];
                          var deletedVendor = filteredVendors[index];

                          final vendorProvider = Provider.of<VendorProvider>(context, listen: false);
                          vendorProvider.deleteVendor(index);

                          final response = await Api.DeleteVnd(id, context);

                          if (response['status'] == 0) {
                            vendorProvider.restoreVendor(index, deletedVendor);
                          }
                        }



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
                      //fetchVendor();
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VendorSignUp(fetchVendor())));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Header.backgroundColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "+ Add Vendor",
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
