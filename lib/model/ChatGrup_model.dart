class ChatGroup {
  final int groupId;
  final String groupName;
  final int unreadMessages;

  ChatGroup({
    required this.groupId,
    required this.groupName,
    required this.unreadMessages,
  });

  // Factory لتحويل البيانات من JSON إلى النموذج
  factory ChatGroup.fromJson(Map<String, dynamic> json) {
    return ChatGroup(
      groupId: json['GroupChatsID'],
      groupName: json['GroupTitle'],
      unreadMessages: json['unreadMessages'],
    );
  }
}
