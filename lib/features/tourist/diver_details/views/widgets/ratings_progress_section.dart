import 'package:dive_connect/features/tourist/diver_details/views/widgets/rating_progress_row.dart';
import 'package:flutter/material.dart';

class RatingsProgressSection extends StatelessWidget {

  const RatingsProgressSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RatingProgressRow(
          stars: 5,
          context: context,
        ),
        RatingProgressRow(
          stars: 4,
          context: context,
        ),
        RatingProgressRow(
          stars: 3,
          context: context,
        ),
        RatingProgressRow(
          stars: 2,
          context: context,
        ),
        RatingProgressRow(
          stars: 1,
          context: context,
        ),
      ],
    );
  }
}

