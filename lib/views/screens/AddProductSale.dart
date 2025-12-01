import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/InventoryController.dart';
import 'package:fitness_force_desktop_app/controllers/ProductSaleController.dart';
import 'package:fitness_force_desktop_app/models/Inventory.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddProductSale extends StatefulWidget {
  const AddProductSale({super.key});

  @override
  State<AddProductSale> createState() => _AddProductSaleState();
}

class _AddProductSaleState extends State<AddProductSale> {
  ProductSaleController controller = Get.put(ProductSaleController());
  InventoryController inventoryController = Get.put(InventoryController());
  final searchController = TextEditingController().obs;
  bool isLoading = true;
  String monthDropdownvalue = 'Month';
  String yearDropDownvalue = 'Year';
  List<Inventory> inventoryList = [];
  List<Inventory> filteredInventory = [];
  RxBool showSuggessions = false.obs;
  String selectedInventoryId = "";
  int selectedInventoryQuantity = 0;

  @override
  void initState() {
    super.initState();
    getValues();
  }

  void filterInventory(String query) {
    if (query.isEmpty) {
      if (mounted) {
        setState(() {
          filteredInventory = List.from(inventoryList);
          showSuggessions.value = false;
        });
      }
    } else {
      filteredInventory = inventoryList
          .where(
            (Inventory) =>
                Inventory.name!.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      if (mounted) {
        setState(() {
          showSuggessions.value = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),

          // NOTE: don't use Expanded here — use conditional widgets
          child: isLoading
              ? const SizedBox(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Color(MyColors.themeColor),
                    ),
                  ),
                )
              : Stack(
                  children: [
                    // MAIN FORM (centered & scrollable)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              // Product Name + Purchase Price
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Textformfield1(
                                          labelText: "Product Name",
                                          readOnly: true,
                                          fieldController: controller
                                              .nameFieldController(),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Textformfield1(
                                          labelText: "Puchase Price",
                                          readOnly: true,
                                          fieldController: controller
                                              .purchaseAmountController(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8.0),

                              // Selling Price + Quantity
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Align(
                                              alignment: Alignment.topLeft,
                                              child: HeadingTextW500(
                                                text: "Selling Price",
                                                centerAlign: false,
                                                size: 15,
                                                color: MyColors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            SizedBox(
                                              height: 36,
                                              child: TextFormField(
                                                onChanged: (value) {
                                                  manageTotal();
                                                },
                                                controller: controller
                                                    .productSellingAmountFieldController(),
                                                readOnly: false,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                  color: Color(
                                                    MyColors.lightBlack,
                                                  ),
                                                ),
                                                cursorColor: const Color(
                                                  MyColors.grayUnFocus,
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                      ),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .never,
                                                  labelStyle: const TextStyle(
                                                    color: Color.fromARGB(
                                                      255,
                                                      202,
                                                      201,
                                                      201,
                                                    ),
                                                    fontSize: 14,
                                                  ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: Color(
                                                                MyColors
                                                                    .grayUnFocus,
                                                              ),
                                                              width: 1,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8.0,
                                                            ),
                                                      ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: Color(
                                                                MyColors
                                                                    .themeColor,
                                                              ),
                                                              width: 1,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8.0,
                                                            ),
                                                      ),
                                                ),
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return "please Enter Name";
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Align(
                                              alignment: Alignment.topLeft,
                                              child: HeadingTextW500(
                                                text: "Quantity",
                                                centerAlign: false,
                                                size: 15,
                                                color: MyColors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            SizedBox(
                                              height: 36,
                                              child: TextFormField(
                                                onChanged: (value) {
                                                  manageTotal();
                                                },
                                                controller: controller
                                                    .quantityFieldController(),
                                                readOnly: false,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                  color: Color(
                                                    MyColors.lightBlack,
                                                  ),
                                                ),
                                                cursorColor: const Color(
                                                  MyColors.grayUnFocus,
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                      ),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .never,
                                                  labelStyle: const TextStyle(
                                                    color: Color.fromARGB(
                                                      255,
                                                      202,
                                                      201,
                                                      201,
                                                    ),
                                                    fontSize: 14,
                                                  ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: Color(
                                                                MyColors
                                                                    .grayUnFocus,
                                                              ),
                                                              width: 1,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8.0,
                                                            ),
                                                      ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: Color(
                                                                MyColors
                                                                    .themeColor,
                                                              ),
                                                              width: 1,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8.0,
                                                            ),
                                                      ),
                                                ),
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return "please Enter Name";
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8.0),

                              // Admission Date + Admin
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Obx(() {
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Align(
                                                alignment: Alignment.topLeft,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 4.0,
                                                  ),
                                                  child: HeadingTextW500(
                                                    text: "Admission Date",
                                                    centerAlign: false,
                                                    size: 15,
                                                    color: MyColors.black,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              GestureDetector(
                                                onTap: () {
                                                  _pickDate();
                                                },
                                                child: SizedBox(
                                                  height: 45,
                                                  child: Card(
                                                    color: const Color(
                                                      MyColors.white,
                                                    ),
                                                    elevation: 0,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      side: const BorderSide(
                                                        width: 1,
                                                        color: Color(
                                                          MyColors.grayUnFocus,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                left: 10.0,
                                                              ),
                                                          child: HeadingTextW500(
                                                            text: controller
                                                                .dateFieldController
                                                                .value
                                                                .text,
                                                            centerAlign: false,
                                                            size: 14,
                                                            color:
                                                                MyColors.black,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                right: 12.0,
                                                              ),
                                                          child: SvgPicture.asset(
                                                            "lib/assets/icons/datepickerIcon.svg",
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Textformfield1(
                                          labelText: "Admin",
                                          readOnly: true,
                                          fieldController: controller
                                              .adminFieldController(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8.0),

                              // Total Bill row (centered)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  children: [
                                    const Spacer(),
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Textformfield1(
                                          labelText: "Total Bill",
                                          readOnly: true,
                                          fieldController: controller
                                              .totalBillFieldController(),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 32.0),

                              // Add Product Sale button
                              Padding(
                                padding: const EdgeInsets.only(bottom: 28.0),
                                child: SizedBox(
                                  width: 200.0,
                                  height: 40.0,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      try {
                                        if (controller
                                            .nameFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Name is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .purchaseAmountController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Purchase price is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .productSellingAmountFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Selling price is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .quantityFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Quantity is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .dateFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Date is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .adminFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Admin Name is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (controller
                                            .totalBillFieldController
                                            .value
                                            .text
                                            .isEmpty) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Total price is Required",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (!controller
                                            .productSellingAmountFieldController
                                            .value
                                            .text
                                            .isNumericOnly) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Selling price must be Number",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (!controller
                                            .quantityFieldController
                                            .value
                                            .text
                                            .isNumericOnly) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Quantity must be a Number",
                                            "Please fill all the data fields.",
                                          );
                                          return;
                                        }
                                        if (int.parse(
                                              controller
                                                  .productSellingAmountFieldController
                                                  .value
                                                  .text,
                                            ) <
                                            int.parse(
                                              controller
                                                  .purchaseAmountController
                                                  .value
                                                  .text,
                                            )) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Purchase price is high",
                                            "Purchase price must be lower than selling price",
                                          );
                                          return;
                                        }
                                        if (int.parse(
                                              controller
                                                  .quantityFieldController
                                                  .value
                                                  .text,
                                            ) >
                                            selectedInventoryQuantity) {
                                          Commons.showCommonDialog(
                                            context,
                                            "Maximum Stock is $selectedInventoryQuantity",
                                            "You cannot add sale record of items more than left stock.",
                                          );
                                          return;
                                        }
                                        Commons.showProgressDialog(context);

                                        String
                                        res = await controller.addProductSale(
                                          context,
                                          selectedInventoryId,
                                          controller
                                              .nameFieldController
                                              .value
                                              .text,
                                          controller
                                              .purchaseAmountController
                                              .value
                                              .text,
                                          controller
                                              .productSellingAmountFieldController
                                              .value
                                              .text,
                                          controller
                                              .totalBillFieldController
                                              .value
                                              .text,
                                          controller
                                              .quantityFieldController
                                              .value
                                              .text,
                                          controller
                                              .profitFieldController
                                              .value
                                              .text,
                                          monthDropdownvalue,
                                          yearDropDownvalue,
                                          controller
                                              .dateFieldController
                                              .value
                                              .text,
                                          controller
                                              .adminFieldController
                                              .value
                                              .text,
                                        );
                                        isLoading = true;
                                        setState(() {});
                                        getValues();
                                      } catch (e) {
                                        // handle/ log error
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(
                                        MyColors.themeColor,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      side: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 20,
                                      ),
                                    ),
                                    child: const Text(
                                      "Add Product Sale",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: 'Poppins',
                                        color: Color(MyColors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // SEARCH column (top center)
                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 45,
                              width: 440,
                              child: TextField(
                                controller: controller.searchController(),
                                cursorColor: const Color(MyColors.black),
                                style: const TextStyle(
                                  color: Color(MyColors.black),
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.never,
                                  filled: true,
                                  fillColor: const Color(MyColors.lightSilver),
                                  hoverColor: const Color(MyColors.lightSilver),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: SvgPicture.asset(
                                      "lib/assets/icons/searchIcongray.svg",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  labelText: "Search Item...",
                                  labelStyle: const TextStyle(
                                    color: Color(MyColors.midGrayColor),
                                    fontSize: 15.0,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Color(MyColors.grayUnFocus),
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Color(MyColors.grayUnFocus),
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                onChanged: (value) {
                                  filterInventory(
                                    controller.searchController.value.text,
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 6),
                            Obx(() {
                              return showSuggessions.value
                                  ? SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height /
                                          2,
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      child: buildPosts(filteredInventory),
                                    )
                                  : const SizedBox();
                            }),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // default today
      firstDate: DateTime(2000), // earliest allowed date
      lastDate: DateTime(2100), // latest allowed date
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue, // header & active date color
              onPrimary: Colors.white, // text color on header
              onSurface: Colors.black, // default text color
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      String date = "${picked.day}-${picked.month}-${picked.year}";
      date = Commons.convertDateFormat(date);
      controller.dateFieldController.value.text = date;
      DateTime dateTime = DateFormat("dd MMM, yyyy").parse(date);
      monthDropdownvalue = DateFormat('MMMM').format(dateTime);
      yearDropDownvalue = dateTime.year.toString();
    }
  }

  void manageTotal() {
    try {
      int sellingPrice =
          int.tryParse(
            controller.productSellingAmountFieldController.value.text,
          ) ??
          0;
      int purchasePrice =
          int.tryParse(controller.purchaseAmountController.value.text) ?? 0;
      int quatity =
          int.tryParse(controller.quantityFieldController.value.text) ?? 0;
      controller.totalBillFieldController.value.text = (sellingPrice * quatity)
          .toString();
      controller.profitFieldController.value.text =
          ((sellingPrice - purchasePrice) * quatity).toString();
    } catch (e) {}
  }

  Widget buildPosts(List<Inventory> inventoryList) {
    // ListView Builder to show data in a list
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(4),
      ),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: ListView.builder(
          itemCount: filteredInventory.length,
          key: ValueKey(filteredInventory.length),
          itemBuilder: (context, index) {
            final inventory = inventoryList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.0),
              child: Card(
                elevation: 0,
                color: const Color(MyColors.appbackgroundColor),
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 9,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        inventory.name!,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(MyColors.black),
                                          fontFamily: 'Poppins',
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        "Rs ${inventory.sellingPrice!}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontFamily: 'Poppins',
                                          color: Color(MyColors.grayColor2),
                                        ),
                                      ),
                                      Text(
                                        inventory.quantity == "0"
                                            ? "Out of stock"
                                            : "${inventory.quantity!} Left",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 13,
                                          color: Color(MyColors.grayColor2),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                onTap: () {
                                  if (mounted) {
                                    setState(() {
                                      controller.searchController.value.text =
                                          "";
                                      showSuggessions.value = false;
                                    });
                                  }
                                  selectedInventoryQuantity = int.parse(
                                    inventory.quantity!,
                                  );
                                  selectedInventoryId = inventory.id!;
                                  if (selectedInventoryQuantity == 0) {
                                    Commons.showCommonDialog(
                                      context,
                                      "No Item Left",
                                      "There is no ${inventory.name} left to sale",
                                    );
                                    return;
                                  }
                                  controller.nameFieldController.value.text =
                                      inventory.name!;
                                  controller
                                          .quantityFieldController
                                          .value
                                          .text =
                                      "1";
                                  controller
                                          .productSellingAmountFieldController
                                          .value
                                          .text =
                                      inventory.sellingPrice!;
                                  controller
                                          .totalBillFieldController
                                          .value
                                          .text =
                                      inventory.sellingPrice!;
                                  controller
                                          .purchaseAmountController
                                          .value
                                          .text =
                                      inventory.purchasePrice!;
                                  controller.profitFieldController.value.text =
                                      (int.parse(inventory.sellingPrice!) -
                                              int.parse(
                                                inventory.purchasePrice!,
                                              ))
                                          .toString();
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: const Color(MyColors.themeColor),
                                  ),
                                  padding: const EdgeInsets.only(
                                    left: 5,
                                    right: 5,
                                    bottom: 3,
                                    top: 3,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Add",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontFamily: 'Poppins',
                                        color: Color(MyColors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void getValues() async {
    inventoryList = await inventoryController.fetchInventoryRecords();
    controller.adminFieldController.value.text = Commons.admin.name!;
    controller.dateFieldController.value.text = Commons.getCurrentDate();
    DateTime now = DateTime.now();
    monthDropdownvalue = DateFormat('MMMM').format(now);
    yearDropDownvalue = DateFormat('yyyy').format(now);
    isLoading = false;
    setState(() {});
  }
}
