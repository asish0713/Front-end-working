import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_state.dart';

class ConnectedContactsListPage extends BasePage {
  const ConnectedContactsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: TypographyText(
          context.language.connectedContacts,
          textAlign: TextAlign.center,
        ),
      ),
      body: BlocBuilder<ContactsBloc, ContactsState>(
        builder: _buildBody,
      ),
    );
  }

  Widget _buildBody(BuildContext context, ContactsState state) {
    if (state is ContactsLoading) {
      return _buildLoadingSkeleton();
    }

    if (state is ContactsError) {
      return _buildErrorState(context, state.message);
    }

    if (state is ContactsLoaded ||
        state is ContactInviting ||
        state is ContactSharing ||
        state is ContactInviteSuccess) {
      final contacts = state is ContactsLoaded
          ? state.filteredContacts
          : state is ContactInviting
          ? state.filteredContacts
          : state is ContactSharing
          ? state.filteredContacts
          : (state as ContactInviteSuccess).filteredContacts;
      final searchQuery = state is ContactsLoaded
          ? state.searchQuery
          : state is ContactInviting
          ? state.searchQuery
          : state is ContactSharing
          ? state.searchQuery
          : (state as ContactInviteSuccess).searchQuery;


      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: Dimens.md.h),
          _buildSearchBar(context, searchQuery),
          SizedBox(height: Dimens.lineHeight3.h),
          // Section Title
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimens.padding.w),
            child: TypographyText.profileSectionTitle(
              L10n.of(context)!.contacts.toUpperCase(),
            ),
          ),

          SizedBox(height: Dimens.sm.h),

          // Contacts Container
          Expanded(
            child: ConnectedContactsListWidget(
              contacts: contacts,
              searchQuery: searchQuery,
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.textGreyColor,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textGreyColor,
            ),
          ),
          const SizedBox(height: 24),
          AppButton(
            title: L10n.of(context)!.retry,
            onPressed: () {
              context.read<ContactsBloc>().add(const LoadContactsEvent());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, String currentQuery) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.searchBarColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        onChanged: (query) {
          context.read<ContactsBloc>().add(SearchContactsEvent(query));
        },
        style: AppTypography.bodyMedium,
        decoration: InputDecoration(
          hintText: L10n.of(context)!.searchNameOrNumber,
          hintStyle: const TextStyle(
            color: AppColors.textGreyColor,
            fontSize: 16,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.textGreyColor,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingSkeleton() {
    return Column(
      children: [
        // Search bar skeleton
        Container(
          margin: const EdgeInsets.all(16),
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        // Contacts list skeleton
        Expanded(
          child: ListView.builder(
            itemCount: 10, // Show 10 skeleton items
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    // Avatar skeleton
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Name and phone skeleton
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 16,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            height: 14,
                            width: 120,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Action button skeleton
                    Container(
                      width: 60,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Separate StatefulWidget for contacts list with scroll functionality
class ConnectedContactsListWidget extends StatefulWidget {
  const ConnectedContactsListWidget({
    required this.contacts,
    super.key,
    this.searchQuery = '',
  });

  final List<ContactEntity> contacts;
  final String searchQuery;

  @override
  State<ConnectedContactsListWidget> createState() =>
      _ContactsListWidgetState();
}

class _ContactsListWidgetState extends State<ConnectedContactsListWidget> {
  late AutoScrollController _scrollController;
  final Map<String, int> _sectionIndexMap = {};

  @override
  void initState() {
    super.initState();
    _scrollController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.vertical,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollToSection(String letter) async {
    final index = _sectionIndexMap[letter];
    if (index != null) {
      await _scrollController.scrollToIndex(
        index,
        preferPosition: AutoScrollPosition.begin,
        duration: const Duration(milliseconds: 10),
      );
    }
  }

  Map<String, List<ContactEntity>> _groupContactsByLetter() {
    final grouped = <String, List<ContactEntity>>{};

    for (final contact in widget.contacts) {
      final firstLetter = contact.name.isNotEmpty
          ? contact.name[0].toUpperCase()
          : '#';

      final key = RegExp(r'[A-Z]').hasMatch(firstLetter) ? firstLetter : '#';

      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }
      grouped[key]!.add(contact);
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final groupedContacts = _groupContactsByLetter();
    final sortedKeys = groupedContacts.keys.toList()
      ..sort((a, b) {
        if (a == '#') return 1;
        if (b == '#') return -1;
        return a.compareTo(b);
      });

    // Build section index map
    _sectionIndexMap.clear();
    for (int i = 0; i < sortedKeys.length; i++) {
      _sectionIndexMap[sortedKeys[i]] = i;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.only(
              left: 16,
              right: widget.searchQuery.isEmpty ? 0 : 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.profileSectionBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: widget.contacts.isEmpty
                ? Center(
                    child: Text(
                      L10n.of(context)!.noContactsFound,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textGreyColor,
                      ),
                    ),
                  )
                : ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    controller: _scrollController,
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom + 16,
                    ),
                    itemCount: sortedKeys.length,
                    itemBuilder: (context, sectionIndex) {
                      final letter = sortedKeys[sectionIndex];
                      final sectionContacts = groupedContacts[letter]!;

                      return AutoScrollTag(
                        key: ValueKey(sectionIndex),
                        controller: _scrollController,
                        index: sectionIndex,
                        child: Column(
                          children: sectionContacts.asMap().entries.map((
                            entry,
                          ) {
                            final contactIndex = entry.key;
                            final contact = entry.value;
                            final isLastInSection =
                                contactIndex == sectionContacts.length - 1;
                            final isLastSection =
                                sectionIndex == sortedKeys.length - 1;
                            final isLast = isLastInSection && isLastSection;

                            return Column(
                              children: [
                                _buildContactItem(
                                  context,
                                  contact,
                                ),
                                if (!isLast)
                                  const Divider(
                                    height: 0.75,
                                    thickness: 0,
                                    color: AppColors.borderColor,
                                    indent: 68,
                                    endIndent: 16,
                                  ),
                              ],
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
          ),
        ),
        // Hide alphabet index when searching
        if (widget.searchQuery.isEmpty) _buildAlphabetIndex(context),
      ],
    );
  }

  Widget _buildContactItem(
    BuildContext context,
    ContactEntity contact,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.textGreyColor,
              shape: BoxShape.circle,
            ),
            child: contact.avatarUrl != null
                ? ClipOval(
                    child: Image.network(
                      contact.avatarUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 20,
                  ),
          ),

          const SizedBox(width: 12),

          // Name
          Expanded(
            child: Text(
              contact.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ),

          // Action button
          _buildActionButton(context, contact),
        ],
      ),
    );
  }

  void _disconnectContact(BuildContext context, ContactEntity contact) {
    context.push('${AppRoutes.contact}?user_id=${contact.id}&isConnected=true');
  }

  Widget _buildActionButton(
    BuildContext context,
    ContactEntity contact,
  ) {
    return TextButton(
      onPressed: () => _disconnectContact(context, contact),
      child: Text(
        L10n.of(context)!.disconnect,
        style: const TextStyle(
          color: AppColors.greenColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildAlphabetIndex(BuildContext context) {
    final alphabets = [
      ...'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split(''),
      '#',
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final indexHeight = (constraints.maxHeight * 0.8).h;
        final itemHeight = indexHeight / alphabets.length;

        return GestureDetector(
          onPanStart: (details) =>
              _handleAlphabetPanStart(details, alphabets, itemHeight),
          onPanUpdate: (details) =>
              _handleAlphabetPan(details, alphabets, itemHeight),
          onTapDown: (details) =>
              _handleAlphabetTap(details, alphabets, itemHeight),
          child: SizedBox(
            width: 32, // Increased width for better touch

            height: indexHeight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: alphabets.asMap().entries.map((entry) {
                  final letter = entry.value;

                  return Container(
                    width: 32,
                    height: itemHeight,
                    alignment: Alignment.center,
                    child: Text(
                      letter,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.greenColor,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleAlphabetTap(
    TapDownDetails details,
    List<String> alphabets,
    double itemHeight,
  ) {
    final index = _getAlphabetIndex(
      details.localPosition.dy,
      alphabets.length,
      itemHeight,
    );
    if (index >= 0 && index < alphabets.length) {
      _onAlphabetTap(alphabets[index]);
    }
  }

  void _handleAlphabetPanStart(
    DragStartDetails details,
    List<String> alphabets,
    double itemHeight,
  ) {
    final index = _getAlphabetIndex(
      details.localPosition.dy,
      alphabets.length,
      itemHeight,
    );
    if (index >= 0 && index < alphabets.length) {
      _onAlphabetTap(alphabets[index]);
    }
  }

  void _handleAlphabetPan(
    DragUpdateDetails details,
    List<String> alphabets,
    double itemHeight,
  ) {
    final index = _getAlphabetIndex(
      details.localPosition.dy,
      alphabets.length,
      itemHeight,
    );
    if (index >= 0 && index < alphabets.length) {
      _onAlphabetTap(alphabets[index]);
    }
  }

  int _getAlphabetIndex(double localY, int alphabetCount, double itemHeight) {
    final index = (localY / itemHeight).floor();
    return index.clamp(0, alphabetCount - 1);
  }

  void _onAlphabetTap(String letter) {
    // Trigger haptic feedback
    HapticFeedback.lightImpact();

    // Scroll to section
    _scrollToSection(letter);
  }
}
