import 'package:agenda/src/application/ports/appointment_repository.dart';
import 'package:agenda/src/domain/apointment_entity.dart';

class AppointmentStorageRepository implements AppointmentRepository {
  final List<AppointmentEntity> _appointments = [];
  int _lastIdentifier = 0;

  @override
  Future<AppointmentEntity> create(AppointmentEntity appointment) async {
    String identifier = '${++_lastIdentifier}';

    AppointmentEntity savedAppointment = AppointmentEntity(
      appointment.id,
      appointment.title,
      appointment.task,
    );

    _appointments.add(savedAppointment);
    return savedAppointment;
  }
}
