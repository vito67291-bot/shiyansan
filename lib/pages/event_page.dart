import 'package:flutter/material.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  String _lastEvent = '等待事件...';
  int _tapCount = 0;
  String _dragPosition = '未拖拽';

  void _handleTap() {
    setState(() {
      _tapCount++;
      _lastEvent = '点击事件: 第 $_tapCount 次';
    });
  }

  void _handleDoubleTap() {
    setState(() {
      _lastEvent = '双击事件';
    });
  }

  void _handleLongPress() {
    setState(() {
      _lastEvent = '长按事件';
    });
  }

  void _handleDragStart() {
    setState(() {
      _lastEvent = '拖拽开始';
    });
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragPosition = '位置: (${details.localPosition.dx.toStringAsFixed(1)}, ${details.localPosition.dy.toStringAsFixed(1)})';
    });
  }

  void _handleDragEnd() {
    setState(() {
      _lastEvent = '拖拽结束';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '事件处理',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          Container(
            color: Colors.green[100],
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(_lastEvent, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text(_dragPosition, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '1. 点击事件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: _handleTap,
              child: Container(
                width: double.infinity,
                height: 80,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    '点击我',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '2. 双击事件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onDoubleTap: _handleDoubleTap,
              child: Container(
                width: double.infinity,
                height: 80,
                color: Colors.green,
                child: const Center(
                  child: Text(
                    '双击我',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '3. 长按事件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onLongPress: _handleLongPress,
              child: Container(
                width: double.infinity,
                height: 80,
                color: Colors.orange,
                child: const Center(
                  child: Text(
                    '长按我',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '4. 拖拽事件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: GestureDetector(
              onPanStart: (_) => _handleDragStart(),
              onPanUpdate: _handleDragUpdate,
              onPanEnd: (_) => _handleDragEnd(),
              child: Container(
                width: double.infinity,
                height: 160,
                color: Colors.purple,
                child: const Center(
                  child: Text(
                    '拖拽此区域',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
