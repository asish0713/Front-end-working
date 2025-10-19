import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/core/presentation/mixins/side_menu_mixin.dart';

// Add this enum for format options
enum Format { none, email, message }

class ChatMessagePage extends StatefulWidget {
  const ChatMessagePage({super.key});

  @override
  State<ChatMessagePage> createState() => _ChatMessagePageState();
}

class _ChatMessagePageState extends State<ChatMessagePage> with SideMenuMixin {
  final _textController = TextEditingController();
  String _sentMessage = '';
  // ADD THIS NEW VARIABLE
  String _backendReply = ''; 
  bool get _isTyping => _textController.text.isNotEmpty;

  // Add this new state variable for format selection
  Format _selectedFormat = Format.none;

  // ADD THIS HELPER
  bool get _hasResponse => _sentMessage.isNotEmpty || _backendReply.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final profileName = context.watch<AuthBloc>().state.profile?.name;
    final userName = profileName != null ? profileName.split(' ').first : 'User';

    return buildScaffoldWithSideMenu(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              // Show welcome message only if idle
              child: !_hasResponse && !_isTyping
                  ? _buildWelcomeMessage(userName)
                  : _buildChatComposer(), // Show composer if typing or has response
            ),
          ),
          // This is our new, all-in-one bottom widget
          _buildBottomActionArea(context),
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
    // Helper for the new icon buttons
    Widget actionIcon(IconData icon) {
      return IconButton(
        icon: Icon(icon, color: Colors.black54, size: 20.w),
        onPressed: () { /* TODO: Handle button press */ },
        splashRadius: 20.w,
      );
    }

    // Check if there's anything to show
    if (_sentMessage.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView(
      children: [
        // --- 1. User's Sent Message ---
        Text(
          _sentMessage,
          style: GoogleFonts.inter(fontSize: 16.sp, color: Colors.black, height: 1.5),
        ),
        SizedBox(height: 8.h),

        // --- 2. The 3 Action Buttons ---
        Row(
          children: [
            actionIcon(Icons.volume_up_outlined),
            actionIcon(Icons.text_fields_outlined), // 'TT' Icon
            actionIcon(Icons.fullscreen_outlined),
            const Spacer(), // Pushes buttons to the left
          ],
        ),

        // --- 3. Backend Response (Conditional) ---
        if (_backendReply.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- The Divider ---
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: const Divider(color: Colors.black12, thickness: 1),
              ),
              // --- The Backend's Reply Text ---
              Text(
                _backendReply,
                style: GoogleFonts.inter(fontSize: 16.sp, color: Colors.black, height: 1.5),
              ),
              // TODO: You can add the backend's action buttons (like/dislike, etc.) here
            ],
          ),
      ],
    );
  }

  // Override methods for SideMenuMixin
  @override
  String getAppBarTitle() => 'Sona';

  @override
  List<Widget> getAppBarActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.edit_outlined, color: Colors.black),
        onPressed: () {
          // Clears the response and text for new chat
          setState(() {
            _sentMessage = '';
            _backendReply = '';
            _textController.clear();
            _selectedFormat = Format.none;
          });
        },
      ),
    ];
  }

