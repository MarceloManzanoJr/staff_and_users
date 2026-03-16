import 'package:flutter/material.dart';
import 'package:innolab_app/common/widgets/containers/rounded_container.dart';

class HomeDesktopScreen extends StatelessWidget {
  const HomeDesktopScreen({super.key});

 @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ARoundedContainer(
                height: 450,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: const Center(child: Text('box1')),
              ),
            ),

            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: ARoundedContainer(
                height: 430,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: const Center(child: Text('box 2')),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: ARoundedContainer(
                height: 430,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: const Center(child: Text('box 2')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}