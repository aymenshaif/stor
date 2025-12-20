import '../constanes/constans.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/home/home_body.dart';
import 'add_product_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import '../services/auth_service.dart';

class HomeScreenStore extends StatefulWidget {
  final int? categoryId;
  final String? categoryName;

  const HomeScreenStore({super.key, this.categoryId, this.categoryName});

  @override
  State<HomeScreenStore> createState() => _HomeScreenStoreState();
}

class _HomeScreenStoreState extends State<HomeScreenStore> {
  @override
  Widget build(BuildContext context) {
    int _selectedIndex = 0;
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.categoryName != null ? 'منتجات ${widget.categoryName}' : 'مرحبا بك في المتجر الالكتروني',
          style: GoogleFonts.almarai(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevation: 0,
      ),
      body: HomeBody(categoryId: widget.categoryId),
    );
  }
}

AppBar HomeAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: kPrimaryColor,
    title: Text(
      'مرحبا بك في المتجر الالكتروني',
      style: GoogleFonts.almarai(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    elevation: 0,
  );
}

Widget _buildDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        DrawerHeader(
          decoration: BoxDecoration(
            color: kPrimaryColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: kBlueColor,
                ),
              ),
              SizedBox(height: 10),
              Text(
                AuthService.isLoggedIn ? AuthService.currentUser!.name : 'زائر',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                AuthService.isLoggedIn ? AuthService.currentUser!.email : '',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
        ListTile(
          leading: Icon(Icons.home, color: kBlueColor),
          title: Text('الصفحة الرئيسية'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: Icon(Icons.settings, color: kBlueColor),
          title: Text('الإعدادات'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: Icon(Icons.notifications, color: kBlueColor),
          title: Text('الإشعارات'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.help, color: kBlueColor),
          title: Text('المساعدة'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: Icon(Icons.info, color: kBlueColor),
          title: Text('عن التطبيق'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Divider(),
        if (AuthService.isLoggedIn) ...[
          Padding(
            padding: EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.logout),
                label: Text('تسجيل الخروج'),
                onPressed: () {
                  AuthService.logout();
                  Navigator.pop(context);
                  // Refresh the screen to update drawer
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreenStore()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
        ] else ...[
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.login),
                    label: Text('تسجيل الدخول'),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.person_add),
                    label: Text('إنشاء حساب'),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: kPrimaryColor),
                      foregroundColor: kPrimaryColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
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
