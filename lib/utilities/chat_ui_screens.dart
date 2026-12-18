
import 'package:flutter/material.dart';

const Color chatPrimary = Color(0xFF4A3AFF);
const Color chatBackground = Color(0xFFF7F7FA);

class ChatListScreen extends StatelessWidget {
  ChatListScreen({super.key});

  final List<Map<String, dynamic>> chats = [
    {
      "name": "Arun Kumar",
      "message": "The material request is completed.",
      "time": "10:45 AM",
      "initials": "AK",
      "unread": 2,
      "online": true,
      "color": Color(0xFFEAE4FF),
    },
    {
      "name": "Site Team - Project A",
      "message": "Ravi: Uploaded today's report.",
      "time": "10:32 AM",
      "initials": "ST",
      "unread": 4,
      "online": false,
      "color": Color(0xFFDDF3E8),
    },
    {
      "name": "Priya",
      "message": "Please check the approval.",
      "time": "Yesterday",
      "initials": "PR",
      "unread": 0,
      "online": true,
      "color": Color(0xFFFFEBD9),
    },
    {
      "name": "Karthik",
      "message": "Thank you!",
      "time": "Yesterday",
      "initials": "KA",
      "unread": 0,
      "online": false,
      "color": Color(0xFFE3EEFF),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: chatBackground,
      appBar: AppBar(
        backgroundColor: chatPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Chats",
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.group_add_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: chatPrimary,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: const Text(
              "Employee conversations",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: chats.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                indent: 78,
                endIndent: 16,
              ),
              itemBuilder: (context, index) {
                final chat = chats[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatConversationScreen(
                          employeeName: chat["name"],
                          initials: chat["initials"],
                          online: chat["online"],
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        _ChatAvatar(
                          initials: chat["initials"],
                          color: chat["color"],
                          online: chat["online"],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                chat["name"],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF252536),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                chat["message"],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF858595),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              chat["time"],
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF858595),
                              ),
                            ),
                            const SizedBox(height: 7),
                            if (chat["unread"] > 0)
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: chatPrimary,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  "${chat["unread"]}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ChatConversationScreen extends StatelessWidget {
  final String employeeName;
  final String initials;
  final bool online;

  const ChatConversationScreen({
    super.key,
    required this.employeeName,
    required this.initials,
    required this.online,
  });

  @override
  Widget build(BuildContext context) {
    final messages = [
      {
        "text": "Good morning! Have you checked the material request?",
        "time": "10:40 AM",
        "isMe": false,
      },
      {
        "text": "Yes, I have checked it. Everything looks good.",
        "time": "10:42 AM",
        "isMe": true,
      },
      {
        "text": "The material request is completed.",
        "time": "10:45 AM",
        "isMe": false,
      },
      {
        "text": "Thank you!",
        "time": "10:46 AM",
        "isMe": true,
      },
    ];

    return Scaffold(
      backgroundColor: chatBackground,
      appBar: AppBar(
        backgroundColor: chatPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: Text(
                initials,
                style: const TextStyle(
                  color: chatPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    employeeName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    online ? "Online" : "Offline",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 18,
              ),
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Today",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...messages.map((message) {
                  return _MessageBubble(
                    text: message["text"] as String,
                    time: message["time"] as String,
                    isMe: message["isMe"] as bool,
                  );
                }),
              ],
            ),
          ),
          _ChatInputDesign(),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final String text;
  final String time;
  final bool isMe;

  const _MessageBubble({
    required this.text,
    required this.time,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
      isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 7),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFFE6E0FF) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(14),
            topRight: const Radius.circular(14),
            bottomLeft: Radius.circular(isMe ? 14 : 3),
            bottomRight: Radius.circular(isMe ? 3 : 14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF303040),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF858595),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all,
                    size: 14,
                    color: chatPrimary,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatInputDesign extends StatelessWidget {
  const _ChatInputDesign();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFECECF1)),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: null,
            icon: Icon(
              Icons.add_circle_outline,
              color: chatPrimary,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
              ),
              decoration: BoxDecoration(
                color: chatBackground,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                readOnly: true,
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: chatPrimary,
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(
              Icons.send_rounded,
              color: Colors.white,
              size: 19,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final bool online;

  const _ChatAvatar({
    required this.initials,
    required this.color,
    required this.online,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 23,
          backgroundColor: color,
          child: Text(
            initials,
            style: const TextStyle(
              color: chatPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        if (online)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              height: 12,
              width: 12,
              decoration: BoxDecoration(
                color: const Color(0xFF18B979),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
