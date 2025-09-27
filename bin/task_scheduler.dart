import 'dart:async';
import 'dart:io';

class Task {
  String name;
  int delaySeconds;

  Task(this.name, this.delaySeconds);
}

void main() async {
  print("Task Scheduler CLI");
  print("Type 'exit' to quit.");

  List<Task> tasks = [];

  while (true) {
    stdout.write("\nEnter task name (or 'exit'): ");
    String? taskName = stdin.readLineSync();
    if (taskName == null || taskName.toLowerCase() == 'exit') break;

    stdout.write("Enter delay in seconds: ");
    int delay = int.parse(stdin.readLineSync()!);

    tasks.add(Task(taskName, delay));
    scheduleTask(taskName, delay);
    print("Task '$taskName' scheduled in $delay seconds.");
  }

  print("\nAll tasks scheduled. Waiting for them to complete...\n");

  // Wait for all scheduled tasks to complete
  await Future.delayed(Duration(seconds: 1)); // allow initial tasks to schedule
}

void scheduleTask(String name, int delaySeconds) {
  Future.delayed(Duration(seconds: delaySeconds), () {
    print(">>> Task Completed: $name (after $delaySeconds seconds)");
  });
}
