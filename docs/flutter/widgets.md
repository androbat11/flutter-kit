## Flutter widgets
* Flutter is built under composable widgets.
* Widget: An immutable description of part of the user interface. Text, buttons, padding and layouts (`Row`, `Column`) are all widgets. You build a UI by combining small widgets into bigger ones.
* Widget tree: The hierarchy formed by nesting widgets inside each other. Each widget has one parent (except the root) and can have zero, one (`child`) or many (`children`) widgets below it.

```dart
MaterialApp(
  home: Scaffold(
    body: Center(
      child: Text('Hello'),
    ),
  ),
)
```

```
MaterialApp          (root of this example)
└── Scaffold
    └── Center
        └── Text     (leaf: no children)
```

## StatelessWidget
* Does not have any internal stateful change.
* Widgets are inmutable. Its properties never change.
* Every widget class requires a build method -> must return another wildget. This method is responsable for verifying what that part of the UI might look like, and we do that in terms of more widgets.

## Most command widgets
* Container: is a wedget that wraps several core styling widgets such as:
    * Center
    * Text
    * Padding
    * ColoredBox
    * SizedBox
    * DecoratedBox

## Layout widgets with flutter
* Scaffold: Mobile apps often have a little bar.  is a convenience widget that provides a Material-style page layout, making it simple to add an app bar, drawer, navigation bar, and more to a page of your app.
* AppBar: just the usual app bar.
* Column
* Row
* Align: This positions title to the left, which would be centered by default.