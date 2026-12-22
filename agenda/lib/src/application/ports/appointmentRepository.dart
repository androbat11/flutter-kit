import 'package:agenda/src/domain/appointmentEntity.dart';

abstract class AppointmentRepository {
  Future<void> save(AppointmentEntity appointment);
  Future<List<AppointmentEntity>> getAppointments(int id);
}
