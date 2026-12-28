import 'package:agenda/src/application/ports/appointment_repository.dart';
import 'package:agenda/src/domain/apointment_entity.dart';

class ScheduleAppointmentUseCase {
  final AppointmentRepository _repository;

  ScheduleAppointmentUseCase(this._repository);

  Future<AppointmentEntity> execute(String? id, String title, String task) {
    return _repository.create(AppointmentEntity(id, title, task));
  }
  Future<String> edit(String id){
    return _repository.update(AppointmentEntity(id));
  }
}
