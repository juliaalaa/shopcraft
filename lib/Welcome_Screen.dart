import 'package:flutter/material.dart';
import 'package:shopping/signinscreen.dart';
import 'package:shopping/signupscreen.dart';
import 'package:shopping/theme/appcolors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = 'WelcomeScreen';
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryLightColor,
      appBar: AppBar(
        title: const Text("ShopCraft"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.1),
          Text(
            AppLocalizations.of(context)!.your_premium_Shopping_experience,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.1),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "assets/images/welcomescreen.PNG",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      "https://picsum.photos/200",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.04),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(Signinscreen.routeName);
                },
                child: Text(AppLocalizations.of(context)!.sign_in),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(Signupscreen.routeName);
                },
                child: Text(AppLocalizations.of(context)!.sign_up),
              ),
            ],
          ),

          // 🔹 زرار اختيار اللغة
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text("Choose Language"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: const Text("English"),
                        onTap: () {
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("English Selected")),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: const Text("العربية"),
                        onTap: () {
                          Navigator.pop(ctx);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم اختيار العربية")),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            child: const Text("Language"),
          ),
        ],
      ),
    );
  }
}
