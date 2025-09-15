import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../shared/localization/localprovider.dart';
import '../login/login_page.dart';
import 'dark_mode.dart';

class Setting extends StatelessWidget {
   Setting({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocaleProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(18.0),
      child:  Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.logout,color: Theme.of(context).colorScheme.primary),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.remove('token');
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginScreen()),
                    );
                  },
                ),
                SizedBox(width: 1.5,),
                TextButton(onPressed: ()async{
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.remove("token");
                  Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_)=> LoginScreen(),)
                  );

                },
                    child: Text("logOut",style: TextStyle(color:
                    Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),)),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Align(

          alignment: Alignment.topLeft,
            child: Row(
              children: [
                Consumer<ThemeProvider>(
                  builder: (context, themeProvider, child) {
                    return IconButton(
                      icon: Icon(
                        themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      onPressed: () {
                        themeProvider.toggleTheme();
                      },
                    );
                  },
                ),
                const SizedBox(width: 8),
                Consumer<ThemeProvider>(
                  builder: (context, themeProvider, child) {
                    return TextButton(
                      onPressed: () {
                        themeProvider.toggleTheme();
                      },
                      child: Text(
                        themeProvider.isDark ? "Light Mode" : "Dark Mode",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Align(

            alignment: Alignment.topLeft,
            child: Row(
              children: [
                Consumer<LocaleProvider>(
                  builder: (context, themeProvider, child) {
                    return  IconButton(
                      icon:  Icon(Icons.language,color: Theme.of(context).colorScheme.primary),
                      onPressed: () {
                        provider.setLocale(
                          provider.locale.languageCode == 'en' ? const Locale('ar') : const Locale('en'),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(width: 8),
                Consumer<LocaleProvider>(
                  builder: (context, localeProvider, child) {
                    return TextButton(
                      onPressed: () {
                        localeProvider.setLocale(
                          localeProvider.locale.languageCode == 'en'
                              ? const Locale('ar')
                              : const Locale('en'),
                        );
                      },
                      child: Text(
                        localeProvider.locale.languageCode == 'en'? "عربي" : " english",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),


              ],
            ),
          )



        ],
      ),
    );
  }
}
