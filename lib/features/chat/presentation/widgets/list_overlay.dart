import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_persona_entity.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/chip_list_widget.dart';

/// An overlay entry that displays a list of chips.
/// This is used to show a list of tones or personas on top of the current screen.
class ListOverlay extends OverlayEntry {
  /// Creates a [ListOverlay].
  ListOverlay({
    required GlobalKey globalKey,
    required List<TonePersonalEntity> choices,
    required Function(int) onSelected,
    required VoidCallback onDissMiss,
    required int? Function() selectedIndexGetter,
    Function(int)? onDeleted,
    bool isTone = true,
  }) : super(
         builder: (context) {
           // Get the render box of the widget to which the overlay is attached.
           final renderBox =
               globalKey.currentContext!.findRenderObject() as RenderBox;
           // Get the size and position of the render box.
           final size = renderBox.size;
           final offset = renderBox.localToGlobal(Offset.zero);

           // Define the dimensions of the items in the list.
           const itemHeight = 43;
           const separatorHeight = 10;
           const headerHeight = 42;
           // Calculate the bottom offset, adjusting for the platform.
           final offsetBottom =
               60 -
               (Platform.isAndroid
                   ? MediaQuery.of(context).padding.bottom - 20
                   : 0);

           // Calculate the top offset of the overlay.
           final offetTop =
               offset.dy -
               ((choices.length * (itemHeight + separatorHeight)).h +
                   headerHeight) -
               offsetBottom;

           // The overlay is a stack with a gesture detector to dismiss it and the chip list.
           return Stack(
             alignment: Alignment.center,
             children: [
               // A gesture detector to dismiss the overlay when tapping outside the list.
               GestureDetector(
                 behavior: HitTestBehavior.opaque,
                 onTap: onDissMiss,
                 child: Container(
                   color: const Color(0x99FFFFFF),
                 ),
               ),
               // The chip list is positioned above the widget to which the overlay is attached.
               Positioned(
                 left: offset.dx,
                 top: offetTop,
                 width: size.width,
                 child: ChipListWidget(
                   choices: choices,
                   onSelected: onSelected,
                   onDeleted: onDeleted,
                   selectedIndex: selectedIndexGetter(),
                   isTone: isTone,
                 ),
               ),
             ],
           );
         },
       );
}