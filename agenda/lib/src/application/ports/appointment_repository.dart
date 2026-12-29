import 'package:agenda/src/domain/apointment_entity.dart';

abstract interface class AppointmentRepository {
  // Let's think later on an object to return for create / update
  // when the return is supposed to be void.
  Future<void> create(AppointmentEntity appointment);
  Future<void> update(AppointmentEntity appointment);
  Future<List<AppointmentEntity>> get();
}
