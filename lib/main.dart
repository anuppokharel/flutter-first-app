// MaterialApp widget requires material.dart
import 'package:flutter/material.dart';

// Custom Widget Import
import 'package:first_app/gradient_container.dart';

/* main() = so called main function, void = so called no return type. {} = function body. Also, 
you don't need to call main() function as its a special function for Dart and will be called
automatically and its the "main entry point" for the Dart app */
void main() {
  // Defining a Function

  /* function -> simply instruction that can be excuted in code. runApp() "tells" flutter
  what to display on the screen. Executing ("calling") a Function. MaterialApp() ->
  Creates a "Widget", but its actually a Class constructor that returns a widget object */
  runApp(
    MaterialApp(
      home: Scaffold( // the skeleton of your app screen
        // body: GradientContainer.purple()
        body: GradientContainer(colors: [Colors.amber, Colors.white]),
      ),
    ),
  );
}


