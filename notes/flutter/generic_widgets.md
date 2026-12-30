## Generic widgets

* A reusable widget is one you can use in many places by passing it different values.
* A generic widget is a class with a type parameter, like `<T>`. It works with different data *types*, not just different values.
* Most reusable widgets don't need generics. Normal constructor parameters are enough.

## Reusable widget without generics
* The text is always a `String` and the color is always a `Color`. Only the values change, so there is no need for `<T>`.

```dart
class ColoredTextSection extends StatelessWidget {
  final String text;
  final Color color;

  const ColoredTextSection({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Text(text),
    );
  }
}
```

```dart
ColoredTextSection(text: 'Hello', color: Colors.red),
ColoredTextSection(text: 'World', color: Colors.green),
```

* To accept any widget instead of only text, replace `String text` with `Widget child`.

## Generic widget with `<T>`
* `T` is a placeholder for a type that is chosen when the widget is used.
* The widget doesn't know how to display a `T`, so the caller passes a `builder` function that turns the value into a widget.
* `color` is always a `Color`, so it stays a normal field.

```dart
class ColoredSection<T> extends StatelessWidget {
  final T value;
  final Color color;
  final Widget Function(T value) builder;

  const ColoredSection({
    super.key,
    required this.value,
    required this.color,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: builder(value),
    );
  }
}
```

```dart
ColoredSection<int>(
  value: 42,
  color: Colors.blue,
  builder: (n) => Text('Count: $n'),
)
```

* Dart can usually infer `T` from `value`, so `ColoredSection(value: 42, ...)` also works.
* Flutter has generic widgets too: `DropdownButton<T>`, `Radio<T>` and `FutureBuilder<T>`.

## Common mistake: naming type parameters after real classes

```dart
// Wrong
class ColoredTextSection<Text, Color> extends StatelessWidget {
  final Text _text;
  final Color _color;
  // ...
}
```

* `<Text, Color>` does not refer to Flutter's `Text` and `Color`. It declares two new type parameters that hide the real classes.
* Inside the class, `_text` could be any type, so Dart won't accept it as a `Widget` for `child`. The same happens with `_color`.
* Use names like `T` for type parameters to avoid this.

## Which one to use
* Ask: "Does the *type* of the data change, or only its value?"
  * Only the value: use normal parameters.
  * The type: use `<T>`.

### Study questions
1. Why does `ColoredSection<T>` need a `builder`, while `ColoredTextSection` doesn't?
2. Why is `color` not a type parameter?
3. What would you lose if `value` were `dynamic` instead of `T`?
