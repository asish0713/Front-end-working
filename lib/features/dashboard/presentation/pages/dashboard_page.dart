import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/mixins/side_menu_mixin.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_item_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/animated_category_tabs_widget.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/animated_item_widget.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/dashboard_item_widget.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/dashboard_skeleton_widget.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/swipeable_item_widget.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

class DashboardPage extends BasePage {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DashboardPageContent();
  }
}

class _DashboardPageContent extends StatefulWidget {
  const _DashboardPageContent();

  @override
  State<_DashboardPageContent> createState() => _DashboardPageContentState();
}

class _DashboardPageContentState extends State<_DashboardPageContent>
    with SideMenuMixin {
  @override
  void toggleSideMenu({bool? newMessage}) {
    super.toggleSideMenu();
    if (isMenuOpen) {
      DeviceUtils.hideKeyboard(context);
    }
  }

  @override
  List<Widget> getAppBarActions(BuildContext context) {
    return [
      BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.status != DashboardStatus.loading) {
            return createActionButton(
              onPressed: () async {
                final created = await context.push(AppRoutes.personaBuilder);
                if (created is bool && created && mounted) {
                  context.read<DashboardBloc>().add(
                    const LoadCachedDataEvent(),
                  );
                }
              },
              icon: Assets.images.chat.add.svg(),
              tooltip: 'Create Persona',
            );
          }
          return const SizedBox.shrink();
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return buildScaffoldWithSideMenu(
      body: BlocConsumer<DashboardBloc, DashboardState>(
        listener: (context, state) {
          if (state.status == DashboardStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message ?? L10n.of(context)!.anErrorOccurred,
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<DashboardBloc>().add(const RefreshDashboardEvent());
            },
            child: CustomScrollView(
              slivers: [
                // Category tabs
                SliverToBoxAdapter(
                  child: AnimatedCategoryTabsWidget(
                    categories: state.availableCategories,
                    selectedCategory: state.selectedCategory,
                    onCategorySelected: (category) {
                      context.read<DashboardBloc>().add(
                        SelectCategoryEvent(category),
                      );
                    },
                  ),
                ),

                // Content
                if (state.status == DashboardStatus.loading)
                  const SliverToBoxAdapter(child: DashboardSkeletonWidget())
                else if (state.filteredItems.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Text(
                        L10n.of(context)!.noItemsAvailable,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  )
                else
                  SliverList(
                    key: ValueKey('items_${state.selectedCategory}'),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = state.filteredItems[index];
                      final isLoading = state.loadingItemIds.contains(
                        item.id,
                      );
                      final isDeleting = state.deletingItemIds.contains(
                        item.id,
                      );
                      return AnimatedItemWidget(
                        key: ValueKey('${item.id}_${state.selectedCategory}'),
                        index: index,
                        child: SwipeableItemWidget(
                          itemId: item.id,
                          onDelete: () =>
                              _showDeleteConfirmation(context, item),
                          isDeleting: isDeleting,
                          child: DashboardItemWidget(
                            item: item,
                            isLoading: isLoading,
                          ),
                        ),
                      );
                    }, childCount: state.filteredItems.length),
                  ),

                // Add bottom padding to avoid navigation bar
                const SliverToBoxAdapter(
                  child: SafeArea(
                    minimum: EdgeInsets.only(bottom: 16),
                    child: SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, DashboardItemEntity item) {
    context.showCommonDialog(
      title: L10n.of(context)!.titleDeleteItemDialog,
      description: L10n.of(context)!.contentDeleteItemDialog(item.title),
      iconCloseWidget: const Icon(Icons.delete_outline, color: Colors.red),
      buttonCancel: L10n.of(context)!.cancel,
      buttonConfirm: L10n.of(context)!.delete,
      onCancel: () {
        // Dialog will be closed automatically by CommonDialogExtension
      },
      onConfirm: () {
        final isTone = item is ToneEntity;
        context.read<DashboardBloc>().add(
          DeleteItemEvent(itemId: item.id, isTone: isTone),
        );
      },
    );
  }
}
