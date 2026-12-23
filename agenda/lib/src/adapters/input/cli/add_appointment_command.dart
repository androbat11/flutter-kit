import 'package:agenda/src/application/use_cases/appointment_use_case.dart';
import 'package:args/command_runner.dart';

class AppointmentCommand extends Command<void> {
  final ScheduleAppointmentUseCase _schedule;

  AppointmentCommand(this._schedule) {
    argParser.addOption('title', help: 'Appointment title');
    argParser.addOption('task', help: 'Define the task');
  }

  /// The word typed in the terminal
  @override
  String get name => 'add';

  @override
  String get description => 'Schedule new appointment';

  @override
  Future<void> run() async {
    final title = argResults!.option('title');
    final task = argResults!.option('task');

    // validate later with some kind of mapper
    if (title == null || task == null) {
      usageException('Both --title and --task are needed');
    }

    final saved = await _schedule.execute(null, title, task);
    print('id: ${saved.id}\n title: ${saved.title}');
  }
}
