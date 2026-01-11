import 'package:flutter/material.dart';

class ButtonIcon extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const ButtonIcon({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 200, 140, 135),
        ) ,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
            const SizedBox(width: 5,),
            Icon(Icons.arrow_forward, color: Colors.white,)
          ],
        ),
      
      ),
    );
  }
}