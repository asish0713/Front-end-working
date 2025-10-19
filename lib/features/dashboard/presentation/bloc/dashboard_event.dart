part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends BaseEvent {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class FetchDashboardDataEvent extends DashboardEvent {
  final String? initialCategory;

  const FetchDashboardDataEvent({this.initialCategory});

  @override
  List<Object?> get props => [initialCategory];
}

class LoadCachedDataEvent extends DashboardEvent {
  const LoadCachedDataEvent();
}

class SelectCategoryEvent extends DashboardEvent {
  final String category;

  const SelectCategoryEvent(this.category);

  @override
  List<Object?> get props => [category];
}

class ToggleItemEvent extends DashboardEvent {
  final String itemId;
  final bool isEnabled;
  final bool isTone; // true for tone, false for persona

  const ToggleItemEvent({
    required this.itemId,
    required this.isEnabled,
    required this.isTone,
  });

  @override
  List<Object> get props => [itemId, isEnabled, isTone];
}

/// Event for debounced API call (after optimistic update)
class ToggleItemApiEvent extends DashboardEvent {
  final String itemId;
  final bool isEnabled;
  final bool isTone;

  const ToggleItemApiEvent({
    required this.itemId,
    required this.isEnabled,
    required this.isTone,
  });

  @override
  List<Object> get props => [itemId, isEnabled, isTone];
}

class DeleteItemEvent extends DashboardEvent {
  final String itemId;
  final bool isTone;

  const DeleteItemEvent({required this.itemId, required this.isTone});

  @override
  List<Object> get props => [itemId, isTone];
}

class RefreshDashboardEvent extends DashboardEvent {
  const RefreshDashboardEvent();
}
