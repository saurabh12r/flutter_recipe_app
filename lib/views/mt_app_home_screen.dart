import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:recipe/Widget/banner.dart';
import 'package:recipe/Widget/food_items_display.dart';
import 'package:recipe/Widget/my_icon_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recipe/utils/const.dart';
import 'package:recipe/views/view_all_items.dart';

class MtAppHomeScreen extends StatefulWidget {
  const MtAppHomeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _MtAppHomeScreen();
}

class _MtAppHomeScreen extends State<MtAppHomeScreen> {
  final CollectionReference categoriesItems =
      FirebaseFirestore.instance.collection("app-Category");
  String category = "all";
  Query get filteredRecipes => FirebaseFirestore.instance
      .collection("recipe")
      .where("Category", isEqualTo: category);
  Query get allRecipes => FirebaseFirestore.instance.collection("recipe");
  Query get selectedRecipes => category == "all" ? allRecipes : filteredRecipes;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackgroundColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  headerPart(),
                  mySearchBar(),
                  BannerToExplore(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 20.h,
                    ),
                    child: Text(
                      "Categories",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // for category
                  selectedCategory(),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Quick & Easy",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 20.sp, fontWeight: FontWeight.bold),
                        ),
                      ),
                      TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ViewAllItems(),
                              ),
                            );
                          },
                          child: Text(
                            "View all ",
                            style: TextStyle(
                                color: kBannerColor,
                                fontWeight: FontWeight.w600),
                          ))
                    ],
                  ),
                ],
              ),
            ),
            StreamBuilder(
              stream: selectedRecipes.snapshots(),
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.hasData) {
                  final List<DocumentSnapshot> recipes =
                      snapshot.data?.docs ?? [];
                  return Padding(
                    padding: EdgeInsets.only(top: 5.h, left: 15.w),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: recipes
                            .map((e) => FoodItemsDisplay(
                                  documentSnapshot: e,
                                  width: 230.w,
                                ))
                            .toList(),
                      ),
                    ),
                  );
                }
                // it means if snapshot has date then show the date otherwise show the progress bar
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            )
          ],
        ),
      )),
    );
  }

  StreamBuilder<QuerySnapshot<Object?>> selectedCategory() {
    return StreamBuilder(
        stream: categoriesItems.snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
          if (streamSnapshot.hasData) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                    streamSnapshot.data!.docs.length,
                    (index) => GestureDetector(
                          onTap: () {
                            setState(() {
                              category =
                                  streamSnapshot.data!.docs[index]['Cname'];
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25.r),
                              color: category ==
                                      streamSnapshot.data!.docs[index]['Cname']
                                  ? kprimaryColor
                                  : Colors.white,
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            margin: EdgeInsets.only(right: 20.w),
                            child: Text(
                              streamSnapshot.data!.docs[index]['Cname'],
                              style: TextStyle(
                                color: category ==
                                        streamSnapshot.data!.docs[index]
                                            ['Cname']
                                    ? Colors.white
                                    : Colors.grey.shade600,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )),
              ),
            );
          }
          return Center(
            child: CircularProgressIndicator(),
          );
        });
  }

  Padding mySearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 22.h),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          prefixIcon: Icon(Iconsax.search_normal),
          fillColor: Colors.white,
          border: InputBorder.none,
          hintText: "Search any recipes",
          hintStyle: TextStyle(color: Colors.grey),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Row headerPart() {
    return Row(
      children: [
        Expanded(
          child: Text(
            'What are you\ncooking today?',
            style: TextStyle(
                fontSize: 32.sp, fontWeight: FontWeight.bold, height: 1),
          ),
        ),
        MyIconButton(icon: Iconsax.notification, pressed: () {})
      ],
    );
  }
}
