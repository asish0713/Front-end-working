import 'package:hive_flutter/hive_flutter.dart';

/// This file defines the `BaseLocalDataSource` class, an abstract class designed for interacting with a local data storage system using Hive.
/// It provides a generic interface for performing common database operations such as creating, reading, updating, and deleting data.
/// This class is intended to be extended by specific data source implementations that require local data persistence.
///
/// An abstract class that provides a base for local data sources using Hive.
/// It encapsulates the common functionality for interacting with a Hive `Box<T>`.
///
/// - `T`: The type of object stored in the Hive box.
abstract class BaseLocalDataSource<T> {
  /// Constructs a `BaseLocalDataSource` with the given Hive `box`.
  BaseLocalDataSource(this.box);

  /// The Hive box instance for storing data of type `T`.
  final Box<T> box;

  /// Retrieves all items from the box.
  ///
  /// Returns a list of all items of type `T`.
  Future<List<T>> getAll() async {
    return box.values.toList();
  }

  /// Retrieves an item by its ID (key).
  ///
  /// - `id`: The key of the item to retrieve.
  ///
  /// Returns the item if found, otherwise `null`.
  Future<T?> getById(dynamic id) async {
    return box.get(id);
  }

  /// Saves a single item to the box.
  ///
  /// - `item`: The item to save.
  Future<void> save(T item) async {
    await box.add(item);
  }

  /// Saves a list of items to the box.
  ///
  /// - `items`: The list of items to save.
  Future<void> saveAll(List<T> items) async {
    await box.addAll(items);
  }

  /// Updates an item at a specific key.
  ///
  /// - `key`: The key of the item to update.
  /// - `item`: The new item to store.
  Future<void> update(dynamic key, T item) async {
    await box.put(key, item);
  }

  /// Deletes an item by its ID (key).
  ///
  /// - `id`: The key of the item to delete.
  Future<void> delete(dynamic id) async {
    await box.delete(id);
  }

  /// Clears all items from the box.
  Future<void> clear() async {
    await box.clear();
  }

  /// Checks if the box is empty.
  ///
  /// Returns `true` if the box is empty, otherwise `false`.
  bool get isEmpty => box.isEmpty;

  /// Gets the number of items in the box.
  ///
  /// Returns the total number of items.
  int get length => box.length;

  /// Gets all keys from the box.
  ///
  /// Returns a list of all keys.
  List<dynamic> get keys => box.keys.toList();

  /// Checks if a key exists in the box.
  ///
  /// - `key`: The key to check.
  ///
  /// Returns `true` if the key exists, otherwise `false`.
  bool containsKey(dynamic key) => box.containsKey(key);

  /// Gets the number of items in the box.
  ///
  /// This is an alias for `length`.
  int get count => box.length;
}
