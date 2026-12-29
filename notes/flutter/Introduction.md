## Introduction

## Starting up a project
* Run `flutter create app_name`
* Make sure you can run it as `VSCode manu: Debug > Start Debugging.`

## main.dart
* main.dart is the entry point to any flutter app.
* runApp() is the flutter method that kicks off our high level widget. Basically takes whatever you take and display it on the screen.

## MaterialApp
* MaterialApp is not a screen. It is the app-wide setup (theme, navigation, title, language) wrapped around all the screens.
* `home` is the first screen the app shows, like the home page of a website.
* MaterialApp creates a Navigator, which manages a stack of screens. `home` is the bottom of that stack: new screens are pushed on top of it, and popping them brings you back to it.
* `home` is a shortcut for the route named `/`, so you can't set `home` and also define `/` in `routes`.
* Anything specific to one screen (app bar, body) goes in that screen's Scaffold, not in MaterialApp.

```dart
MaterialApp(        // app-wide setup
  home: Scaffold()  // the first screen
)
```

### Study questions
1. Why is the parameter called `home` and not `child`, like in `Center` or `Padding`?
2. If you open an article screen from `home` and then go back, what does the Navigator's stack look like at each step?
3. What changes on screen if you use `home: Text('Hi')` instead of `home: Scaffold(body: Text('Hi'))`, and what does that tell you about the job of each widget?

## Scaffold
* Scaffold is the wrapper for the contents of one screen. An app usually has one MaterialApp and one Scaffold per screen.
* It has named slots, all optional. You say what goes in each slot, and Scaffold handles where it goes:
  * `appBar`: bar at the top
  * `body`: main content
  * `floatingActionButton`: round button, bottom right by default
  * `bottomNavigationBar`: bar at the bottom
  * `drawer`: panel that slides in from the side
* It also paints the screen's background from the theme, gives text a proper default style, and shrinks the `body` when the keyboard opens.
* To decide where something goes, ask: "Should this stay the same when I move to another screen?" If yes, it probably belongs in MaterialApp (theme, language). If no, it belongs in that screen's Scaffold (app bar title, body).

```dart
Scaffold(
  appBar: AppBar(title: Text('Wikipedia')),
  body: Center(child: Text('Hello World!')),
)
```
