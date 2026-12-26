import 'package:agenda/src/adapters/input/cli/agenda_command.dart';
import 'package:agenda/src/application/use_cases/appointment_use_case.dart';
import 'package:args/command_runner.dart';

class AppointmentCommand extends AgendaCommand {
  final ScheduleAppointmentUseCase _schedule;

  AppointmentCommand(this._schedule);

  /// The word typed in the terminal
  @override
  String get name => 'add';

  @override
  String get description => 'Schedule new appointment';

  @override
  Map<String, String> get requiredOptions => const {
    'title': 'Appointment title',
    'task': 'Define appointment task',
  };

  @override
  Future<void> run() async {
    final title = readRequired('title');
    final task = readRequired('task');

    final savedAppointment = await _schedule.execute(null, title, task);
    print('id: ${savedAppointment.id}\n title: ${savedAppointment.title}');
  }
}
