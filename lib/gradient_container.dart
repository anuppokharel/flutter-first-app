// StatelessWidget class requires material.dart
import 'package:flutter/material.dart';

// Custom widget import
import 'package:first_app/styled_text.dart';

/* Sometimes value gets reassigned and is more bug prone approach

var startAlignment = Alignment.topLeft;
var endAlignment = Alignment.bottomRight; 
*/

// Good practise to be as restrictive as possible to avoids bugs, const means this value not dynamic
const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

/* Another important information, const is Compile-time constant which means value is fixed and known early
even before app starts running, and then there is final which is Runtime value or set once, basically value
is decided when the app runs unlike const where value is fixed beforehand */

class GradientContainer extends StatelessWidget {
  /* Creating a Constructor. Super refers to parent class (i.e. StatelessWidget). Adding const cause, we are
  letting Dart know that this is class and it's gonna be reused and therefore it can be stored in memory for
  efficiency */
  const GradientContainer({super.key, required this.colors}); 
  /* Basically super.key means we are passing the key value of GradientContainer to parent class key, 
  and here parent class therefore is StatelessWidget. You might say we havn't passed any key value so,
  whats actually is getting passed. So flutters uses key to recognize widget tree when the UI builds. 
  But, since we didn't passed any key value, the default value is set to null since its a named parameter 
  and it is then passed to parent key. Here, this.colors actually pulls the colors argument passed when 
  this constructor function (i.e. method) is called then stored to colors List we created in line 40 */

  /* For convience you can just create a second constructor like this, yes, you can create multiple constructor
  for a same class
  
  const GradientContainer.purple({super.key}) : color1 = Colors.deepPurple, color2 = Colors.blue;

  final Color color1;
  final Color color2;
  */

  final List<Color> colors;

  /* Overriding a method that is expected by StatelessWidget i.e. there is already a method called build
  in StatelessWidget class, so, we put override to force this class to use our custon build rather than the
  parent build method. Its simply metadata or annotation added to this method */
  @override
  // Return type is widget, that is why Widget is placed infront of build() method!
  Widget build(context) {
    return  Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          // colors: [color1, color2],
          colors: colors,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: StyledText("Sup, boiii"),
      ),
    );
  }
}