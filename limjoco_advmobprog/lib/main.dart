import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  // This runs my app and provides the ThemeModel
  // so I can use the theme settings on different screens.
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeModel(),
      child: const MyApp(),
    ),
  );
}


// This class handles my app theme state.
// I use this to switch between light mode and dark mode.
class ThemeModel with ChangeNotifier {

  // This stores if my app is currently in dark mode or not.
  bool _isDark = false;


  // This lets other parts of my app check the current theme.
  bool get isDark => _isDark;


  // This changes the theme whenever the switch is pressed.
  // notifyListeners updates the widgets that use this data.
  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}


// This is the main widget of my app.
// It controls the theme and opens the first screen.
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This builds the main app layout and applies the theme.
  @override
  Widget build(BuildContext context) {

    // Getting the ThemeModel so I can access the theme value.
    final themeModel = Provider.of<ThemeModel>(context);


    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Changes the whole app theme depending on the switch.
      themeMode: themeModel.isDark
          ? ThemeMode.dark
          : ThemeMode.light,

      theme: ThemeData.light(),

      darkTheme: ThemeData.dark(),

      // The first screen that appears when I open the app.
      home: const CounterScreen(),
    );
  }
}


// This is my counter screen.
// I use setState here because the counter only belongs to this screen.
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});


  // Creates the state for my counter screen.
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}


// This class contains the counter value and its functions.
class _CounterScreenState extends State<CounterScreen> {


  // This variable stores my current counter number.
  int counter = 0;


  // This increases the counter when I press the + button.
  // setState refreshes the screen to show the updated value.
  void incrementCounter() {
    setState(() {
      counter++;
    });
  }


  // This builds the counter screen UI.
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Counter Screen",
        ),

        actions: [

          // This button takes me to the theme settings screen.
          IconButton(
            icon: const Icon(Icons.settings),

            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const ThemeScreen(),
                ),
              );

            },
          ),
        ],
      ),


      body: Center(

        // Displays the current counter number.
        child: Text(
          "Counter: $counter",

          style: const TextStyle(
            fontSize: 30,
          ),
        ),
      ),


      // Button that calls incrementCounter when clicked.
      floatingActionButton: FloatingActionButton(
        onPressed: incrementCounter,

        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}



// This is my theme settings screen.
// I use Provider here because the theme affects the whole app.
class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});


  // This builds the screen where I can change the theme.
  @override
  Widget build(BuildContext context) {


    // Getting the ThemeModel so I can control the switch.
    final themeModel =
        Provider.of<ThemeModel>(context);


    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Theme Settings",
        ),
      ),


      body: Center(

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,


          children: [

            const Text(
              "Toggle Dark Mode",

              style: TextStyle(
                fontSize: 25,
              ),
            ),


            // Switch that changes the app theme.
            Switch(

              // Shows the current theme status.
              value: themeModel.isDark,


              // Runs when I turn the switch on or off.
              onChanged: (value) {

                themeModel.toggleTheme();

              },
            ),
          ],
        ),
      ),
    );
  }
}