import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import '../constants/constants.dart';

class LandingPage extends StatelessWidget{
const LandingPage({super.key});
@override
  Widget build(BuildContext context){
    return Scaffold(
      body: 
      SafeArea(
        child: 
      Stack(
        alignment: Alignment.center,
        
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [(Constants.pannel),(Constants.sky)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
            )
            ),
          ),
          Positioned(
            top: 10,
            child: 
            CircleAvatar(radius: 30,
            
            ),
          ),
            Positioned(
            top: -300,
            child: 
             Image.asset('assets/images/city.jpg', height: 900, 
             opacity:AlwaysStoppedAnimation(0.3),),
          ),
            Positioned(
            top: 100,
            left: 100,
            right: 100,
            child: 
              Text('Gerer '
                    'vos locateurs en'
                    'des simples clics !',
                    textAlign: TextAlign.center,
              style: GoogleFonts.archivoBlack(
                color: Constants.myWhite,
                fontSize: 20,
              ),)
          ),
                        Positioned(
            top: 220,
            child: 
             Image.asset('assets/images/phone.png', height: 280,
             ),
          ),

            Positioned(
              top:400,
            child: 
            Column(
              children: [
                Container(
                  width:double.infinity,
                  height: 600,
                  decoration: BoxDecoration(
                   color: Constants.myWhite,
                    borderRadius: BorderRadius.circular(70)
                  ),
                )
              ],

            )
          )
        ],
      ),
      )
    );
  }
}