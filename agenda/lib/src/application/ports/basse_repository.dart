abstract interface class BaseRepository<T, Id> {
  Future<T> create(T item);
  Future<List<T>> getAll();
  Future<T> get(Id item);
  Future<T> update(Id id, T data);
  Future<void> delete(Id id);
}

