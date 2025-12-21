import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path/path.dart';
import '../constanes/constans.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../database/database_helper_merged.dart';
import '../controllers/home_controller.dart';
import 'detales_screen.dart';
import 'home_screen_store.dart'; // For navigation to products
import 'login_screen.dart';
import 'register_screen.dart';
import '../services/auth_service.dart';
import '../services/settings_service.dart';

// Converted to GetView for better dependency management
class HomeScreen extends GetView<HomeController> {
  HomeScreen({super.key});

  final carousel_slider.CarouselSliderController _carouselController = carousel_slider.CarouselSliderController();

  final List<Map<String, dynamic>> _banners = [
    {
      'image': 'assets/images/img_static/001-sale.png',
      'title': 'خصومات تصل إلى 50%',
      'subtitle': 'عروض محدودة الوقت',
      'action': 'تسوق الآن',
    },
    {
      'image': 'assets/images/img_static/002-delivery-truck.png',
      'title': 'توصيل مجاني',
      'subtitle': 'للطلبات فوق 200 ريال',
      'action': 'اطلب الآن',
    },
    {
      'image': 'assets/images/img_static/003-cash-on-delivery.png',
      'title': 'الدفع عند الاستلام',
      'subtitle': 'آمن ومريح',
      'action': 'تعرف أكثر',
    },
  ];

  final List<Map<String, dynamic>> _offers = [
    {
      'title': 'عرض خاص',
      'discount': '30%',
      'description': 'خصم على جميع المنتجات',
      'timeLeft': Duration(hours: 24),
      'image': 'assets/images/img_static/003-sale-1.png',
    },
    {
      'title': 'توصيل مجاني',
      'discount': '100%',
      'description': 'توصيل مجاني للطلبات الكبيرة',
      'timeLeft': Duration(hours: 12),
      'image': 'assets/images/img_static/002-delivery-truck.png',
    },
  ];

