import 'package:flutter/material.dart';

class RadioPage extends StatelessWidget {
  const RadioPage({super.key, required this.currentPage, required this.pageCount});
  final int currentPage;
  final int pageCount;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        ...List.generate(pageCount, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: EdgeInsets.symmetric(horizontal: 4),
            width: currentPage == index ? 22 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: currentPage == index ? Colors.deepPurple : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          );
        }),
      ],
    );
  }
}
