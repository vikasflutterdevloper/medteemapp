import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_style.dart';
import '../../core/assets/assets_images.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  String selectedCategory = "All";
  final List<String> categories = [
    "All",
    "Cardiology",
    "Dermatology",
    "Neurology",
    "Pediatrics",
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.appColor,
              onPrimary: Colors.white,
              onSurface: AppColors.appBlack,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      Get.snackbar(
        "Success",
        "Appointment re-scheduled to ${picked.day}/${picked.month}/${picked.year}",
        backgroundColor: Colors.green.withOpacity(0.1),
        colorText: Colors.green,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark
        ? AppColors.appNavi
        : AppColors.appWhite;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: appTheme.background,
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Get.snackbar("Profile", "Profile clicked"),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage(AssetsImages.appLogo2),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(
                    color: AppColors.appColor.withOpacity(0.2),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Good morning!",
                  style: mTextStyle12(
                    textColor: AppColors.appLightGray,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "Sajibur Rahman",
                  style: mTextStyle16(
                    fontWeight: FontWeight.bold,
                    textColor: AppColors.appBlack,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: InkWell(
              onTap: () =>
                  Get.snackbar("Notifications", "You have 3 new notifications"),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Badge(
                  backgroundColor: Colors.green,
                  child: Icon(
                    Icons.notifications_active_outlined,
                    color: AppColors.appBlack,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // 2. Search Bar
            _buildSearchBar(isDark),

            const SizedBox(height: 25),
            // 3. Main Headline
            Text(
              "How are your feeling\ntoday?",
              style: mTextStyle28(
                fontWeight: FontWeight.bold,
                textColor: isDark ? Colors.white : AppColors.appBlack,
              ),
            ),

            const SizedBox(height: 30),
            // 4. Upcoming Appointments Section
            _buildSectionHeader("Upcoming Appointments", isDark, () {
              Get.snackbar("Notice", "View All Appointments clicked");
            }),
            const SizedBox(height: 15),
            _buildUpcomingCard(isDark, context),

            const SizedBox(height: 30),
            // 5. Popular Doctors Section
            _buildSectionHeader("Popular Doctors", isDark, () {
              Get.snackbar("Notice", "View All Doctors clicked");
            }),
            const SizedBox(height: 15),
            _buildFilterChips(isDark),
            const SizedBox(height: 20),
            _buildDoctorListItem(isDark),

            const SizedBox(height: 120), // Space for bottom bar
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Search a doctor, medicine, etc...",
                hintStyle: mTextStyle14(textColor: AppColors.appLightGray),
                icon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.appLightGray,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        GestureDetector(
          onTap: () => Get.snackbar("Voice Search", "Listening..."),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 15,

                ),
              ],
            ),
            child: const Icon(
              Icons.mic_none_rounded,
              color: AppColors.appBlack,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(
    String title,
    bool isDark,
    VoidCallback onViewAll,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: mTextStyle18(
            fontWeight: FontWeight.bold,
            textColor: isDark ? Colors.white : AppColors.appBlack,
          ),
        ),
        TextButton(
          onPressed: onViewAll,
          child: Text(
            "View All",
            style: mTextStyle12(
              textColor: AppColors.appLightGray,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingCard(bool isDark, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.appColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.appColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage(AssetsImages.appLogo2),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dr. Ali Khan",
                      style: mTextStyle18(
                        fontWeight: FontWeight.bold,
                        textColor: Colors.white,
                      ),
                    ),
                    Text(
                      "Cardiology",
                      style: mTextStyle14(
                        textColor: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Get.snackbar(
                  "Video Call",
                  "Stating video call with Dr. Ali...",
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.videocam_rounded,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  "18 Nov, Monday",
                  style: mTextStyle12(textColor: Colors.white),
                ),
                const Spacer(),
                const Icon(
                  Icons.access_time_filled_rounded,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  "8pm - 8:30 pm",
                  style: mTextStyle12(textColor: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => _selectDate(context),
                  child: _buildCardButton(
                    "Re-Schedule",
                    Colors.white,
                    AppColors.appColor,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () =>
                      Get.snackbar("Profile", "Opening Dr. Ali's Profile..."),
                  child: _buildCardButton(
                    "View Profile",
                    Colors.white.withOpacity(0.2),
                    Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardButton(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(
          text,
          style: mTextStyle14(
            textColor: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.map((category) {
          bool isSelected = selectedCategory == category;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.appColor : Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.appColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 10,
                        ),
                      ],
              ),
              child: Text(
                category,
                style: mTextStyle14(
                  textColor: isSelected ? Colors.white : AppColors.appLightGray,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDoctorListItem(bool isDark) {
    return InkWell(
      onTap: () =>
          Get.snackbar("Doctor Details", "Opening Dr. Ali's details..."),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage(AssetsImages.appLogo2),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Dr. Ali Khan",
                        style: mTextStyle16(
                          fontWeight: FontWeight.bold,
                          textColor: AppColors.appBlack,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Get.snackbar("Bookmarked", "Added to favorites"),
                        child: Icon(
                          Icons.bookmark_outline_rounded,
                          color: AppColors.appColor,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Cardiology",
                    style: mTextStyle12(textColor: AppColors.appLightGray),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.orange,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "4.9",
                        style: mTextStyle12(
                          fontWeight: FontWeight.bold,
                          textColor: AppColors.appBlack,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "|  190 Reviews",
                        style: mTextStyle12(textColor: AppColors.appLightGray),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle mTextStyle28({
    Color textColor = AppColors.appBlack,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return TextStyle(fontSize: 28, fontWeight: fontWeight, color: textColor);
  }
}
