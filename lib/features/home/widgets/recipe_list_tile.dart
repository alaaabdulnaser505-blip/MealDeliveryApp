import "package:flutter/material.dart";
import "../../../core/theme/app_colors.dart";

import "../../../core/theme/app_text_styles.dart";

class RecipeListTile extends StatefulWidget {

  final String imagePath;
  final String dishName;
  final String dishDescription;
  final String time;
  final double price;
  final double rating;

  const RecipeListTile({
    super.key,
    required this.height,
    required this.width,
    required this.imagePath,
    required this.dishName,
    required this.dishDescription,
    required this.time,
    required this.price,
    required this.rating
  });

  final double height;
  final double width;

  @override
  State<RecipeListTile> createState() => _RecipeListTileState();
}

class _RecipeListTileState extends State<RecipeListTile> {
  bool isFav=false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin:EdgeInsets.symmetric(horizontal:widget.width*0.02,vertical:widget.height*0.015),
      padding:EdgeInsets.symmetric(horizontal:widget.width*0.02),
      height: widget.height*0.22,
      width:widget.width*0.5,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                spreadRadius: 1,
                offset: Offset(0, 3))]),
      child:Row(
        children:[
          Image.asset(widget.imagePath,
              fit:BoxFit.cover,width:widget.width*0.45,height:widget.height*0.18),
          Expanded(
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children:[
                SizedBox(height:widget.height*0.01),
                Text(widget.dishName,style:AppTextStyles.dishName.copyWith(fontSize:18)),
                SizedBox(height:widget.height*0.01),
                Text(widget.dishDescription, maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:AppTextStyles.dishDescription.copyWith(fontSize:16)),
                SizedBox(height:widget.height*0.01),
                Row(
                  children:[
                    Icon(Icons.timer,color:Color(0xff565656),size:18),
                    SizedBox(width:widget.width*0.01),
                    Text(widget.time,style:AppTextStyles.timeText),
                    SizedBox(width:widget.width*0.018),
                    Icon(Icons.circle,color:Color(0xff565656),size:6),
                    SizedBox(width:widget.width*0.013),
                    Icon(Icons.star,color:Color(0xff565656),size:20),
                    SizedBox(width:widget.width*0.007),
                    Text(widget.rating.toString(),style:AppTextStyles.timeText),
                  ]
                ),
                SizedBox(height:widget.height*0.001),
                Row(
                  children:[
                Text("₹${widget.price}",style:AppTextStyles.viewAllRed),
                    Positioned(
                      top:widget.height*0.05,
                      right:widget.width*0.03,
                      child:IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          setState(() {
                            isFav = !isFav;
                          });
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          size: 27,
                          color: AppColors.brightRed,
                        ),
                      ),
                    ),],)
              ]
            ),
          )
        ]
      )
    );
  }
}

