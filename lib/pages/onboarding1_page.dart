import 'package:cinevia/pages/onboarding2_page.dart';
import 'package:cinevia/pages/registration_page.dart';
import 'package:cinevia/widgets/page_indicator_widget.dart';
import 'package:flutter/material.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});
  static const _gap = SizedBox(height: 40);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(8.0),
          child: Column(
            children: [
              _gap,
              _gap,
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset('assets/images/onboard1.png'),
              ),
              _gap,
              Text("Explore a world of stories."),
              _gap,
              SizedBox(
                width: 350,
                child: Text(
                  "Discover the latest releases, explore exciting movies and find your next favourite film.",
                  textAlign: TextAlign.center,
                  style: TextStyle(),
                ),
              ),
              _gap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    style: ButtonStyle(
                      side: WidgetStateProperty.resolveWith<BorderSide>((
                        states,
                      ) {
                        if (states.contains(WidgetState.pressed)) {
                          return const BorderSide(
                            color: Colors.amber,
                            width: 2,
                          );
                        }
                        return BorderSide.none;
                      }),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationPage(),
                        ),
                      );
                    },
                    child: Text("Skip"),
                  ),
                  PageIndicatorWidget(itemCount: 3, currentIndex: 0),
                  TextButton(
                    style: ButtonStyle(
                      side: WidgetStateProperty.resolveWith<BorderSide>((
                        states,
                      ) {
                        if (states.contains(WidgetState.pressed)) {
                          return const BorderSide(
                            color: Colors.amber,
                            width: 2,
                          );
                        }
                        return BorderSide.none;
                      }),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Onboarding2Page(),
                        ),
                      );
                    },
                    child: Text("Next"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
