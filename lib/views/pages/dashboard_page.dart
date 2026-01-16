import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:learner/models/user.dart';
import 'package:learner/services/user_service.dart';
import 'package:learner/views/pages/dashboard_home_page.dart';
import 'package:learner/widgets/dashboard_info_widget.dart';
import 'package:learner/widgets/placeholder_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentIndex = 0;
  String username = '';
  String photo = '';
  final UserService _userService = UserService();

  @override
  void initState() {
    super.initState();
    fetchUser();
    //getUserPhotos();
  }

  void fetchUser() async {
    try {
      final List<Map<String, dynamic>> users = await _userService.getUsers();

      final List<User> parseUser = users.map(User.fromJson).toList();
      final User currentUser = User(
        name: users[0]['name']['first'],
        photo: users[0]['picture']['thumbnail'],
      );
      setState(() {
        username = currentUser.name ?? '';
        photo = currentUser.photo ?? '';
      });

      debugPrint('myUserr: $parseUser');
      debugPrint('myUserr33: ${currentUser.photo}');
      debugPrint('myUserr355: $users');
    } catch (e) {
      debugPrint('ERROR  OCCURED: $e');
    }
  }

  void getUserPhotos() async {
    try {
      final List<Map<String, dynamic>> userPhotos = await _userService
          .getUsersPhoto();
      final List<User> parseUserPhotos = userPhotos.map(User.fromJson).toList();
      final User currentUserPhoto = User(photo: userPhotos[0]['photo']);

      debugPrint('photos $userPhotos');
      debugPrint('photosOne $currentUserPhoto');
      debugPrint('photosparser $parseUserPhotos');
    } catch (err) {
      debugPrint('fetch photos err $err');
    }
  }

  void getUser() async {
    try {
      // var url = Uri.https('https://jsonplaceholder.typicode.com', '/users', {'id':'4'});

      var url = Uri.parse('https://jsonplaceholder.typicode.com/users?id=4');

      final response = await http.get(url);

      debugPrint(response.statusCode as String?);

      if (response.statusCode != 200) {
        debugPrint('Unable to fetch user');
        return;
      }

      final List data = jsonDecode(response.body);

      // Map<String, dynamic> data = jsonDecode(response.body);

      debugPrint('NAMEEEEE ${data[0]['name']}');
    } catch (err) {
      debugPrint('Error: $err');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth > 420 ? (screenWidth - 420) / 2 : 0.0;
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: NavigationBar(
          //surfaceTintColor: Color(0XFFF9F9F9),
          //height: 80,
          indicatorColor: Colors.transparent,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          labelPadding: EdgeInsets.zero,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: Color(0XFF000A4A),
                fontWeight: FontWeight.w500,
                fontSize: 13,
                height: 1.50,
                letterSpacing: 0,
              );
            }
            return const TextStyle(
              color: Color(0XFF4C525E),
              fontWeight: FontWeight.w400,
              fontSize: 13,
              height: 1.50,
              letterSpacing: 0,
            );
          }),

          backgroundColor: Color(0XFFF9F9F9),
          onDestinationSelected: (int value) {
            setState(() {
              currentIndex = value;
            });
          },
          selectedIndex: currentIndex,
          destinations: const [
            NavigationDestination(
              icon: Icon(
                Icons.home_outlined,
                size: 20,
                color: Color(0XFF4C525E),
              ),
              selectedIcon: Icon(
                Icons.home_filled,
                size: 20,
                color: Color(0XFF292D32),
              ),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.payment_outlined,
                size: 20,
                color: Color(0XFF4C525E),
              ),
              selectedIcon: Icon(
                Icons.payment,
                size: 20,
                color: Color(0XFF292D32),
              ),
              label: 'Payment',
            ),

            NavigationDestination(
              icon: Icon(
                Icons.more_outlined,
                size: 20,
                color: Color(0XFF4C525E),
              ),
              selectedIcon: Icon(
                Icons.more,
                size: 20,
                color: Color(0XFF292D32),
              ),
              label: 'More',
            ),

            NavigationDestination(
              icon: Icon(
                Icons.account_circle_outlined,
                size: 20,
                color: Color(0XFF4C525E),
              ),
              selectedIcon: Icon(
                Icons.account_circle,
                size: 20,
                color: Color(0XFF292D32),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: currentIndex == 0
            ? DashboardInfoWidget(username: username, photo: photo)
            : const SizedBox.shrink(),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,

        systemOverlayStyle: const SystemUiOverlayStyle(
          // Top Bar (Status Bar)
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              Brightness.dark, // White icons for dark blue background
          statusBarBrightness: Brightness.dark, // For iOS (White icons)
          // Bottom Bar (Navigation Bar)
          systemNavigationBarColor: Color(0xFFF9F9F9), // Light grey
          systemNavigationBarIconBrightness:
              Brightness.dark, // Dark icons for light bar
        ),
      ),
      body: IndexedStack(
        index: currentIndex,
        children: const [
          DashboardHomePage(),
          PlaceholderWidget(title: 'Payment page - coming soon'),
          PlaceholderWidget(title: 'More page - coming soon'),
          PlaceholderWidget(title: 'Profile page - coming soon'),
        ],
      ),
    );
  }
}
