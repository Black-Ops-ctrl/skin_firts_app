import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_theme.dart';
import '../../core/app_styles.dart';
import '../../widgets/chats/custom_chat_widgets.dart';

enum MessageType { text, image, audio }

class ChatMessage {
  final MessageType type;
  final String content;
  final DateTime time;
  final bool isMe;
  ChatMessage({
    required this.type,
    required this.content,
    required this.time,
    required this.isMe,
  });
}

class ChatDetailScreen extends StatefulWidget {
  final String doctorName;
  final String doctorImage;
  const ChatDetailScreen({
    super.key,
    required this.doctorName,
    required this.doctorImage,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final List<ChatMessage> _messages = [];
  final _textController = TextEditingController();
  final _scrollController = ScrollController();
  final _picker = ImagePicker();
  final _recorder = AudioRecorder();
  final _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _playingPath;
  bool _isPlaying = false;
  int? _editingIndex;

 //----------------------------------------------------------------------------------------------

  Future<void> _sendText() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      if (_editingIndex != null) {
        _messages[_editingIndex!] = ChatMessage(
          type: MessageType.text,
          content: text,
          time: DateTime.now(),
          isMe: true,
        );
        _editingIndex = null;
      } else {
        _messages.add(ChatMessage(
          type: MessageType.text,
          content: text,
          time: DateTime.now(),
          isMe: true,
        ));
      }
      _textController.clear();
    });
    _scrollToBottom();
  }

  //----------------------------------------------------------------------------------------------

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file == null) return;
    setState(() {
      _messages.add(ChatMessage(
        type: MessageType.image,
        content: file.path,
        time: DateTime.now(),
        isMe: true,
      ));
    });
    _scrollToBottom();
  }

  //----------------------------------------------------------------------------------------------

  Future<void> _toggleAudio(String path) async {
    if (_playingPath == path && _isPlaying) {
      await _audioPlayer.pause();
      setState(() => _isPlaying = false);
    } else if (_playingPath == path && !_isPlaying) {
      await _audioPlayer.resume();
      setState(() => _isPlaying = true);
    } else {
      await _audioPlayer.stop();
      await _audioPlayer.play(DeviceFileSource(path));
      setState(() {
        _playingPath = path;
        _isPlaying = true;
      });
    }

    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _playingPath = null;
        _isPlaying = false;
      });
    });
  }

  //----------------------------------------------------------------------------------------------

  Future<void> _startRec() async {
    if (!await _recorder.hasPermission()) return;
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/rec_${DateTime
        .now()
        .millisecondsSinceEpoch}.m4a';
    await _recorder.start(
      const RecordConfig(
          encoder: AudioEncoder.aacLc, bitRate: 128000, sampleRate: 44100),
      path: path,
    );
    setState(() => _isRecording = true);
  }
  Future<void> _stopRec() async {
    final path = await _recorder.stop();
    if (path == null) return;
    setState(() {
      _isRecording = false;
      _messages.add(ChatMessage(
        type: MessageType.audio,
        content: path,
        time: DateTime.now(),
        isMe: true,
      ));
    });
    _scrollToBottom();
  }

  //----------------------------------------------------------------------------------------------

  void _scrollToBottom() => Future.delayed(
    const Duration(milliseconds: 150),
        () => _scrollController.jumpTo(_scrollController.position.maxScrollExtent),
  );

  void _deleteMessage(ChatMessage msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.lightBlueColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Are you sure you want to delete?',
            style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.backgroundColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            onPressed: () {
              setState(() => _messages.remove(msg));
              Navigator.pop(context);
            },
            child: Text('Delete',
                style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor)),
          ),
        ],
      ),
    );
  }

  //----------------------------------------------------------------------------------------------

  Widget _buildWaveform() => Row(
    children: List.generate(
      25,
          (i) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300 + (i * 100)),
          height: (1 + (i * 1)).toDouble(),
          width: 4,
          color: AppTheme.primaryColor,
        ),
      ),
    ),
  );

  //----------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child: SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage(widget.doctorImage)),
              SizedBox(width: 3.w),
              Text(widget.doctorName,
                  style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          backgroundColor: AppTheme.primaryColor,
        ),
        body: Column(
          children: [
            Expanded(
              child: ChatWidgets.messagesList(
                messages: _messages,
                scrollController: _scrollController,
                textController: _textController,
                editingIndex: _editingIndex,
                onEdit: (index) => setState(() => _editingIndex = index),
                onDelete: _deleteMessage,
                playingPath: _playingPath,
                isPlaying: _isPlaying,
                toggleAudio: _toggleAudio,
                buildWaveform: _buildWaveform,
              ),
            ),
            ChatWidgets.inputBar(
              textController: _textController,
              sendText: _sendText,
              pickImage: _pickImage,
              startRec: _startRec,
              stopRec: _stopRec,
              isRecording: _isRecording,
            ),
          ],
        ),
      ),
      ),
    );
  }
}
