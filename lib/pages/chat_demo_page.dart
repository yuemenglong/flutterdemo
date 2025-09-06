import 'package:flutter/material.dart';
import 'chat_page.dart';

class ChatDemoPage extends StatefulWidget {
  @override
  _ChatDemoPageState createState() => _ChatDemoPageState();
}

class _ChatDemoPageState extends State<ChatDemoPage> {
  int currentIndex = 0;
  
  final List<Map<String, dynamic>> chatList = [
    {'id': 'A', 'title': 'A聊天', 'color': Colors.blue},
    {'id': 'B', 'title': 'B聊天', 'color': Colors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('聊天异步竞态条件演示'),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.orange[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '演示说明：',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text('1. 点击进入A聊天，readdb需要3秒'),
                Text('2. 在A聊天loading时，快速切换到B聊天'),
                Text('3. 观察A的异步请求返回后会发生什么'),
                Text('4. 关键：A的请求会被正确处理还是错误更新B的界面？'),
                SizedBox(height: 8),
                Text(
                  '当前解决方案：使用requestId和mounted检查',
                  style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: ChatPage(
              key: ValueKey(chatList[currentIndex]['id']),
              chatId: chatList[currentIndex]['id'],
              title: chatList[currentIndex]['title'],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          print('切换到聊天${chatList[index]['id']}');
          setState(() {
            currentIndex = index;
          });
        },
        items: chatList.map((chat) => BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: chat['title'],
        )).toList(),
        selectedItemColor: chatList[currentIndex]['color'],
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}