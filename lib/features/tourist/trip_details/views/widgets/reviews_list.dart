import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/tourist/trip_details/veiw_models/cubit/book_trip_cubit.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:timeago/timeago.dart' as timeago;

class ReviewsList extends StatelessWidget {
  const ReviewsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookTripCubit, BookTripState>(
      builder: (context, state) {
        // حالة التحميل
        if (state is GetReviewsLoading) {
          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Skeletonizer(
                enabled: true,
                child: ListTile(
                  leading: const CircleAvatar(),
                  title: Text(LocaleKeys.tourist_ReviewPlaceholder.tr()),
                  subtitle: Text(LocaleKeys.tourist_Loading.tr()),
                  trailing: Text(LocaleKeys.underwater_journey.tr()),
                ),
              ),
              childCount: 6,
            ),
          );
        }

        // حالة فشل جلب التقييمات
        if (state is GetReviewsFailure) {
          return SliverToBoxAdapter(
            child: CustomFailureMesage(errorMessage: state.message),
          );
        }

        // حالة فشل إضافة تقييم (اختياري: إظهار الرسالة فقط)
        if (state is AddReviewFailure) {
          return SliverToBoxAdapter(
            child: CustomFailureMesage(errorMessage: state.message),
          );
        }

        final cubit = context.read<BookTripCubit>();

        // إذا ما في تقييمات
        if (cubit.reviews.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Center(
                child: Text(
                  LocaleKeys.no_reviews_yet.tr(),
                  style: AppTextStyles.title16White,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.only(top: SizeConfig.height * 0.01),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final review = cubit.reviews[index];

                // استخراج اسم أول حرف إذا كان موجودًا
                final String userInitial = review.user?.name.isNotEmpty == true
                    ? review.user!.name[0].toUpperCase()
                    : '?';

                // صورة المستخدم أو fallback
                final bool hasImage = review.user?.image.isNotEmpty == true;

                return ListTile(
                  shape: RoundedRectangleBorder(),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey.shade800,
                    backgroundImage:
                        hasImage ? NetworkImage(review.user!.image) : null,
                    child: hasImage
                        ? null
                        : Text(
                            userInitial,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                  ),
                  title: Text(
                    "${LocaleKeys.rating.tr()}: ${review.rating} ⭐",
                    style: AppTextStyles.title18WhiteBold,
                  ),
                  subtitle: TranslateTextWidget(
                    text: review.comment?.trim().isNotEmpty == true
                        ? review.comment!
                        : LocaleKeys.no_comment.tr(),
                    style: AppTextStyles.title16White,
                  ),
                  trailing: TranslateTextWidget(
                    text: review.createdAt != null
                        ? timeago.format(review.createdAt,
                            locale: context.locale.languageCode)
                        : LocaleKeys.underwater_journey.tr(),
                    style: AppTextStyles.title12White300,
                  ),
                );
              },
              childCount: cubit.reviews.length,
            ),
          ),
        );
      },
    );
  }
}
