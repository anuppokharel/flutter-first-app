import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  /* this.text first of all looks for a variable which is text we set to String below this code and connects
  to the parameter and the argument value that is recieved below gets assigned in text. In short basically it
  maps the argument to the variable we set here in this class i.e. String text; */
  const StyledText(this.text, {super.key});

  // Class variable, so called property to this class 
  final String text;

  @override
  Widget build(context) {
    return Text(
          text,
          /* const cause we know its value isn't gonna change and its hard coded and therefore we it can be save
          to memory so we can use it later */
          style: const TextStyle(color: Colors.white, fontSize: 45),
        );
  }
}