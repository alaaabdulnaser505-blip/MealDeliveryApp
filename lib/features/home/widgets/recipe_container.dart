import "package:flutter/material.dart";
import "../../../core/theme/app_colors.dart";
import "../../../core/theme/app_text_styles.dart";

class RecipeContainer extends StatefulWidget {
  const RecipeContainer({
    super.key,
    required this.height,
    required this.width,
    required this.dishName,
    required this.dishDescription,
    required this.time,
    required this.price,
    required this.imagePath,
    required this.rating,
    required this.ontap,
  });

  final String dishName;
  final double height;
  final double width;
  final String dishDescription;
  final String time;
  final double price;
  final String imagePath;
  final double rating;
  final Function() ontap;

  @override
  State<RecipeContainer> createState() => _RecipeContainerState();
}

class _RecipeContainerState extends State<RecipeContainer> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.ontap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: widget.width * 0.02),
        height: widget.height * 0.36,
        width: widget.width * 0.6,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: widget.width * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  height: 40,
                  child: IconButton(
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
                ),
              ),
              Image.asset(
                widget.imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: widget.height * 0.13,
              ),
              SizedBox(height: 4),
              Text(
                widget.dishName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.dishName,
              ),

              const SizedBox(height: 2),

              Text(
                widget.dishDescription,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.dishDescription,
              ),

              const Spacer(),

              Row(
                children: [
                  const Icon(
                    Icons.timer,
                    color: Color(0xff565656),
                    size: 18,
                  ),
                  const SizedBox(width: 4),

                  Flexible(
                    child: Text(
                      widget.time,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.timeText,
                    ),
                  ),

                  const SizedBox(width: 6),

                  const Icon(
                    Icons.circle,
                    color: Color(0xff565656),
                    size: 6,
                  ),

                  const SizedBox(width: 5),

                  const Icon(
                    Icons.star,
                    color: Color(0xff565656),
                    size: 20,
                  ),

                  const SizedBox(width: 3),

                  Text(
                    widget.rating.toString(),
                    style: AppTextStyles.timeText,
                  ),
                ],
              ),

              const SizedBox(height: 5),

              Text(
                "₹${widget.price}",
                style: AppTextStyles.viewAllRed,
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
