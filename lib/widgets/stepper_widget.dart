import 'package:flutter/material.dart';

class BeautifulStepper extends StatelessWidget {
  final int currentStep;
  final int stepCount;
  final Color activeColor;
  final Color inactiveColor;
  final Color? backgroundColor;

  const BeautifulStepper({
    Key? key,
    required this.currentStep,
    required this.stepCount,
    this.activeColor = Colors.pink,
    this.inactiveColor = Colors.grey,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: List.generate(stepCount, (index) {
          bool isActive = index <= currentStep;
          bool isCurrentStep = index == currentStep;

          return Expanded(
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: isCurrentStep ? 24 : 16,
                  height: isCurrentStep ? 24 : 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? activeColor : inactiveColor,
                    border: Border.all(
                      color: isActive
                          ? activeColor.withOpacity(0.7)
                          : inactiveColor.withOpacity(0.5),
                      width: 2,
                    ),
                    boxShadow: isCurrentStep
                        ? [
                      BoxShadow(
                        color: activeColor.withOpacity(0.5),
                        spreadRadius: 3,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isCurrentStep ? 12 : 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                if (index < stepCount - 1)
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: index < currentStep
                            ? activeColor
                            : inactiveColor.withOpacity(0.3),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

