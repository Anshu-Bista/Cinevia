import 'package:cinevia/pages/onboarding3_page.dart';
import 'package:cinevia/pages/registration_page.dart';
import 'package:cinevia/widgets/page_indicator_widget.dart';
import 'package:cinevia/widgets/text_button_widget.dart';
import 'package:material_ui/material_ui.dart';

class Onboarding2Page extends StatelessWidget {
  const new({super.key});
  static const _gap = SizedBox(height: 40);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .all(8.0),
          child: Column(
            children: [
              _gap,
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset('assets/images/onboard2.png'),
              ),
              _gap,
              const Text(
                'Your seats, your choice.',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),
              _gap,
              const SizedBox(
                width: 350,
                child: Text(
                  'Choose your preferred cinema, explore showtimes and select your favorite seats with ease.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              _gap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextButtonWidget(
                    text: 'Skip',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegistrationPage(),
                        ),
                      );
                    },
                  ),
                  const PageIndicatorWidget(itemCount: 3, currentIndex: 1),
                  MyTextButtonWidget(
                    text: 'Next',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Onboarding3Page(),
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
