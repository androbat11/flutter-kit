import 'package:agenda/src/application/ports/appointment_repository.dart';
import 'package:agenda/src/domain/apointment_entity.dart';

class ScheduleAppointmentUseCase {
  final AppointmentRepository _repository;

  ScheduleAppointmentUseCase(this._repository);

  Future<void> execute(String? id, String title, String task) {
    return _repository.create(AppointmentEntity(id, title, task));
  }

  Future<void> edit(String id, String title, String task) {
    return _repository.update(AppointmentEntity(id, title, task));
  }

  Future<List<AppointmentEntity>> get() {
    return _repository.get();
  }
}
