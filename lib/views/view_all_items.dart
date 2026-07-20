import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:recipe/Widget/food_items_display.dart';
import 'package:recipe/Widget/my_icon_button.dart';
import 'package:recipe/utils/const.dart';

class ViewAllItems extends StatefulWidget {
  const ViewAllItems({super.key});

  @override
  State<ViewAllItems> createState() => _ViewAllItemsState();
}

class _ViewAllItemsState extends State<ViewAllItems> {
  final CollectionReference CompleteApp =
      FirebaseFirestore.instance.collection("recipe");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackgroundColor,
      appBar: AppBar(
        backgroundColor: kbackgroundColor,
        automaticallyImplyLeading: false,
        actions: [
          SizedBox(
            width: 15.w,
          ),
          MyIconButton(
            icon: Icons.arrow_back,
            pressed: () {
              Navigator.pop(context);
            },
          ),
          Spacer(),
          Text(
            'Quick & Easy ',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          Spacer(),
          MyIconButton(icon: Iconsax.notification, pressed: () {}),
          SizedBox(
            width: 15.w,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 15.h),
        child: Column(
          children: [
            StreamBuilder(
              stream: CompleteApp.snapshots(),
              builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
                if (streamSnapshot.hasData) {
                  return GridView.builder(
                      itemCount: streamSnapshot.data!.docs.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          // A fixed extent keeps the tile taller than the card
                          // plus its rating row; a ratio drifts with width and
                          // clips the bottom on narrow screens.
                          mainAxisExtent: 265.h,
                          mainAxisSpacing: 10.h),
                      itemBuilder: (context, index) {
                        final DocumentSnapshot documentSnapshot =
                            streamSnapshot.data!.docs[index];
                        return Column(
                          children: [
                            // Expanded so the card absorbs the slack in the
                            // tile; the rating row below keeps its own height.
                            Expanded(
                              child: FoodItemsDisplay(
                                documentSnapshot: documentSnapshot,
                                flexibleImage: true,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Row(children: [
                                Icon(Iconsax.star1,
                                    size: 18.sp, color: Colors.amberAccent),
                                SizedBox(width: 5.w),
                                Text(
                                  documentSnapshot['rating'],
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text("/5", style: TextStyle(fontSize: 13.sp)),
                                SizedBox(width: 5.w),
                                Text(
                                  "${documentSnapshot['reviews']} Reviews",
                                  style: TextStyle(
                                      fontSize: 13.sp, color: Colors.grey),
                                )
                              ]),
                            )
                          ],
                        );
                      });
                }
                // it means if snapshot has date then show the date otherwise show the progress bar
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
