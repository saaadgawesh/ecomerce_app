import 'package:flutter/widgets.dart';

class Amazoncontainer extends StatelessWidget {
  const Amazoncontainer({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 50,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Color.fromARGB(255, 88, 133, 178),
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 20, left: 20),
        child: Text(text, style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
