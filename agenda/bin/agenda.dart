import 'package:agenda/src/adapters/input/cli/add_appointment_command.dart';
import 'package:agenda/src/adapters/output/persistence/appointment_storage.dart';
import 'package:agenda/src/application/use_cases/appointment_use_case.dart';
import 'package:args/command_runner.dart';

Future<void> main(List<String> args) async {
  final repository = AppointmentStorageRepository();
  final schedule = ScheduleAppointmentUseCase(repository);

  final runner = CommandRunner<void>('agenda', 'manage apointments');
  runner.addCommand(AppointmentCommand(schedule));

  await runner.run(args);
}
