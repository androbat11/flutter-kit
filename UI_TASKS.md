# Flutter UI practice tasks

**Scope:** drawing things on the screen, buttons, and reacting to the user. No backend, no saved data.

**How to use this file**

- Do the tasks in order: each one adds one or two new ideas.
- Each task names the **widgets to look up**, not the code. Try first, then check the docs.
- Tick the box when the "Done when" is true, and answer the 🤔 question in your own words
  (`docs/flutter/widgets.md` is a good place for the answers).

**Where the code goes:** one new project, `ui_lab/`, with one file per task:

```
ui_lab/lib/
├── main.dart               runs the app; `home:` points at the current task
└── tasks/
    ├── task_01_hello.dart  one screen widget per file
    ├── task_02_text.dart
    └── ...
```

> ⚠️ **Imports:** newer Flutter docs use `package:material_ui/material_ui.dart`. Your version (3.47)
> creates projects with `package:flutter/material.dart`. Keep that one here; the widgets in these
> tasks have the same names in both.

---

## Phase 0: Set up

- [ ] **Task 0: Create the project**
  - From the repo root: `flutter create ui_lab --empty`, then `cd ui_lab` and
    `flutter run -d chrome` (or `-d linux`).
  - Change the text in `main.dart`, save, and press `r` in the terminal (hot reload).
  - **Done when:** you see your own text without having stopped the app.
  - Docs: [Hot reload](https://docs.flutter.dev/tools/hot-reload)

## Phase 1: Put things on the screen

- [ ] **Task 1: Your first screen**
  - Create `HelloScreen`, a `StatelessWidget` in its own file: a title bar and a centered greeting.
  - Point `home:` in `main.dart` at it.
  - **Look up:** `Scaffold`, `AppBar`, `Center`, `Text`
  - **Done when:** the title bar and greeting show, and `main.dart` only starts the app.
  - 🤔 Draw the widget tree of your screen. Which widgets have a `child`, and which have none?

- [ ] **Task 2: Style text and icons**
  - Show a big bold title, a grey subtitle and a colored icon, one under the other.
  - **Look up:** `Column`, `TextStyle`, `Icon`, `SizedBox`
  - **Done when:** the three look clearly different and have space between them.
  - 🤔 `Column` also has a `spacing` property. When would you use it instead of `SizedBox`?

- [ ] **Task 3: Boxes**
  - Draw a 150×150 box with a background color, rounded corners, a border and centered text.
  - **Look up:** `Container`, `BoxDecoration`, `BorderRadius`, `EdgeInsets`
  - **Done when:** you can change `padding` and `margin` and predict what will move.
  - 🤔 What happens if you set `color` on both the `Container` and its `BoxDecoration`? Try it and read the error.

## Phase 2: Arrange things

- [ ] **Task 4: Rows and columns**
  - Build this with colored boxes:

    ```
    ┌──────────────────────┐
    │ [A]     [B]     [C]  │   evenly spaced
    │                      │
    │ [      D      ][ E ] │   D is twice as wide as E and they fill the row
    └──────────────────────┘
    ```

  - **Look up:** `Row`, `mainAxisAlignment`, `crossAxisAlignment`, `Expanded` and its `flex`
  - **Done when:** it still looks right when you resize the window.
  - 🤔 What is the main axis of a `Row`? And of a `Column`?
  - Docs: [Layouts](https://docs.flutter.dev/ui/layout)

- [ ] **Task 5: Break it, then fix it**
  - Put an icon and a very long sentence in a `Row`, then make the window narrow.
  - **Done when:** you have seen the yellow and black overflow stripes, and fixed them so the text wraps.
  - 🤔 Why couldn't the `Text` work out by itself that it had to wrap?
  - Docs: [Understanding constraints](https://docs.flutter.dev/ui/layout/constraints)

- [ ] **Task 6: Profile card** (mini project)

    ```
    ┌───────────────────────────┐
    │  (○)   Your name          │
    │        Flutter learner    │
    │ ───────────────────────── │
    │   12       34       56    │
    │  Posts   Friends   Likes  │
    └───────────────────────────┘
    ```

  - **Look up:** `Card`, `CircleAvatar`, `Divider`
  - Make "number + label" your own widget, `StatItem`, which receives both through its constructor.
  - **Done when:** the card matches the sketch and `StatItem` is written once and used three times.
  - 🤔 How did you decide what deserved its own widget?

> ✅ **Checkpoint:** you can look at a simple static screen and sketch its widget tree.

## Phase 3: Buttons and state

- [ ] **Task 7: Meet the buttons**
  - Show five buttons: filled, outlined, text-only, icon-only and floating. Each prints a different message.
  - Add a sixth that is disabled.
  - **Look up:** `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton`, `FloatingActionButton`, `debugPrint`
  - **Done when:** each press shows its message in the terminal and the sixth can't be pressed.
  - 🤔 There is no `disabled` property. What makes a button disabled?
  - Docs: [Material widgets](https://docs.flutter.dev/ui/widgets/material)

- [ ] **Task 8: Counter**
  - A number with `-`, `+` and `Reset` buttons.
  - First try it with a `StatelessWidget` and watch what happens. Then make it work.
  - **Look up:** `StatefulWidget`, `State`, `setState`
  - **Done when:** the number changes, never goes below 0, and `-` is disabled at 0.
  - 🤔 In the first version, did the variable change? Then why didn't the screen?
  - Docs: [Interactivity](https://docs.flutter.dev/ui/interactivity)

- [ ] **Task 9: Color box**
  - A large box, and three buttons that change its color. The selected color's button looks different.
  - Add a switch that shows or hides the box.
  - **Look up:** `SwitchListTile`, `if` inside a `children` list
  - **Done when:** the box always matches the buttons and the switch.
  - 🤔 What is the smallest set of variables that describes this screen?

- [ ] **Task 10: Send events up**
  - Move the counter's `-`, number and `+` into a reusable `QuantityPicker` widget.
  - The screen shows two pickers (apples and oranges) and the **total** of both.
  - **Look up:** callbacks, i.e. a `final ValueChanged<int> onChanged` field
  - **Done when:** pressing either picker updates the total.
  - 🤔 Who should own the numbers: the pickers or the screen? What breaks with the other choice?

> ✅ **Checkpoint:** you can explain the loop *tap → callback → `setState` → `build` → new screen*.
> The `GuessInput(onSubmitGuess: ...)` widget in `birdle` uses the same callback idea.

## Phase 4: Input, lists and screens

- [ ] **Task 11: Live greeting**
  - A text field. As you type, the text below shows `Hello, <name>!`, or `Hello, stranger!` when empty.
  - Add a `Clear` button.
  - **Look up:** `TextField`, `InputDecoration`, `TextEditingController`, `dispose`
  - **Done when:** it updates on each key, and `Clear` resets both the field and the greeting.
  - 🤔 Why does the controller live in the `State` and not inside `build`?
  - Docs: [Text field changes](https://docs.flutter.dev/cookbook/forms/text-field-changes)

- [ ] **Task 12: A scrolling list**
  - Show 50 items, each with an icon, a title and a subtitle. Tapping one shows a short message at the bottom.
  - **Look up:** `ListView.builder`, `ListTile`, `ScaffoldMessenger`, `SnackBar`
  - **Done when:** it scrolls, and the message names the item you tapped.
  - 🤔 Put a `debugPrint` in `itemBuilder`. When are items built? What does that save?
  - Docs: [Long lists](https://docs.flutter.dev/cookbook/lists/long-lists)

- [ ] **Task 13: Two screens**
  - Tapping a list item opens a detail screen that receives that item. A "Favorite" button there goes back
    and tells the list, which then shows a star on it.
  - **Look up:** `Navigator.push`, `Navigator.pop`, `MaterialPageRoute`
  - **Done when:** the star appears only on items you marked as favorite.
  - 🤔 What does `push` return, and why do you need `await` to use it?
  - Docs: [Navigation](https://docs.flutter.dev/cookbook/navigation/navigation-basics),
    [Returning data](https://docs.flutter.dev/cookbook/navigation/returning-data)

## Phase 5: Put it together

- [ ] **Task 14: Shopping list**
  - Combine what you know, with no new widgets listed. The user can:
    - add an item by typing it (blank items are rejected with a message)
    - mark an item as bought (it looks crossed out)
    - delete an item
    - see "3 of 5 bought" at the top, and a friendly message when the list is empty
  - Before coding, sketch the screen, list the widgets, and list the state variables.
  - **Done when:** everything above works and `flutter analyze` is clean.

- [ ] **Task 15: Lab menu**
  - Replace `home:` with a menu that lists every task and opens its screen.
  - Give the whole app one color scheme, plus a dark mode switch.
  - **Look up:** `ThemeData`, `ColorScheme.fromSeed`, `themeMode`
  - **Done when:** you can open all your tasks from one app, in light and dark.
  - 🤔 Which of your screens looked wrong in dark mode, and why?
  - Docs: [Themes](https://docs.flutter.dev/cookbook/design/themes)

> 🎉 **Next:** return to `birdle` and finish `GuessInput`. You will have practiced its main parts: text field, controller and callback.
