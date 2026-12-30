import 'package:agenda/src/application/ports/appointment_repository.dart';
import 'package:agenda/src/domain/apointment_entity.dart';

class AppointmentStorageRepository implements AppointmentRepository {
  final List<AppointmentEntity> _appointments = [];
  int _lastIdentifier = 0;

  @override
  Future<void> create(AppointmentEntity appointment) async {
    String identifier = '${++_lastIdentifier}';

    AppointmentEntity savedAppointment = AppointmentEntity(
      appointment.id,
      appointment.title,
      appointment.task,
    );

    // We're going to define something to return
    _appointments.add(savedAppointment);
  }

  @override
  Future<void> update(AppointmentEntity appointment) async {
    final appointmentIndex = _appointments.indexWhere(
      (appointmentValue) => appointmentValue.id == appointment.id,
    );

    if (appointmentIndex == -1)
      throw StateError('Appointment $appointmentIndex not found');

    // _appointments[appointmentId].title = title;
    // _appointments[appointmentId].task = task;
    // var updatedAppointment = AppointmentEntity(appointmentId, title, task);
    _appointments[appointmentIndex] = appointment;
  }

  Future<void> get() async {
    _appointments.forEach((appointment) => print("$appointment"));
  }
}