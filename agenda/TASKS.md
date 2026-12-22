# Agenda CLI: Hexagonal Architecture tasks

**Scope:** the agenda manages **appointments** only.

Build from the inside out: **domain → ports → use cases → adapters**.

## Dependency rule

| A file in… | May import… |
|---|---|
| `lib/src/domain/` | only other `domain/` files and `dart:core` |
| `lib/src/application/` | `domain/` and `application/` |
| `lib/src/adapters/` | `application/`, `domain/`, `dart:io`, external packages |
| `bin/agenda.dart` | everything (composition root) |

Check the `import` lines against this table before each commit.

---

## Phase 0: Define and clean up

- [x] **Task 1: Define the `Appointment` on paper (no code)**
  - List its fields and the rule for each, or "none". A starting point to adjust:
    - `id`: unique, generated
    - `title`: required, not blank, max length?
    - `start` / `end`: `end` must be after `start`
    - `location`: optional?
    - `notes`: optional, free text
  - List the actions the user can take, e.g. add, list (all / by day), reschedule, delete.
  - Decide: may two appointments **overlap**? If not, that rule needs the repository, so it belongs
    in the *add* and *reschedule* use cases, not in the entity.
  - **Done when:** you have the final field list, rules and actions written down.

- [ ] **Task 2: Clean the template**
  - Empty or delete the sample code in `lib/agenda.dart` and `test/agenda_test.dart`.
  - Name domain files in snake_case, one concept per file: `appointment.dart`, not `agendaEntity.dart`
    (the `file_names` lint expects `lowercase_with_underscores`).
  - **Done when:** `dart analyze` is clean and no sample code remains.

## Phase 1: Domain (`lib/src/domain/`)

- [ ] **Task 3: Domain errors**
  - A `sealed class` for domain errors, plus one subclass per failure from task 1
    (e.g. `EmptyTitle`, `InvalidTimeRange`, `AppointmentNotFound`, `OverlappingAppointment`).
  - **Done when:** it compiles and every rule from task 1 has a matching error.

- [ ] **Task 4: First value object, `AppointmentTitle`**
  - `final` field, validation in the constructor (throws a domain error), `==`/`hashCode` overridden.
  - Tests in `test/domain/`: valid input works, blank input throws, equal values are `==`.
  - **Done when:** `dart test` passes.

- [ ] **Task 5: `TimeSlot` value object (start + end)**
  - Start and end only make sense together, so they form one value object.
  - Validation: `end` after `start`.
  - Useful behaviour to add here: `duration`, and `overlaps(other)` (the overlap rule uses it).
  - Repeat for any other field with rules from task 1 (e.g. `Location`).
  - **Done when:** every value object has passing tests, including edge cases
    (end == start, slots that only touch at the edges).

- [ ] **Task 6: The `Appointment` entity**
  - Built from the value objects, plus an `id`.
  - "Editing" = a method that returns a new instance, e.g. `reschedule(newSlot)` or `rename(newTitle)`.
  - Equality is **by id only**.
  - **Done when:** tests show that same id means equal and that `reschedule` returns a changed copy.

> ✅ **Checkpoint:** `grep -r "import" lib/src/domain/` shows only other domain files.

## Phase 2: Ports (`lib/src/application/ports/`)

- [ ] **Task 7: Out ports** (`ports/out/`)
  - `abstract interface class AppointmentRepository` with async methods:
    save, find by id, list all, delete. Optionally list by date range.
  - Optional: an `IdGenerator` port, and a `Clock` port (for rules like "no appointments in the past"
    and for deterministic tests).
  - **Done when:** it compiles (it's only a contract, so there's nothing to test).

- [ ] **Task 8: In ports, the use cases you offer** (`ports/in/`)
  - One `abstract interface class` per action from task 1
    (`ScheduleAppointment`, `ListAppointments`, `RescheduleAppointment`, `CancelAppointment`, …).
  - Decide each one's input (raw strings / `DateTime`s) and output (entity, list, or nothing).
  - **Done when:** it compiles.

## Phase 3: Make it work without a UI

- [ ] **Task 9: In-memory repository** (`lib/src/adapters/out/persistence/`)
  - Implement `AppointmentRepository` with a `Map<id, Appointment>`.
  - **Done when:** a test saves an appointment and finds it again.

- [ ] **Task 10: Use case implementations** (`lib/src/application/use_cases/`)
  - Implement each in-port. Each one receives the repository (and other out-ports) through its constructor.
  - The use case builds value objects from raw input, so validation stays in the domain.
  - The overlap check (if you chose it) lives here: load existing appointments, use `TimeSlot.overlaps`.
  - **Done when:** tests in `test/application/` wire each use case to the in-memory repository and pass,
    including invalid input and an overlapping appointment.

> ✅ **Checkpoint:** the whole agenda works and is tested, with no CLI.

## Phase 4: CLI adapter (`lib/src/adapters/in/cli/`)

- [ ] **Task 11: First command**
  - A `Command` subclass (package `args`) for **list**. It receives `ListAppointments` through its constructor,
    calls it and prints the results.

- [ ] **Task 12: Composition root** (`bin/agenda.dart`)
  - Create the in-memory repository, then the use cases, then a `CommandRunner` with your command, and run it with `args`.
  - **Done when:** `dart run bin/agenda.dart list` works and `--help` shows the command.

- [ ] **Task 13: Remaining commands + error handling**
  - Add `add`, `reschedule` and `cancel` commands.
  - Parsing date/time text into `DateTime` is the CLI adapter's job; the use case receives `DateTime`s.
  - Catch `UsageException` and domain errors in one place and print friendly messages
    (a `switch` over the sealed error class catches any you miss).

> ⚠️ Data is lost when the program exits: the in-memory repository dies with the process. Task 14 fixes that.

## Phase 5: The payoff

- [ ] **Task 14: JSON file repository** (`lib/src/adapters/out/persistence/`)
  - Implement `AppointmentRepository` again with `dart:io` and `dart:convert`.
    JSON conversion (including `DateTime` ↔ ISO-8601 text) lives **here**, not on `Appointment`.
  - Switch to it in `bin/agenda.dart` by changing one line.
  - **Done when:** appointments survive between runs **and** `domain/` and `application/` were not touched.
    If you had to touch them, write down why; that's the lesson.
