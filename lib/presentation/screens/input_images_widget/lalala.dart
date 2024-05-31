import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SearchTabExample(),
    );
  }
}

class SearchTabExample extends StatefulWidget {
  @override
  _SearchTabExampleState createState() => _SearchTabExampleState();
}

class _SearchTabExampleState extends State<SearchTabExample> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  TextEditingController _searchController = TextEditingController();
  List<String> _allItemsTab1 = ['Apple', 'Banana', 'Cherry'];
  List<String> _allItemsTab2 = ['Dog', 'Elephant', 'Frog'];
  List<String> _filteredItemsTab1 = [];
  List<String> _filteredItemsTab2 = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _filteredItemsTab1 = _allItemsTab1;
    _filteredItemsTab2 = _allItemsTab2;

    _searchController.addListener(() {
      _filterSearchResults(_searchController.text);
    });
  }

  void _filterSearchResults(String query) {
    List<String> filteredListTab1 = _allItemsTab1
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();
    List<String> filteredListTab2 = _allItemsTab2
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      _filteredItemsTab1 = filteredListTab1;
      _filteredItemsTab2 = filteredListTab2;
    });
  }

  @override
  void dispose() {
    _tabController?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Tabs Example'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Tab 1'),
            Tab(text: 'Tab 2'),
          ],
        ),
      ),
      body: Column(
        children: [
          CupertinoSearchTextField(
            controller: _searchController,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ListView.builder(
                  itemCount: _filteredItemsTab1.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(_filteredItemsTab1[index]),
                    );
                  },
                ),
                ListView.builder(
                  itemCount: _filteredItemsTab2.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(_filteredItemsTab2[index]),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
