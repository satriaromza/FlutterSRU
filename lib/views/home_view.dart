import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'news_list_view.dart';
import 'bookmarks_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;
  User? _user;

  @override
  void initState() {
    super.initState();
    _handleAnonymousSignIn();
  }

  Future<void> _handleAnonymousSignIn() async {
    UserCredential userCredential =
        await FirebaseAuth.instance.signInAnonymously();
    if (mounted) {
      setState(() {
        _user = userCredential.user;
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final List<Widget> widgetOptions = <Widget>[
      const NewsListView(),
      BookmarksView(userId: _user!.uid),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Berita',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        onTap: _onItemTapped,
      ),
    );
  }
}
