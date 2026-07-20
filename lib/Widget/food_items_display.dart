import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:recipe/provider/fav_provider.dart';
import 'package:recipe/views/recipe_details.dart';

class FoodItemsDisplay extends StatelessWidget {
  final DocumentSnapshot<Object?> documentSnapshot;

  /// Fixed width for the horizontal list on the home screen. Left null inside
  /// a grid so the card takes the width of its tile instead of overflowing it.
  final double? width;

  /// In a grid the tile height is fixed, so the image takes whatever space the
  /// text leaves rather than a fixed height that can overflow. Requires a
  /// bounded height, so it stays off in the unbounded horizontal list.
  final bool flexibleImage;

  const FoodItemsDisplay({
    super.key,
    required this.documentSnapshot,
    this.width,
    this.flexibleImage = false,
  });

  @override
  Widget build(BuildContext context) {
    final provider = FavoriteProvider.of(context);
    final image = Container(
      width: double.infinity,
      height: flexibleImage ? null : 160.h,
      decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(15.r),
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(
              documentSnapshot['image'], // image from firestore
            ),
          )),
    );
    return GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      RecipeDetailScreen(documentSnapshot: documentSnapshot)));
        },
        child: Container(
          margin: EdgeInsets.only(right: 10.w),
          width: width,
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize:
                    flexibleImage ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  flexibleImage ? Expanded(child: image) : image,
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    documentSnapshot['name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  // Scaled down rather than wrapped so the meta line always
                  // fits, however narrow the tile gets.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        Icon(
                          Iconsax.flash_1,
                          size: 16.sp,
                          color: Colors.grey,
                        ),
                        Text(
                          "${documentSnapshot['cal']} cal",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey),
                        ),
                        Text(
                          " . ",
                          style: TextStyle(
                              fontWeight: FontWeight.w900, color: Colors.grey),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Icon(
                          Iconsax.clock,
                          size: 16.sp,
                          color: Colors.grey,
                        ),
                        Text(
                          "${documentSnapshot['time']} Time",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                  top: 5.h,
                  right: 5.w,
                  child: CircleAvatar(
                    radius: 18.r,
                    backgroundColor: Colors.white,
                    child: InkWell(
                      onTap: () {
                        provider.toggleFavorite(documentSnapshot);
                      },
                      child: Icon(
                          provider.isExist(documentSnapshot)
                              ? Iconsax.heart5
                              : Iconsax.heart,
                          color: provider.isExist(documentSnapshot)
                              ? Colors.red
                              : Colors.black,
                          size: 20.sp),
                    ),
                  ))
            ],
          ),
        ));
  }
}
