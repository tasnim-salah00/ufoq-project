import 'package:flutter/material.dart';
import 'dart:ui';

class teacher_chats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A0B22),
              Color(0xFF4A2B5D),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: _dummyChats.length,
                  itemBuilder: (context, index) {
                    return _buildChatTile(
                      _dummyChats[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFFBB86FC),
                size: 25,
              ),
              SizedBox(width: 20),
              Text(
                'المحادثات',
                style: TextStyle(
                  color: Colors.white,
                 fontSize: 22,
                ),
              ),
            ],
          ),
          Icon(
            Icons.search,
            color: Color(0xFFBB86FC),
            size: 35,
          ),
        ],
      ),
    );
  }

  Widget _buildChatTile(Map<String, dynamic> chatData) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: chatData['color'].withOpacity(0.2),
                child: Text(
                  chatData['name'][0].toUpperCase(),
                  style: TextStyle(
                      color: chatData['color'],
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(width: 15),
              // تفاصيل المحادثة
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chatData['name'],
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      chatData['last_message'],
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              // الوقت وعدد الرسائل غير المقروءة
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chatData['time'],
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  if (chatData['unread'] > 0)
                    Container(
                      margin: EdgeInsets.only(top: 8),
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Color(0xFFBB86FC), // اللون النيوني من تطبيقك
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        chatData['unread'].toString(),
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> _dummyChats = [
    {
      'name': 'الأستاذ أحمد',
      'last_message': 'أهلاً يا خالد، هل تم تجهيز التمارين؟',
      'time': '10:30 ص',
      'unread': 2,
      'color': Colors.lightBlueAccent
    },
    {
      'name': 'سارة محمد',
      'last_message': 'شكراً جزيلاً لك.',
      'time': '9:15 ص',
      'unread': 0,
      'color': Colors.greenAccent
    },
    {
      'name': 'محمد العلي',
      'last_message': 'لقد أرسلت لك ملف الطالب.',
      'time': 'أمس',
      'unread': 1,
      'color': Colors.orangeAccent
    },
    {
      'name': 'ربا أسعد',
      'last_message': 'الواجب الجديد موجود الآن.',
      'time': 'أمس',
      'unread': 0,
      'color': Colors.pinkAccent
    },
    {
      'name': 'فاطمة خالد',
      'last_message': 'متى موعد الحصة القادمة؟',
      'time': 'الاثنين',
      'unread': 0,
      'color': Colors.lightBlueAccent
    },
  ];
}
