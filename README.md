# Task Scheduler CLI (Dart)

A simple but powerful **command-line Task Scheduler** built in **Dart**.
This project demonstrates **asynchronous programming** using `Future.delayed`, letting you schedule tasks with delays without blocking the main loop.

---

## Project Structure

```
task_scheduler/
│
└── bin/
    └── task_scheduler.dart   // Main entry point
```

---

##  Features

* Schedle tasks asynchronously with a delay in seconds
* Non-blocking execution – tasks run while new ones can still be added
* CLI interaction with `stdin` for task creation
* Displays task completion messages when tasks finish

---

##  Example Run

```
Task Scheduler CLI
Type 'exit' to quit.

Enter task name (or 'exit'): Homework
Enter delay in seconds: 5
Task 'Homework' scheduled in 5 seconds.

Enter task name (or 'exit'): Call Mom
Enter delay in seconds: 2
Task 'Call Mom' scheduled in 2 seconds.

Enter task name (or 'exit'): exit

All tasks scheduled. Waiting for them to complete...

>>> Task Completed: Call Mom (after 2 seconds)
>>> Task Completed: Homework (after 5 seconds)
```

---

##  Concepts Practice

* **Async Programming** wih `Future.delayed`
* **CLI Interaction** via `stdin`
* **Task Scheduling** without blocking execution
* **Callbacks** triggered after delays

---

## How to Run

1. Install [Dart](https://dart.dev/get-dart)
2. Clone this repo
3. Run the CLI:

```bash
dart run bin/task_scheduler.dart
```
