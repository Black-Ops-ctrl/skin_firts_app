import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';
import '../../../core/app_theme.dart';
import '../../../core/app_styles.dart';
import '../../screens/chats/view_chat_screen.dart';

class ChatWidgets {
  static Widget bubble({
    required ChatMessage msg,
    required TextEditingController textController,
    required List<ChatMessage> messages,
    required Function(int) onEdit,
    required Function(ChatMessage) onDelete,
    required String? playingPath,
    required bool isPlaying,
    required Function(String) toggleAudio,
    required Widget Function() buildWaveform,
  }) {
    final bg = msg.isMe ? AppTheme.backgroundColor : AppTheme.lightBlueColor;
    final align = msg.isMe ? Alignment.centerRight : Alignment.centerLeft;

    Widget content;
    if (msg.type == MessageType.text) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(msg.content,
              style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor)),
          SizedBox(height: 1.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_time(msg.time),
                  style: AppTextStyles.small2.copyWith(color: AppTheme.greyColor)),
              SizedBox(width: 2.w),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: msg.content));
                },
                child: const Icon(Icons.copy, size: 16, color: AppTheme.greyColor),
              ),
              SizedBox(width: 2.w),
              GestureDetector(
                onTap: () {
                  textController.text = msg.content;
                  onEdit(messages.indexOf(msg));
                },
                child: const Icon(Icons.edit, size: 16, color: AppTheme.greyColor),
              ),
            ],
          ),
        ],
      );
    } else if (msg.type == MessageType.image) {
      content = Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(msg.content),
              width: 50.w,
              height: 40.h,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 5,
            right: 6,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _time(msg.time),
                style: AppTextStyles.small2.copyWith(color: AppTheme.primaryColor),
              ),
            ),
          ),
        ],
      );
    } else {
      final isCurrent = playingPath == msg.content && isPlaying;
      content = GestureDetector(
        onLongPress: () => onDelete(msg),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(isCurrent ? Icons.pause : Icons.play_arrow,
                  color: AppTheme.primaryColor),
              onPressed: () => toggleAudio(msg.content),
            ),
            buildWaveform(),
            SizedBox(width: 2.w),
            Text(_time(msg.time),
                style: AppTextStyles.small2.copyWith(color: AppTheme.greyColor)),
          ],
        ),
      );
    }
    content = GestureDetector(
      onLongPress: () => onDelete(msg),
      child: content,
    );
    return Align(
      alignment: align,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 0.5.h, horizontal: 2.w),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: msg.type == MessageType.image ? null : bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: content,
      ),
    );
  }

  static Widget messagesList({
    required List<ChatMessage> messages,
    required ScrollController scrollController,
    required TextEditingController textController,
    required int? editingIndex,
    required Function(int) onEdit,
    required Function(ChatMessage) onDelete,
    required String? playingPath,
    required bool isPlaying,
    required Function(String) toggleAudio,
    required Widget Function() buildWaveform,
  }) {
    if (messages.isEmpty) {
      return Center(
        child: Text('Start Conversation Now.',
            style: AppTextStyles.medium1.copyWith(color: AppTheme.redColor)),
      );
    }
    List<Widget> items = [];
    DateTime? last;
    for (var m in messages) {
      final date = DateTime(m.time.year, m.time.month, m.time.day);
      if (last == null || date.isAfter(last)) {
        items.add(Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 1.h),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
              decoration: BoxDecoration(
                color: AppTheme.redColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(_date(m.time),
                  style: AppTextStyles.small2.copyWith(
                      color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
            ),
          ),
        ));
        last = date;
      }
      items.add(bubble(
        msg: m,
        textController: textController,
        messages: messages,
        onEdit: onEdit,
        onDelete: onDelete,
        playingPath: playingPath,
        isPlaying: isPlaying,
        toggleAudio: toggleAudio,
        buildWaveform: buildWaveform,
      ));
    }
    return ListView(controller: scrollController, children: items);
  }

  static Widget inputBar({
    required TextEditingController textController,
    required Function() sendText,
    required Function() pickImage,
    required Function() startRec,
    required Function() stopRec,
    required bool isRecording,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h, left: 3.w, right: 3.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(32),
          boxShadow: const [
            BoxShadow(color: AppTheme.greyColor, blurRadius: 6, offset: Offset(2, 2)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
                onPressed: () => pickImage(),
                icon: const Icon(Icons.photo, color: AppTheme.primaryColor, size: 25)),
            IconButton(
              onPressed: () => isRecording ? stopRec() : startRec(),
              icon: Icon(isRecording ? Icons.mic_off : Icons.mic,
                  size: 25, color: isRecording ? AppTheme.redColor : AppTheme.primaryColor),
            ),
            Expanded(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 12.h),
                child: Scrollbar(
                  child: TextField(
                    controller: textController,
                    style: const TextStyle(color: AppTheme.primaryColor),
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Type a message here...',
                      hintStyle: TextStyle(color: AppTheme.primaryColor),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 1.5.h),
                    ),
                    onSubmitted: (_) => sendText(),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 2.w),
              decoration: const BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle),
              child: IconButton(
                  icon: const Icon(Icons.send, color: AppTheme.backgroundColor),
                  onPressed: sendText),
            ),
          ],
        ),
      ),
    );
  }

  static String _time(DateTime dt) => DateFormat('HH:mm').format(dt);
  static String _date(DateTime dt) => DateFormat('EEE, d MMM yyyy').format(dt);
}