  // Data loading moved to HomeController

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        drawer: _buildModernDrawer(context),
        appBar: _buildAppBar(),
        body: SafeArea(
          child: CustomScrollView(
              slivers: [
                // Banner Slider
                SliverToBoxAdapter(
                  
                  child: _buildBannerSlider().animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),
                ),

                // Offers Section
                SliverToBoxAdapter(
                  child: _buildOffersSection(context).animate().fadeIn(duration: 1000.ms, delay: 200.ms).slideY(begin: 0.2, end: 0),
                ),

                // Categories Tabs
                SliverToBoxAdapter(
                  child: _buildCategoriesTabs().animate().fadeIn(duration: 1200.ms, delay: 400.ms).slideY(begin: 0.2, end: 0),
                ),

                // Featured Products
                SliverToBoxAdapter(
                  child: _buildFeaturedProducts(context).animate().fadeIn(duration: 1400.ms, delay: 600.ms).slideY(begin: 0.2, end: 0),
                ),

                // News & Promotions
                SliverToBoxAdapter(
                  child: _buildNewsSection(context).animate().fadeIn(duration: 1600.ms, delay: 800.ms).slideY(begin: 0.2, end: 0),
                ),

                // Footer
                SliverToBoxAdapter(
                  child: _buildFooter().animate().fadeIn(duration: 1800.ms, delay: 1000.ms).slideY(begin: 0.2, end: 0),
                ),
              ],
            ),
          ),
        ),
      );
   
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: kPrimaryColor,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: Row(
        children: [
          Image.asset(
            'assets/images/img_static/logo.png',
            height: 32,
            width: 32,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.store,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'متجر الامير',
            style: GoogleFonts.almarai(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
      actions: [
        // Search Bar
        // Container(
        //   margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        //   width: 200,
        //   height: 36,
        //   decoration: BoxDecoration(
        //     color: Colors.white.withOpacity(0.2),
        //     borderRadius: BorderRadius.circular(18),
        //   ),
        //   child: TextField(
        //     textDirection: TextDirection.rtl,
        //     style: const TextStyle(color: Colors.white, fontSize: 14),
        //     decoration: InputDecoration(
        //       hintText: 'البحث...',
        //       hintStyle: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
        //       prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.7), size: 20),
        //       border: InputBorder.none,
        //       contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        //     ),
        //   ),
        // ),
        // Cart Icon with Badge
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
              onPressed: () {
                // Navigate to cart
              },
            ),
            Positioned(
              right: 4,
              top: 4,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        // Profile Icon
       
      ],
    );
  }

  Widget _buildModernDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              kPrimaryColor,
              kPrimaryColor.withOpacity(0.9),
              kSecondaryColor.withOpacity(0.8),
            ],
          ),
        ),
        child: Column(
          children: [
            // Modern Drawer Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    kPrimaryColor,
                    kPrimaryColor.withOpacity(0.8),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: kPrimaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // User Avatar with modern styling
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.white, Colors.white.withOpacity(0.8)],
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: kPrimaryColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // User Info
                  Text(
                    AuthService.isLoggedIn ? AuthService.currentUser!.name : 'زائر',
                    style: GoogleFonts.almarai(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  if (AuthService.isLoggedIn) ...[
                    const SizedBox(height: 4),
                    Text(
                      AuthService.currentUser!.email,
                      style: GoogleFonts.almarai(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  // Status indicator
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      AuthService.isLoggedIn ? 'متصل' : 'زائر',
                      style: GoogleFonts.almarai(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Drawer Items
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // Main Navigation
                    _buildDrawerItem(
                      icon: Icons.home_rounded,
                      title: 'الصفحة الرئيسية',
                      onTap: () => Navigator.pop(context),
                      isSelected: true,
                    ),
                    _buildDrawerItem(
                      icon: Icons.store_rounded,
                      title: 'المتجر',
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreenStore()),
                        );
                      },
                    ),
                    _buildDrawerItem(
                      icon: Icons.category_rounded,
                      title: 'الأقسام',
                      onTap: () => Navigator.pop(context),
                    ),

                    // Divider with modern styling
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.3),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),

                    // Account Section
                    _buildDrawerItem(
                      icon: Icons.person_rounded,
                      title: 'الملف الشخصي',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.shopping_cart_rounded,
                      title: 'سلة التسوق',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.favorite_rounded,
                      title: 'المفضلة',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.history_rounded,
                      title: 'الطلبات السابقة',
                      onTap: () => Navigator.pop(context),
                    ),

                    // Divider
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.3),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),

                    // Settings & Support
                    _buildDrawerItem(
                      icon: Icons.settings_rounded,
                      title: 'الإعدادات',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.language_rounded,
                      title: 'language'.tr,
                      onTap: () {
                        Navigator.pop(context);
                        final newCode = SettingsService.to.localeCode.value == 'ar' ? 'en' : 'ar';
                        SettingsService.to.saveLocale(newCode);
                      },
                    ),
                    _buildDrawerItem(
                      icon: SettingsService.to.themeModeOption.value == ThemeModeOption.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      title: SettingsService.to.themeModeOption.value == ThemeModeOption.dark ? 'light_mode'.tr : 'dark_mode'.tr,
                      onTap: () {
                        Navigator.pop(context);
                        _showThemeSelectionDialog(context);
                      },
                    ),
                    _buildDrawerItem(
                      icon: Icons.notifications_rounded,
                      title: 'الإشعارات',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.help_rounded,
                      title: 'المساعدة والدعم',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDrawerItem(
                      icon: Icons.info_rounded,
                      title: 'عن التطبيق',
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Section with Auth Buttons
            Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  if (AuthService.isLoggedIn) ...[
                    // Logout Button
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.red, Colors.redAccent],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.logout_rounded, size: 20),
                        label: Text(
                          'تسجيل الخروج',
                          style: GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onPressed: () {
                          AuthService.logout();
                          Navigator.pop(context);
                          // Refresh the screen
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => HomeScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    // Login and Register Buttons
                    Container(
                      width: double.infinity,
                      height: 50,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.white, Colors.white.withOpacity(0.9)],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.login_rounded, size: 20, color: kPrimaryColor),
                        label: Text(
                          'تسجيل الدخول',
                          style: GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: kPrimaryColor,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => LoginScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                      ),
                    ),
                    // Register Button
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.5),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: OutlinedButton.icon(
                        icon: Icon(Icons.person_add_rounded, size: 20, color: Colors.white),
                        label: Text(
                          'إنشاء حساب',
                          style: GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => RegisterScreen()),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isSelected = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: isSelected ? Colors.white.withOpacity(0.15) : Colors.transparent,
        border: isSelected
            ? Border.all(color: Colors.white.withOpacity(0.3), width: 1)
            : null,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withOpacity(0.2)
                : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.almarai(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: Colors.white,
          ),
        ),
        trailing: isSelected
            ? Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white.withOpacity(0.7),
                size: 16,
              )
            : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      ),
    );
  }

  Widget _buildBannerSlider() {
    return Column(
      children: [
        carousel_slider.CarouselSlider(
          carouselController: _carouselController,
          options: carousel_slider.CarouselOptions(
            height: 200,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
                onPageChanged: (index, reason) {
              controller.setBannerIndex(index);
            },
          ),
          items: _banners.map((banner) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [kPrimaryColor, kSecondaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Background Pattern
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.1,
                          child: Image.asset(
                            banner['image'],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              banner['title'],
                              style: GoogleFonts.almarai(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              banner['subtitle'],
                              style: GoogleFonts.almarai(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                // Handle banner action
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: kPrimaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              child: Text(
                                banner['action'],
                                style: GoogleFonts.almarai(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        // Indicators
        Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _banners.asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => _carouselController.animateToPage(entry.key),
                  child: Container(
                    width: 12,
                    height: 12,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: controller.currentBannerIndex.value == entry.key
                          ? kPrimaryColor
                          : kPrimaryColor.withOpacity(0.3),
                    ),
                  ),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildOffersSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'العروض والتخفيضات',
              style: GoogleFonts.almarai(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.22, // Responsive height
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _offers.length,
              itemBuilder: (context, index) {
                final offer = _offers[index];
                return Container(
                  width: MediaQuery.of(context).size.width * 0.7, // Responsive width
                  margin: const EdgeInsets.only(left: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [kSecondaryColor, kPrimaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: kPrimaryColor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Background Image
                      Positioned(
                        right: 10,
                        top: 10,
                        bottom: 10,
                        child: Opacity(
                          opacity: 0.2,
                          child: Image.asset(
                            offer['image'],
                            width: MediaQuery.of(context).size.width * 0.25, // Responsive image width
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              offer['title'],
                              style: GoogleFonts.almarai(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Expanded(
                              child: Text(
                                offer['description'],
                                style: GoogleFonts.almarai(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'خصم ${offer['discount']}',
                                style: GoogleFonts.almarai(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Handle offer action
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: kPrimaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  minimumSize: const Size(0, 32),
                                ),
                                child: Text(
                                  'استفد الآن',
                                  style: GoogleFonts.almarai(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms, delay: (index * 200).ms).slideX(begin: 0.2, end: 0);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'الأقسام',
              style: GoogleFonts.almarai(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() => SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = controller.selectedCategoryIndex.value == index;
                    return GestureDetector(
                      onTap: () {
                        controller.setSelectedCategoryIndex(index);
                        Get.to(() => HomeScreenStore(categoryId: controller.categories[index].id, categoryName: controller.categories[index].name));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(left: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? kPrimaryColor : Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: isSelected ? kPrimaryColor : kTextLightColor.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          controller.categories[index].name,
                          style: GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected ? Colors.white : kTextColor,
                          ),
                        ),
                      ),
                    ).animate().fadeIn(duration: 500.ms, delay: (index * 100).ms).scale(begin: const Offset(0.8, 0.8));
                  },
                ),
              )),
        ],
      ),
    );
  }



 Widget _buildFeaturedProducts(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'المنتجات المميزة',
                  style: GoogleFonts.almarai(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    final idx = controller.selectedCategoryIndex.value;
                    if (controller.categories.isNotEmpty && idx >= 0 && idx < controller.categories.length) {
                      Get.to(() => HomeScreenStore(categoryId: controller.categories[idx].id, categoryName: controller.categories[idx].name));
                    }
                  },
                  child: Text(
                    'عرض الكل',
                    style: GoogleFonts.almarai(
                      color: kPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2, // Responsive columns
                childAspectRatio: MediaQuery.of(context).size.width > 600 ? 1.0 : 0.9, // Increased aspect ratio to prevent overflow
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: controller.featuredProducts.length,
              itemBuilder: (context, index) {
                final product = controller.featuredProducts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalesScreen(prodect: product),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Image
                            AspectRatio(
                              aspectRatio: 1.7,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15),
                                  ),
                                ),
child: Builder(
  builder: (context) {
    if (product.image.startsWith('assets/')) {
      return Image.asset(
        product.image,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print('Asset image load error: \$error');
          return Container(
            color: Colors.grey[300],
            child: Icon(
              Icons.image_not_supported,
              color: Colors.grey,
              size: 50,
            ),
          );
        },
      );
    } else {
      return Image.file(
        File(product.image),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print('File image load error: \$error');
          return Container(
            color: Colors.grey[300],
            child: Icon(
              Icons.image_not_supported,
              color: Colors.grey,
              size: 50,
            ),
          );
        },
      );
    }
  },
),
                              ),
                            ),
                            // Product Info
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title,
                                      style: GoogleFonts.almarai(
                                        fontSize: MediaQuery.of(context).size.width > 600 ? 16 : 14,
                                        fontWeight: FontWeight.w600,
                                        color: kTextColor,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${product.price} ريال',
                                      style: GoogleFonts.almarai(
                                        fontSize: MediaQuery.of(context).size.width > 600 ? 18 : 16,
                                        fontWeight: FontWeight.bold,
                                        color: kPrimaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 14,
                                        ),
                                        Text(
                                          '4.5',
                                          style: GoogleFonts.almarai(
                                            fontSize: 12,
                                            color: kTextLightColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(duration: 600.ms, delay: (index * 100).ms).slideY(begin: 0.2, end: 0);
                  },
                    );
                  }),
        ],
      ),
    );
  }



  Widget _buildNewsSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'الأخبار والعروض',
              style: GoogleFonts.almarai(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: kSecondaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.campaign,
                        color: kSecondaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'عرض خاص قادم!',
                            style: GoogleFonts.almarai(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: kTextColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'خصومات تصل إلى 70% على جميع المنتجات الإلكترونية',
                            style: GoogleFonts.almarai(
                              fontSize: 14,
                              color: kTextLightColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'يبدأ العرض في 15 ديسمبر',
                    style: GoogleFonts.almarai(
                      fontSize: 12,
                      color: kPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 40),
      padding: const EdgeInsets.all(20),
      color: kPrimaryColor,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildFooterItem(Icons.phone, 'اتصل بنا', '+967 716 031 727'),
              _buildFooterItem(Icons.email, 'البريد الإلكتروني', 'info@store.com'),
              _buildFooterItem(Icons.location_on, 'العنوان', 'الرياض، السعودية'),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white30),
          const SizedBox(height: 20),
          Text(
            'تابعنا على وسائل التواصل الاجتماعي',
            style: GoogleFonts.almarai(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.facebook),
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.camera_alt), // Instagram
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.chat), // WhatsApp
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.video_call), // YouTube
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '© 2024 متجري. جميع الحقوق محفوظة.',
            style: GoogleFonts.almarai(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterItem(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.almarai(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: GoogleFonts.almarai(
            fontSize: 12,
            color: Colors.white70,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 20,
      ),
    );
  }

  void _showThemeSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'اختيار المظهر',
            style: GoogleFonts.almarai(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.brightness_auto),
                title: Text(
                  'تلقائي',
                  style: GoogleFonts.almarai(),
                ),
                subtitle: Text(
                  'يتبع إعدادات النظام',
                  style: GoogleFonts.almarai(fontSize: 12),
                ),
                onTap: () {
                  SettingsService.to.saveThemeMode(ThemeModeOption.system);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.light_mode),
                title: Text(
                  'فاتح',
                  style: GoogleFonts.almarai(),
                ),
                subtitle: Text(
                  'المظهر الفاتح',
                  style: GoogleFonts.almarai(fontSize: 12),
                ),
                onTap: () {
                  SettingsService.to.saveThemeMode(ThemeModeOption.light);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.dark_mode),
                title: Text(
                  'داكن',
                  style: GoogleFonts.almarai(),
                ),
                subtitle: Text(
                  'المظهر الداكن',
                  style: GoogleFonts.almarai(fontSize: 12),
                ),
                onTap: () {
                  SettingsService.to.saveThemeMode(ThemeModeOption.dark);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'إلغاء',
                style: GoogleFonts.almarai(),
              ),
            ),
          ],
        );
      },
    );
  }
}
