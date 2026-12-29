class AppointmentEntity {
  final String? id;
  final String title;
  final String task;

  // Let's Dart build the object at compile time
  const AppointmentEntity(this.id, this.title, this.task);
}

// class AppointmentEntityWithId {
//   final String id;

//   const AppointmentEntityWithId(this.id);
// }
