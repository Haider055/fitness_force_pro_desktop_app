import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewProductController.dart';
import 'package:fitness_force_desktop_app/models/Product.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:get/get.dart';
import 'package:photo_viewer/photo_viewer.dart';

class MyProducts extends StatefulWidget {
  const MyProducts({super.key});

  @override
  State<MyProducts> createState() => _MyProductsState();
}

class _MyProductsState extends State<MyProducts> {
  AddNewProductController controller = Get.put(AddNewProductController());
  RxBool isLoading = true.obs;
  RxList<Product> items = <Product>[].obs;

  @override
  void initState() {
    super.initState();
    getProducts(1);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height / 7,
              color: const Color(MyColors.themeBlueColor),
              child: Row(
                children: <Widget>[
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(MyColors.white),
                    ),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                  const SizedBox(width: 18.0),
                  const Heading1(labelText: "Products"),
                ],
              ),
            ),
            Obx(() {
              return isLoading.value
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    )
                  : items.isNotEmpty
                  ? Expanded(
                      child: ListView.builder(
                        itemCount: items.length, // Number of items in the list
                        itemBuilder: (context, index) {
                          return _buildItem(items.elementAt(index));
                        },
                      ),
                    )
                  : const Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 32),
                        child: Headingdescription(
                          text: "No Records Found",
                          centerAlign: false,
                          size: 16,
                          color: MyColors.white,
                        ),
                      ),
                    );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(Product product) {
    return Padding(
      padding: const EdgeInsets.only(left: 17.0, right: 17.0, top: 5.0),
      child: Card(
        color: const Color(MyColors.appbackgroundColor),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: Color(MyColors.midGrayColor), width: 0.5),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  product.image != null
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 60,
                            width: 60,
                            child: ClipOval(
                              child: PhotoViewerImage(
                                fit: BoxFit.cover,
                                errorWidget: (p0, p1, p2) {
                                  return const CircleAvatar(
                                    radius: 16,
                                    backgroundImage: AssetImage(
                                      "lib/assets/images/noproductfoundimage.png",
                                    ),
                                  );
                                },
                                borderRadius: 16,
                                imageUrl:
                                    "${Commons.host}/Apis/${product.image!}",
                              ),
                            ),
                          ),
                        )
                      : const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundImage: AssetImage(
                              "lib/assets/images/noproductfoundimage.png",
                            ),
                          ),
                        ),
                  Expanded(
                    flex: 14,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name ?? "N/A",
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Color(MyColors.black),
                              fontWeight: FontWeight.w500,
                              fontSize: 18.0,
                            ),
                          ),
                          Text(
                            product.desc ?? "N/A",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 3,
                            softWrap: false,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Color(MyColors.black),
                              fontWeight: FontWeight.w400,
                              fontSize: 14.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        Text(
                          "Rs ${product.price ?? "N/A"}",
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                            fontSize: 22.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      try {
                        Get.defaultDialog(
                          backgroundColor: Colors.white,
                          titleStyle: const TextStyle(fontSize: 30.0),
                          title: product.name ?? "N/A",
                          content: Container(
                            child: const Text(
                              "Are you sure to delete this product?",
                            ),
                          ),
                          middleTextStyle: const TextStyle(
                            color: Colors.black87,
                          ),
                          textConfirm: "OK",
                          confirm: MyButton(
                            text: "OK",
                            textColor: MyColors.white,
                            color: MyColors.themeBlueColor,
                            onPressed: () async {
                              bool res = await controller.deleteProduct(
                                product.id!,
                              );
                              if (res) {
                                Get.back();
                                Get.snackbar(
                                  "Product Removed Successfully",
                                  colorText: Colors.white,
                                  "",
                                  backgroundColor: Colors.green,
                                );
                                items.remove(product);
                              } else {
                                Get.back();
                                Get.snackbar(
                                  "Product Failed to Removed",
                                  colorText: Colors.white,
                                  "",
                                  backgroundColor: Colors.red,
                                );
                              }
                            },
                          ),
                        );
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                    child: const Expanded(
                      flex: 1,
                      child: Icon(Icons.delete, color: Colors.red, size: 22),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void getProducts(int page) async {
    items = await controller.getProducts(page);
    isLoading.value = false;
  }
}