// This method now handles all 3 states correctly
  Widget _buildBottomActionArea(BuildContext context) {
    // --- Helper Widgets (Unchanged) ---

    Widget formatButton(String title, Format format) {
      final isSelected = _selectedFormat == format;
      return ElevatedButton(
        onPressed: () => setState(() => _selectedFormat = format),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Colors.white : Colors.transparent,
          foregroundColor: Colors.black,
          elevation: isSelected ? 2 : 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        ),
        child: Text(title, style: GoogleFonts.inter(fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
      );
    }

    final micButton = SizedBox(
      width: 48.w,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () { /* TODO: Mic Action */ },
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
          backgroundColor: Colors.black,
        ),
        child: const Icon(Icons.mic, color: Colors.white),
      ),
    );

    final formatBar = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Row(
              children: [
                formatButton("None", Format.none),
                SizedBox(width: 4.w),
                formatButton("Email", Format.email),
                SizedBox(width: 4.w),
                formatButton("Message", Format.message),
              ],
            ),
          ),
        ),
        SizedBox(width: 16.w),
        micButton,
      ],
    );

    final textField = TextField(
      controller: _textController,
      onChanged: (text) => setState(() {}),
      minLines: 1,
      maxLines: 10,
      style: GoogleFonts.inter(fontSize: 17.sp, color: Colors.black),
      decoration: InputDecoration(
        hintText: 'Type, speak, or paste your text...',
        hintStyle: GoogleFonts.inter(color: Colors.black.withOpacity(0.55)),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      ),
    );

    final writeButton = Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: ElevatedButton(
        // --- START OF CHANGES ---
        onPressed: () {
          final message = _textController.text;
          setState(() {
            _sentMessage = message;
            _textController.clear();
            _backendReply = ''; // Clear old reply
          });

          // Simulate a backend reply after 500ms
          Future.delayed(const Duration(milliseconds: 500), () {
            setState(() {
              _backendReply =
                  "Donec consequat, est a mattis ultrices, lectus lacus viverra arcu, luctus tempus velit justo eu justo. Lorem ipsum dolor sit amet, consectetur elit. Duis a augue id urna interdum ornare.";
            });
          });
        },
        // --- END OF CHANGES ---
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF28C46A),
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 52.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        child: Text(
          'Write with Sona',
          style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );

    // --- Main Layout Logic (This is the updated part) ---
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // State 1: Idle (!typing, !response)
    // This now returns the floating STACK layout
    if (!_isTyping && !_hasResponse) {
      return SizedBox(
        height: 120.h, // Height for the stack area
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Layer 1: Text Field (positioned at bottom)
            Positioned(
              bottom: bottomPadding > 0 ? bottomPadding : 16.h,
              left: 16.w,
              right: 16.w,
              child: textField, // Use the helper
            ),
            // Layer 2: Mic Button (floating above)
            Positioned(
              right: 16.w,
              bottom: (bottomPadding > 0 ? bottomPadding : 16.h) + 60.h,
              child: micButton, // Use the helper
            ),
          ],
        ),
      );
    }

    // States 2 & 3: Typing or Response
    // This returns the COLUMN layout
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, bottomPadding + 10.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // State 2: Typing (!response)
          if (_isTyping && !_hasResponse) ...[
            formatBar,
            SizedBox(height: 12.h),
            textField,
            writeButton,
          ],

          // State 3: Response Received
          if (_hasResponse) ...[
            formatBar,
            SizedBox(height: 12.h),
            _buildActionsBar(context),
          ],
        ],
      ),
    );
  }


// NEW METHOD 2: The "Share/Copy" action bar
  Widget _buildActionsBar(BuildContext context) {
    // Helper for text buttons ("Share", "Copy")
    Widget actionButton(String title, {bool isPrimary = false}) {
      return Expanded(
        child: ElevatedButton(
          onPressed: () {
            // TODO: Handle action (e.g., Share or Copy _sentMessage)
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: isPrimary ? Colors.grey[200] : Colors.grey[100],
            foregroundColor: Colors.black,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
            padding: EdgeInsets.symmetric(vertical: 14.h),
          ),
          child: Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
        ),
      );
    }

    // Helper for icon buttons
    Widget iconButton(IconData icon) {
      return Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: const Color(0xFFE6F5EA), // Light green background
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20.w, color: const Color(0xFF28C46A)), // Dark green icon
      );
    }

    return Row(
      children: [
        // Icon Group
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            children: [
              iconButton(Icons.work_outline), // Briefcase
              SizedBox(width: 12.w),
              iconButton(Icons.person_outline), // Person
              SizedBox(width: 12.w),
              iconButton(Icons.people_outline), // People
            ],
          ),
        ),
        SizedBox(width: 10.w),
        actionButton("Share", isPrimary: true),
        SizedBox(width: 10.w),
        actionButton("Copy"),
      ],
    );
  }
}
