import 'package:flutter/material.dart';
import 'package:recipee_app/presentation/widgets/review_stars.dart';


class Review extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String reviewerIcon;
  final String reviewerName;
  final String time;
  final VoidCallback? onTap;

  const Review({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.reviewerIcon,
    required this.reviewerName,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Add margin to create space for the overflow
      margin: const EdgeInsets.only(top: 35, right: 10),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 280,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: onTap,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C2C2C),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    // Star Rating
                    ReviewStars(),
                    const SizedBox(height: 10),

                    // Bottom Row: Reviewer Info and Time
                    Row(
                      children: [
                        // Reviewer Avatar
                        ClipOval(
                          child: Image.network(
                            reviewerIcon,
                            width: 28,
                            height: 28,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                width: 28,
                                height: 28,
                                color: Colors.grey[300],
                                child: const Center(
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 28,
                                height: 28,
                                color: Colors.grey[300],
                                child: const Icon(Icons.person, size: 16),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 6),

                        // Reviewer Name
                        Expanded(
                          child: Text(
                            'By $reviewerName',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF9E9E9E),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        // Time Icon and Text
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Circular Food Image (overflow outside the card)
          Positioned(
            top: -35, // Increased to make it overflow more
            right: -15, // Increased to make it overflow more on the right
            child: Container(
              width: 80, // Made slightly bigger
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child:ClipOval(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.restaurant, size: 40),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
