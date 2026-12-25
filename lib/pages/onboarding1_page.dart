import 'package:cinevia/pages/onboarding2_page.dart';
import 'package:cinevia/pages/registration_page.dart';
import 'package:cinevia/widgets/page_indicator_widget.dart';
import 'package:cinevia/widgets/text_button_widget.dart';
import 'package:material_ui/material_ui.dart';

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
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset('assets/images/onboard1.png'),
              ),
              _gap,
              Text("Explore a world of stories.",
              style: TextStyle(
                fontWeight: .bold,
                fontSize: 20
              ),),
              _gap,
              SizedBox(
                width: 350,
                child: Text(
                  "Discover the latest releases, explore exciting movies and find your next favourite film.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16
                  ),
                ),
              ),
              _gap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextButtonWidget(
                    text: "Skip",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationPage(),
                        ),
                      );
                    },
                  ),
                  PageIndicatorWidget(itemCount: 3, currentIndex: 0),
                  MyTextButtonWidget(
                    text: "Next",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Onboarding2Page(),
                        ),
                      );
                    },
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
