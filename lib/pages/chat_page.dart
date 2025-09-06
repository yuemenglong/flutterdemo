import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final String chatId;
  final String title;

  const ChatPage({Key? key, required this.chatId, required this.title}) : super(key: key);

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<String> messages = [];
  bool isLoading = true;
  String? currentRequestId;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  @override
  void didUpdateWidget(ChatPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 如果聊天ID发生变化，重新加载消息
    if (oldWidget.chatId != widget.chatId) {
      _loadMessages();
    }
  }

  Future<void> _loadMessages() async {
    final requestId = DateTime.now().millisecondsSinceEpoch.toString();
    currentRequestId = requestId;
    
    setState(() {
      isLoading = true;
      messages = [];
    });

    print('开始读取聊天${widget.chatId}的消息... RequestId: $requestId');
    
    // 模拟数据库读取延时3秒
    await Future.delayed(Duration(seconds: 3));
    
    // 检查是否还是当前请求，如果用户已经切换到其他聊天，则不更新UI
    if (currentRequestId == requestId && mounted) {
      print('聊天${widget.chatId}的消息读取完成 RequestId: $requestId');
      setState(() {
        isLoading = false;
        messages = _getMessagesForChat(widget.chatId);
      });
    } else {
      print('聊天${widget.chatId}的请求已过期或页面已销毁 RequestId: $requestId');
    }
  }

  List<String> _getMessagesForChat(String chatId) {
    return List.generate(10, (index) => '${chatId}聊天消息 ${index + 1}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: widget.chatId == 'A' ? Colors.blue : Colors.green,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Row(
              children: [
                Icon(Icons.info_outline),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '当前聊天ID: ${widget.chatId} | 请求ID: ${currentRequestId ?? "无"}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: widget.chatId == 'A' ? Colors.blue : Colors.green,
                        ),
                        SizedBox(height: 16),
                        Text(
                          '正在读取${widget.chatId}聊天消息...',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                : messages.isEmpty
                    ? Center(
                        child: Text(
                          '没有消息',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      )
                    : ListView.builder(
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: widget.chatId == 'A' ? Colors.blue : Colors.green,
                                child: Text(widget.chatId),
                              ),
                              title: Text(messages[index]),
                              subtitle: Text('${DateTime.now().toString().substring(11, 19)}'),
                            ),
                          );
                        },
                      ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '输入消息...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  child: Text('发送'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.chatId == 'A' ? Colors.blue : Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    currentRequestId = null;
    super.dispose();
  }
}