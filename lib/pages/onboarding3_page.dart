import 'package:cinevia/pages/registration_page.dart';
import 'package:cinevia/widgets/button_widget.dart';
import 'package:material_ui/material_ui.dart';

class Onboarding3Page extends StatelessWidget {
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
              _gap,
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset('assets/images/onboard3.png'),
              ),
              const Text(
                'Make every movie moment count.',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),
              _gap,
              const SizedBox(
                width: 350,
                child: Text(
                  'Keep your bookings close and get ready to enjoy unforgettable moments on the big screen.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              _gap,
              MyButtonWidget(
                text: 'Get Started',
                width: MediaQuery.of(context).size.width * 0.6,
                backgroundColor: Colors.deepPurple,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
