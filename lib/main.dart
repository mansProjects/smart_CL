import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../pages/landing_page.dart';

void main ()=> runApp(const MansApp());
class MansApp extends StatelessWidget{
  const MansApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1736C4),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );

  }
}


