import 'package:flutter/material.dart';
import 'basic_widgets_page.dart';
import 'layout_page.dart';
import 'scroll_page.dart';
import 'event_page.dart';
import 'animation_page.dart';
import 'file_page.dart';
import 'network_page.dart';
import 'counter_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    BasicWidgetsPage(),
    LayoutPage(),
    ScrollPage(),
    EventPage(),
    AnimationPage(),
    FilePage(),
    NetworkPage(),
    CounterPage(),
  ];

  final List<String> _titles = [
    '基础组件',
    '布局组件',
    '滚动组件',
    '事件处理',
    '动画效果',
    '文件操作',
    '网络请求',
    '计数器',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('实验三：${_titles[_selectedIndex]}'),
        centerTitle: true,
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.widgets),
                label: Text('基础组件'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.grid_3x3),
                label: Text('布局组件'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.scrolling),
                label: Text('滚动组件'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.touch_app),
                label: Text('事件处理'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.animation),
                label: Text('动画效果'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.file_open),
                label: Text('文件操作'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.network_check),
                label: Text('网络请求'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.add_circle),
                label: Text('计数器'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _pages[_selectedIndex],
          ),
        ],
      ),
    );
  }
}
