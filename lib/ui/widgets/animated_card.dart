import 'package:flutter/material.dart';
import 'package:portfolio/provider/animated_card_notifier.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:provider/provider.dart';

class AnimatedCard extends StatelessWidget {
  const AnimatedCard({
    super.key,
    required this.imagePath,
    this.text,
    this.fit,
    this.reverse,
    this.height,
    this.width,
  });
  final String imagePath;
  final text;
  final fit;
  final reverse;
  final height;
  final width;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (innerContext) {
        return ChangeNotifierProvider(
          create:
              (_) => AnimatedCardNotifier(
                vsync: Scaffold.of(context),
                reverse: reverse ?? false,
              ),
          child: Consumer<AnimatedCardNotifier>(
            builder: (context, value, child) {
              return SlideTransition(
                position: value.animation,
                child: Card(
                  elevation: 30,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                    side: const BorderSide(color: Colors.tealAccent),
                  ),
                  shadowColor: Colors.tealAccent,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          imagePath,
                          height: height ?? 200.0,
                          width: width ?? 200.0,
                          fit: fit,
                        ),
                        const SizedBox(height: 10),
                        SansBold(text: text ?? '', size: 15.0),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
