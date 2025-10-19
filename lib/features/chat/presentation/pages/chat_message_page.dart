import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';

class ChatMessagePage extends StatefulWidget {
  const ChatMessagePage({super.key});

  @override
  State<ChatMessagePage> createState() => _ChatMessagePageState();
}

class _ChatMessagePageState extends State<ChatMessagePage> {
  final _textController = TextEditingController();
  String _sentMessage = '';
  bool get _isTyping => _textController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final profileName = context.watch<AuthBloc>().state.profile?.name;
    final userName = profileName != null ? profileName.split(' ').first : 'User';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: _sentMessage.isEmpty && !_isTyping
                  ? _buildWelcomeMessage(userName)
                  : _buildChatComposer(),
            ),
          ),
          _buildBottomInputArea(context),
        ],
      ),
    );
  }

  Widget _buildWelcomeMessage(String name) {
    return Center(
      child: Text(
        "Hello, $name",
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          color: const Color(0xFF28C46A),
          fontSize: 28.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildChatComposer() {
    return ListView(
      children: [
        if (_sentMessage.isNotEmpty)
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(_sentMessage, style: GoogleFonts.inter(fontSize: 16.sp)),
            ),
          ),
      ],
    );
  }
  
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () {
          // TODO: Open side menu
        },
      ),
      title: Text(
        'Sona',
        style: GoogleFonts.inter(
          color: Colors.black,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined, color: Colors.black),
          onPressed: () {
            // TODO: Handle new message action
          },
        ),
      ],
    );
  }

  Widget _buildBottomInputArea(BuildContext context) {
    final inputBorderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.r),
      borderSide: BorderSide(color: const Color(0xFFCBC9C3).withOpacity(0.75), width: 0.75),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 34.h), // Padding for home bar
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  onChanged: (text) => setState(() {}), // Rebuilds to show/hide button
                  minLines: 1,
                  maxLines: 5,
                  style: GoogleFonts.inter(fontSize: 17.sp, color: Colors.black),
                  decoration: InputDecoration(
                    hintText: 'Type, speak, or paste your text',
                    hintStyle: GoogleFonts.inter(color: Colors.black.withOpacity(0.55), fontSize: 17.sp),
                    border: inputBorderStyle,
                    enabledBorder: inputBorderStyle,
                    focusedBorder: inputBorderStyle,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              SizedBox(
                width: 48.w,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () { /* Handle Mic Press */ },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                    padding: EdgeInsets.zero,
                  ),
                  child: const Icon(Icons.mic, color: Colors.white, size: 24),
                ),
              ),
            ],
          ),
          if (_isTyping)
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: SizedBox(
                height: 48.h,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _sentMessage = _textController.text;
                      _textController.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF28C46A),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Write Message'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
