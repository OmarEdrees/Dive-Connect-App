import 'package:dive_connect/core/components/custom_elevated_button.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/courses/models/course_model.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CourseDetailScreen extends StatefulWidget {
  final CourseModel course;
  // الألوان النهائية الفخمة والهادية
  static const Color bg = Color(0xff0788B8);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color accent = Color(0xff00E5FF);
  static const Color glassBg = Color(0x22000000); // شفاف أسود خفيف
  static const Color glassBorder = Color(0x44FFFFFF);

  const CourseDetailScreen({super.key, required this.course});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double sh = MediaQuery.of(context).size.height;
    final double sw = MediaQuery.of(context).size.width;
    return Scaffold(
      body: CustomBackground(
        child: SafeArea(
          child: DefaultTabController(
            length: 2,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  toolbarHeight: sh * 0.0875,
                  expandedHeight: sh * 0.44,
                  pinned: true,
                  backgroundColor: AppColors.thirdColor,
                  automaticallyImplyLeading: false,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: EdgeInsets.only(
                        left: sw * 0.05, right: sw * 0.05, bottom: sh * 0.0125),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: EdgeInsets.all(sw * 0.015),
                            decoration: BoxDecoration(
                              color: CourseDetailScreen.glassBg,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.arrow_back,
                                color: Colors.white, size: 24),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            widget.course.title,
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(width: 50), // Placeholder for balance
                      ],
                    ),
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        widget.course.imageUrl != null
                            ? ClipRRect(
                                clipBehavior: Clip.antiAlias,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(sw * 0.06),
                                  bottomRight: Radius.circular(sw * 0.06),
                                ),
                                child: Image.network(widget.course.imageUrl!,
                                    fit: BoxFit.cover))
                            : Container(color: const Color(0xff05607A)),
                        Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(sw * 0.06),
                              bottomRight: Radius.circular(sw * 0.06),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                CourseDetailScreen.bg.withOpacity(0.3),
                                CourseDetailScreen.bg.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                        sw * 0.055, sh * 0.0375, sw * 0.055, sh * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // السعر أنيق جدًا
                        _priceRow(sw, sh),

                        SizedBox(height: sh * 0.015),

                        // 3 كروت صغيرة ومرتبة
                        Row(
                          children: [
                            Expanded(
                                child: _miniInfo(
                                    Icons.play_circle_outlined,
                                    "${widget.course.lecturesCount} ${LocaleKeys.diver_Lectures.tr()}",
                                    sw,
                                    sh)),
                            SizedBox(width: sw * 0.035),
                            Expanded(
                                child: _miniInfo(Icons.access_time,
                                    widget.course.duration ?? "-", sw, sh)),
                            SizedBox(width: sw * 0.035),
                            Expanded(
                                child: _miniInfo(
                                    Icons.bar_chart,
                                    widget.course.level ??
                                        LocaleKeys.diver_AllLevels.tr(),
                                    sw,
                                    sh)),
                          ],
                        ),

                        SizedBox(height: sh * 0.02),

                        // وصف الكورس
                        _section(
                            sw,
                            sh,
                            LocaleKeys.diver_CourseDescription.tr(),
                            widget.course.description),

                        SizedBox(height: sh * 0.015),

                        // المتطلبات
                        if (widget.course.requirements.isNotEmpty)
                          _sectionWithList(
                              sw,
                              sh,
                              LocaleKeys.diver_Requirements.tr(),
                              widget.course.requirements,
                              Icons.check_circle,
                              Colors.greenAccent.shade400),

                        SizedBox(height: sh * 0.015),

                        // ما ستتعلمه
                        if (widget.course.outcomes.isNotEmpty)
                          _sectionWithList(
                              sw,
                              sh,
                              LocaleKeys.diver_What.tr(),
                              widget.course.outcomes,
                              Icons.lightbulb,
                              CourseDetailScreen.accent),

                        SizedBox(height: sh * 0.025),

                        // // Buttons Row
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: SizedBox(
                        //         height: sh * 0.08,
                        //         child: ElevatedButton.icon(
                        //           onPressed: () => _showAddMaterialBottomSheet(context),
                        //           icon: const Icon(Icons.description, size: 24, color: Colors.white),
                        //           label: const Text(
                        //             "Add Material",
                        //             style: TextStyle(
                        //                 fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                        //           ),
                        //           style: ElevatedButton.styleFrom(
                        //             backgroundColor: CourseDetailScreen.accent,
                        //             foregroundColor: Colors.white,
                        //             elevation: 12,
                        //             shape: RoundedRectangleBorder(
                        //                 borderRadius: BorderRadius.circular(sw * 0.04)),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     SizedBox(width: sw * 0.02),
                        //     Expanded(
                        //       child: SizedBox(
                        //         height: sh * 0.08,
                        //         child: ElevatedButton.icon(
                        //           onPressed: () => _showAddVideoBottomSheet(context),
                        //           icon: const Icon(Icons.video_library, size: 24, color: Colors.white),
                        //           label: const Text(
                        //             "Add Video",
                        //             style: TextStyle(
                        //                 fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                        //           ),
                        //           style: ElevatedButton.styleFrom(
                        //             backgroundColor: CourseDetailScreen.accent,
                        //             foregroundColor: Colors.white,
                        //             elevation: 12,
                        //             shape: RoundedRectangleBorder(
                        //                 borderRadius: BorderRadius.circular(sw * 0.04)),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        // TabBar for Materials and Videos
                        Container(
                          decoration: BoxDecoration(
                            color: CourseDetailScreen.glassBg,
                            borderRadius: BorderRadius.circular(sw * 0.045),
                            border: Border.all(
                                color: CourseDetailScreen.glassBorder,
                                width: 1.8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: CourseDetailScreen.glassBg
                                      .withOpacity(0.4),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(sw * 0.045),
                                    topRight: Radius.circular(sw * 0.045),
                                  ),
                                ),
                                child: TabBar(
                                  controller: _tabController,
                                  labelColor: CourseDetailScreen.textPrimary,
                                  unselectedLabelColor:
                                      CourseDetailScreen.textSecondary,
                                  indicatorColor: CourseDetailScreen.accent,
                                  indicatorWeight: 4,
                                  labelStyle: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                  ),
                                  dividerColor: Colors.transparent,
                                  tabs: [
                                    Tab(text: LocaleKeys.diver_Materials.tr()),
                                    Tab(text: LocaleKeys.diver_Videos.tr()),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height:
                                    sh * 0.3, // Adjustable height for content
                                child: TabBarView(
                                  controller: _tabController,
                                  children: [
                                    // Materials Tab
                                    _buildListView(
                                      sw,
                                      sh,
                                      LocaleKeys.diver_NoMaterials.tr(),
                                      Icons.description,
                                      CourseDetailScreen.accent,
                                    ),
                                    // Videos Tab
                                    _buildListView(
                                      sw,
                                      sh,
                                      LocaleKeys.diver_NoVideos.tr(),
                                      Icons.video_library,
                                      CourseDetailScreen.accent,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: sh * 0.02),
                        CustomElevatedButton(
                          name: LocaleKeys.diver_EnrollNow.tr(),
                          textStyle: AppTextStyles.title20WhiteW500,
                          onPressed: () {},
                          backgroundColor: AppColors.thirdColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddMaterialBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddMaterialBottomSheet(),
    );
  }

  void _showAddVideoBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddVideoBottomSheet(),
    );
  }

  Widget _buildListView(
      double sw, double sh, String emptyText, IconData icon, Color iconColor) {
    return ListView.builder(
      padding: EdgeInsets.all(sw * 0.02),
      itemCount: 1, // Placeholder for empty state
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: sh * 0.01),
          padding: EdgeInsets.all(sw * 0.03),
          decoration: BoxDecoration(
            color: CourseDetailScreen.glassBg.withOpacity(0.6),
            borderRadius: BorderRadius.circular(sw * 0.03),
            border: Border.all(
                color: CourseDetailScreen.glassBorder.withOpacity(0.6)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(sw * 0.015),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: sw * 0.055),
              ),
              SizedBox(width: sw * 0.03),
              Expanded(
                child: Text(
                  emptyText,
                  style: TextStyle(
                    color: CourseDetailScreen.textSecondary,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _priceRow(double sw, double sh) {
    if (widget.course.isFree) {
      return Center(
        child: Chip(
          backgroundColor: Colors.green,
          label: Text(" 100% ${LocaleKeys.diver_Free.tr()} ",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ),
      );
    }

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            widget.course.price!.toStringAsFixed(0),
            style: const TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w800,
                color: CourseDetailScreen.textPrimary),
          ),
          Text(" EGP",
              style: TextStyle(
                  fontSize: 22,
                  color: CourseDetailScreen.textPrimary,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _miniInfo(IconData icon, String text, double sw, double sh) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: sh * 0.015),
      decoration: BoxDecoration(
        color: CourseDetailScreen.glassBg,
        borderRadius: BorderRadius.circular(sw * 0.04),
        border: Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: CourseDetailScreen.accent, size: sw * 0.07),
          SizedBox(height: sh * 0.008),
          Text(text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: CourseDetailScreen.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _section(double sw, double sh, String title, String? content) {
    if (content == null || content.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: CourseDetailScreen.textPrimary)),
        SizedBox(height: sh * 0.0125),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(sw * 0.05),
          decoration: BoxDecoration(
            color: CourseDetailScreen.glassBg,
            borderRadius: BorderRadius.circular(sw * 0.045),
            border:
                Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(content,
              style: const TextStyle(
                  fontSize: 15.5,
                  height: 1.7,
                  color: CourseDetailScreen.textSecondary)),
        ),
      ],
    );
  }

  Widget _sectionWithList(double sw, double sh, String title,
      List<String> items, IconData icon, Color iconColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: CourseDetailScreen.textPrimary)),
        SizedBox(height: sh * 0.015),
        Container(
          padding: EdgeInsets.fromLTRB(
              sw * 0.05, sh * 0.025, sw * 0.05, sh * 0.0125),
          decoration: BoxDecoration(
            color: CourseDetailScreen.glassBg,
            borderRadius: BorderRadius.circular(sw * 0.045),
            border:
                Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: items
                .map((item) => Padding(
                      padding: EdgeInsets.symmetric(vertical: sh * 0.01),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: iconColor.withOpacity(0.25),
                              shape: BoxShape.circle,
                            ),
                            child:
                                Icon(icon, color: iconColor, size: sw * 0.065),
                          ),
                          SizedBox(width: sw * 0.035),
                          Expanded(
                              child: Text(item,
                                  style: const TextStyle(
                                      fontSize: 15.5,
                                      color: CourseDetailScreen.textSecondary,
                                      height: 1.6))),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class AddMaterialBottomSheet extends StatefulWidget {
  const AddMaterialBottomSheet({super.key});

  @override
  State<AddMaterialBottomSheet> createState() => _AddMaterialBottomSheetState();
}

class _AddMaterialBottomSheetState extends State<AddMaterialBottomSheet> {
  String selectedOption = 'link';
  final TextEditingController urlController = TextEditingController();
  String? selectedFileName;

  @override
  Widget build(BuildContext context) {
    final double sh = MediaQuery.of(context).size.height;
    final double sw = MediaQuery.of(context).size.width;
    return Container(
      height: sh * 0.65,
      decoration: BoxDecoration(
        color: CourseDetailScreen.bg,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(sw * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: CourseDetailScreen.glassBorder.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            SizedBox(height: sh * 0.03),
            Center(
              child: Text(
                LocaleKeys.diver_AddNewMaterial.tr(),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: CourseDetailScreen.textPrimary,
                ),
              ),
            ),
            SizedBox(height: sh * 0.04),
            _buildOptionTile(
              icon: Icons.link,
              title: LocaleKeys.diver_AddLink.tr(),
              subtitle: LocaleKeys.diver_PasteURL.tr(),
              isSelected: selectedOption == 'link',
              onTap: () => setState(() => selectedOption = 'link'),
            ),
            const Spacer(),
            _buildOptionTile(
              icon: Icons.picture_as_pdf,
              title: LocaleKeys.diver_UploadPDF.tr(),
              subtitle: LocaleKeys.diver_SelectPDF.tr(),
              isSelected: selectedOption == 'pdf',
              onTap: () => setState(() => selectedOption = 'pdf'),
            ),
            SizedBox(height: sh * 0.04),
            if (selectedOption == 'link') _buildUrlInput(sw, sh),
            if (selectedOption == 'pdf')
              _buildFileUpload(
                  sw, sh, Icons.picture_as_pdf, LocaleKeys.diver_ChoosePDF.tr(),
                  () {
                setState(() {
                  selectedFileName = "sample_document.pdf";
                });
              }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: sh * 0.08,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(LocaleKeys.diver_MaterialAdded.tr()),
                      backgroundColor: CourseDetailScreen.accent,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: CourseDetailScreen.accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 10,
                ),
                child: Text(
                  LocaleKeys.diver_SaveMaterial.tr(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: sh * 0.015),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CourseDetailScreen.glassBg.withOpacity(isSelected ? 0.4 : 0.2),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected
                ? CourseDetailScreen.accent
                : CourseDetailScreen.glassBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: CourseDetailScreen.accent, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: CourseDetailScreen.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: CourseDetailScreen.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: CourseDetailScreen.accent,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUrlInput(double sw, double sh) {
    return Container(
      decoration: BoxDecoration(
        color: CourseDetailScreen.glassBg.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
      ),
      child: TextField(
        controller: urlController,
        style: const TextStyle(
          color: CourseDetailScreen.textPrimary,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: LocaleKeys.diver_EnterMaterialURL.tr(),
          labelStyle: TextStyle(
            color: CourseDetailScreen.textSecondary,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.link,
            color: CourseDetailScreen.accent,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: sw * 0.04,
            vertical: sh * 0.02,
          ),
          hintText: "https://example.com/material.pdf",
          hintStyle: TextStyle(
            color: CourseDetailScreen.textSecondary.withOpacity(0.7),
          ),
        ),
      ),
    );
  }

  Widget _buildFileUpload(
      double sw, double sh, IconData icon, String label, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: CourseDetailScreen.glassBg.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  vertical: sh * 0.025, horizontal: sw * 0.05),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: CourseDetailScreen.accent.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: CourseDetailScreen.accent, size: 28),
                      SizedBox(width: 12),
                      Text(
                        label,
                        style: TextStyle(
                          color: CourseDetailScreen.accent,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: CourseDetailScreen.accent,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (selectedFileName != null) ...[
            SizedBox(height: sh * 0.02),
            Container(
              padding: EdgeInsets.all(sw * 0.03),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "${LocaleKeys.diver_Selected.tr()}: $selectedFileName",
                      style: TextStyle(
                        color: CourseDetailScreen.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class AddVideoBottomSheet extends StatefulWidget {
  const AddVideoBottomSheet({super.key});

  @override
  State<AddVideoBottomSheet> createState() => _AddVideoBottomSheetState();
}

class _AddVideoBottomSheetState extends State<AddVideoBottomSheet> {
  String selectedOption = 'link';
  final TextEditingController urlController = TextEditingController();
  String? selectedFileName;

  @override
  Widget build(BuildContext context) {
    final double sh = MediaQuery.of(context).size.height;
    final double sw = MediaQuery.of(context).size.width;
    return Container(
      height: sh * 0.65,
      decoration: BoxDecoration(
        color: CourseDetailScreen.bg,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(sw * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: CourseDetailScreen.glassBorder.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            SizedBox(height: sh * 0.03),
            Center(
              child: Text(
                LocaleKeys.diver_AddNewVideo.tr(),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: CourseDetailScreen.textPrimary,
                ),
              ),
            ),
            SizedBox(height: sh * 0.04),
            _buildOptionTile(
              icon: Icons.link,
              title: LocaleKeys.diver_AddLink.tr(),
              subtitle: LocaleKeys.diver_PasteVideo.tr(),
              isSelected: selectedOption == 'link',
              onTap: () => setState(() => selectedOption = 'link'),
            ),
            SizedBox(height: sh * 0.02),
            _buildOptionTile(
              icon: Icons.video_file,
              title: LocaleKeys.diver_UploadVideo.tr(),
              subtitle: LocaleKeys.diver_SelectVideo.tr(),
              isSelected: selectedOption == 'upload',
              onTap: () => setState(() => selectedOption = 'upload'),
            ),
            const Spacer(),
            if (selectedOption == 'link') _buildUrlInput(sw, sh),
            if (selectedOption == 'upload')
              _buildFileUpload(
                  sw, sh, Icons.video_file, LocaleKeys.diver_ChooseVideo.tr(),
                  () {
                setState(() {
                  selectedFileName = "sample_video.mp4";
                });
              }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: sh * 0.08,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(LocaleKeys.diver_VideoAdded.tr()),
                      backgroundColor: CourseDetailScreen.accent,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: CourseDetailScreen.accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 10,
                ),
                child: Text(
                  LocaleKeys.diver_SaveVideo.tr(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: sh * 0.025),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CourseDetailScreen.glassBg.withOpacity(isSelected ? 0.4 : 0.2),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected
                ? CourseDetailScreen.accent
                : CourseDetailScreen.glassBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: CourseDetailScreen.accent, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: CourseDetailScreen.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: CourseDetailScreen.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: CourseDetailScreen.accent,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUrlInput(double sw, double sh) {
    return Container(
      decoration: BoxDecoration(
        color: CourseDetailScreen.glassBg.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
      ),
      child: TextField(
        controller: urlController,
        style: const TextStyle(
          color: CourseDetailScreen.textPrimary,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: LocaleKeys.diver_EnterVideoURL.tr(),
          labelStyle: TextStyle(
            color: CourseDetailScreen.textSecondary,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.link,
            color: CourseDetailScreen.accent,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: sw * 0.04,
            vertical: sh * 0.02,
          ),
          hintText: "https://example.com/video.mp4",
          hintStyle: TextStyle(
            color: CourseDetailScreen.textSecondary.withOpacity(0.7),
          ),
        ),
      ),
    );
  }

  Widget _buildFileUpload(
      double sw, double sh, IconData icon, String label, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: CourseDetailScreen.glassBg.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CourseDetailScreen.glassBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  vertical: sh * 0.025, horizontal: sw * 0.05),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: CourseDetailScreen.accent.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: CourseDetailScreen.accent, size: 28),
                      SizedBox(width: 12),
                      Text(
                        label,
                        style: TextStyle(
                          color: CourseDetailScreen.accent,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: CourseDetailScreen.accent,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (selectedFileName != null) ...[
            SizedBox(height: sh * 0.02),
            Container(
              padding: EdgeInsets.all(sw * 0.03),
              decoration: BoxDecoration(
                color: CourseDetailScreen.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "${LocaleKeys.diver_Selected.tr()}: $selectedFileName",
                      style: TextStyle(
                        color: CourseDetailScreen.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
