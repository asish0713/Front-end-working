part of 'dashboard_bloc.dart';

enum DashboardStatus { initial, loading, success, failure }

abstract class DashboardState extends BaseState {
  final List<ToneEntity> tones;
  final List<PersonaEntity> personas;
  final String selectedCategory;
  final List<String> categories;
  final DashboardStatus status;
  final String? message;
  final List<String> loadingItemIds;
  final List<String> deletingItemIds;

  const DashboardState({
    required this.tones,
    required this.personas,
    required this.selectedCategory,
    required this.categories,
    required this.status,
    this.message,
    this.loadingItemIds = const [],
    this.deletingItemIds = const [],
  });

  @override
  List<Object?> get props => [
    tones,
    personas,
    selectedCategory,
    categories,
    status,
    message,
    loadingItemIds,
    deletingItemIds,
  ];

  // Get filtered items based on selected category
  List<DashboardItemEntity> get filteredItems {
    final allItems = <DashboardItemEntity>[...personas];

    if (selectedCategory == DashboardCategory.all.value) {
      return allItems
          .where(
            (item) =>
                !item.isDeleted &&
                item.category.toLowerCase() != DashboardCategory.other.value,
          )
          .toList()
        ..sort((a, b) {
          // Sort by updatedAt first, then by createdAt if updatedAt is same
          final updatedComparison = b.updatedAt.compareTo(a.updatedAt);
          if (updatedComparison != 0) {
            return updatedComparison; // Descending order (newest first)
          }
          return b.createdAt.compareTo(a.createdAt); // Fallback to createdAt
        });
    }

    return allItems
        .where(
          (item) =>
              item.category == selectedCategory &&
              !item.isDeleted &&
              item.category.toLowerCase() != DashboardCategory.other.value,
        )
        .toList()
      ..sort((a, b) {
        // Sort by updatedAt first, then by createdAt if updatedAt is same
        final updatedComparison = b.updatedAt.compareTo(a.updatedAt);
        if (updatedComparison != 0) {
          return updatedComparison; // Descending order (newest first)
        }
        return b.createdAt.compareTo(a.createdAt); // Fallback to createdAt
      });
  }

  // Get available categories from cached categories (not from current items)
  List<String> get availableCategories {
    print('Dashboard State - categories field: $categories');
    print('Dashboard State - categories.isNotEmpty: ${categories.isNotEmpty}');

    // Use cached categories instead of calculating from current items
    // This ensures categories persist even when all items in a category are deleted
    if (categories.isNotEmpty) {
      final categorySet = <String>{DashboardCategory.all.value};

      // Filter out 'other' category
      final filteredCategories = categories.where(
        (category) => category.toLowerCase() != DashboardCategory.other.value,
      );

      categorySet.addAll(filteredCategories);
      final result = categorySet.toList()..sort();
      print('Dashboard State - using cached categories: $result');
      return result;
    }

    // Fallback: if no cached categories, calculate from current items
    print('Dashboard State - using fallback logic');
    final allItems = <DashboardItemEntity>[...tones, ...personas];
    print('Dashboard State - allItems count: ${allItems.length}');
    final categorySet = <String>{DashboardCategory.all.value};

    for (final item in allItems) {
      if (item.isEnabled &&
          !item.isDeleted &&
          item.category.toLowerCase() != DashboardCategory.other.value) {
        categorySet.add(item.category);
        print('Dashboard State - added category from item: ${item.category}');
      }
    }

    final fallbackResult = categorySet.toList()..sort();
    print('Dashboard State - fallback result: $fallbackResult');
    return fallbackResult;
  }
}

class DashboardInitial extends DashboardState {
  DashboardInitial()
    : super(
        tones: const [],
        personas: const [],
        selectedCategory: DashboardConstants.defaultSelectedCategory,
        categories: DashboardConstants.defaultCategories,
        status: DashboardStatus.initial,
      );
}

class DashboardLoading extends DashboardState {
  const DashboardLoading({
    required super.tones,
    required super.personas,
    required super.selectedCategory,
    required super.categories,
    super.loadingItemIds,
    super.deletingItemIds,
  }) : super(status: DashboardStatus.loading);
}

class DashboardLoaded extends DashboardState {
  const DashboardLoaded({
    required super.tones,
    required super.personas,
    required super.selectedCategory,
    required super.categories,
    super.message,
    super.loadingItemIds,
    super.deletingItemIds,
  }) : super(status: DashboardStatus.success);

  DashboardState copyWith({
    List<ToneEntity>? tones,
    List<PersonaEntity>? personas,
    String? selectedCategory,
    List<String>? categories,
    DashboardStatus? status,
    String? message,
    List<String>? loadingItemIds,
    List<String>? deletingItemIds,
  }) {
    if (status == DashboardStatus.loading) {
      return DashboardLoading(
        tones: tones ?? this.tones,
        personas: personas ?? this.personas,
        selectedCategory: selectedCategory ?? this.selectedCategory,
        categories: categories ?? this.categories,
      );
    } else if (status == DashboardStatus.failure) {
      return DashboardError(
        tones: tones ?? this.tones,
        personas: personas ?? this.personas,
        selectedCategory: selectedCategory ?? this.selectedCategory,
        categories: categories ?? this.categories,
        message: message ?? this.message ?? 'An error occurred',
      );
    } else {
      return DashboardLoaded(
        tones: tones ?? this.tones,
        personas: personas ?? this.personas,
        selectedCategory: selectedCategory ?? this.selectedCategory,
        categories: categories ?? this.categories,
        message: message ?? this.message,
        loadingItemIds: loadingItemIds ?? this.loadingItemIds,
        deletingItemIds: deletingItemIds ?? this.deletingItemIds,
      );
    }
  }
}

class DashboardError extends DashboardState {
  const DashboardError({
    required super.tones,
    required super.personas,
    required super.selectedCategory,
    required super.categories,
    required super.message,
    super.loadingItemIds,
    super.deletingItemIds,
  }) : super(status: DashboardStatus.failure);
}
