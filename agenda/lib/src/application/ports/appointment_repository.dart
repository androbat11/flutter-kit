import 'package:agenda/src/domain/apointment_entity.dart';

abstract interface class AppointmentRepository {
  Future<AppointmentEntity> create(AppointmentEntity appointment);
  Future<AppointmentEntity> update(AppointmentEntity items);
}
