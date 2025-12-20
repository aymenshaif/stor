import 'package:flutter/material.dart';
import '../constanes/constans.dart';
import 'add_product_screen.dart';
import 'add_request_screen.dart';
import 'select_product_screen.dart';
import 'delete_product_screen.dart';
import 'add_ad_screen.dart';
import 'add_offer_screen.dart';
import 'add_discount_screen.dart';
import 'admin_categories_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لوحة تحكم المشرف', style: kAppBarTitle),
        backgroundColor: kPrimaryColor,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimaryColor.withOpacity(0.1), kBackgroundColor],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(kDefaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'مرحباً بك، مشرف',
                style: kHeadlineMedium,
              ),
              SizedBox(height: 8),
              Text(
                'إدارة المتجر والمنتجات من هنا',
                style: kBodyLarge.copyWith(color: kTextLightColor),
              ),
              SizedBox(height: 30),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _buildFeatureCard(
                      context,
                      icon: Icons.add_shopping_cart,
                      title: 'إضافة منتج',
                      color: kPrimaryColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddProductScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.edit,
                      title: 'تعديل منتج',
                      color: kBlueColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SelectProductScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.delete,
                      title: 'حذف منتج',
                      color: Colors.red,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DeleteProductScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.star,
                      title: 'عرض خاص',
                      color: kSecondaryColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddOfferScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.discount,
                      title: 'تخفيضات',
                      color: Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddDiscountScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.campaign,
                      title: 'إعلانات',
                      color: Colors.purple,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddAdScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.category,
                      title: 'إدارة الأقسام',
                      color: Colors.green,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AdminCategoriesScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.request_page,
                      title: 'إضافة طلب',
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddRequestScreen()),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.analytics,
                      title: 'الإحصائيات',
                      color: Colors.indigo,
                      onTap: () {
                        // TODO: Navigate to statistics screen
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('ميزة الإحصائيات قيد التطوير')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.8), color],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: Colors.white,
              ),
              SizedBox(height: 12),
              Text(
                title,
                style: kCardTitle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
