import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import '../constants/constants.dart';

class LandingPage extends StatelessWidget{
const LandingPage({super.key});
@override
  Widget build(BuildContext context){
    return Scaffold(
      body: 
      
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Constants.bleuPrincipal, Constants.sky],
                ),
              ),
      child:
            Stack(
                 children: [
                            Positioned(
                                      // Positioned place un enfant à un endroit précis dans le Stack.
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                          // Collé en haut, et étiré sur toute la largeur.
                                      height: MediaQuery.of(context).size.height * 0.55,                                 
                                      child:  SafeArea(
                                          // SafeArea évite l'encoche et la barre d'état du téléphone.
                                      child: Center(
                                     child: 
                                         Container(
                                                  width: 600, // Même largeur et hauteur obligatoires pour un cercle parfait
                                                  height: 600,
                                                  decoration: const BoxDecoration(
                                                  color: Constants.bleuSombreAlpha, // Couleur de remplissage du cercle
                                                  shape: BoxShape.circle, // Définit la forme circulaire
                                                ),
                                                    child:  Center(
                                                        child:  Container(
                                                                         width: 300, // Même largeur et hauteur obligatoires pour un cercle parfait
                                                                          height: 300,
                                                                          decoration: const BoxDecoration(
                                                                          color: Constants.bleuPrincipalAlpha, // Couleur de remplissage du cercle
                                                                          shape: BoxShape.circle, // Définit la forme circulaire
                                                                        ),
                                                                          child:  Center(
                                                                                           child:  Container(
                                                                                                            width: 200, // Même largeur et hauteur obligatoires pour un cercle parfait
                                                                                                              height: 200,                                                                                                              
                                                                                                              decoration: const BoxDecoration(
                                                                                                              color: Constants.myWhiteAplha, // Couleur de remplissage du cercle
                                                                                                              shape: BoxShape.circle, // Définit la forme circulaire
                                                                                                            ),
                                                                                                           
                                                                                                          ) 
                                                                                                          ),
                                                                                                        )
                                                                                                  ),
                                                                                               ) // 
                                                                                             ),
                                                                                         )
                                                                                    ),
                            Positioned(
                                      // Ma photo landing
                                      top: 0,
                                      left: -200,
                                      right: 0,
                                      bottom: -100,
                                          // Collé en haut, et étiré sur toute la largeur.
                                      height: MediaQuery.of(context).size.height * 0.55,
                                          // MediaQuery donne la taille de l'écran.
                                          // On prend 55 % de la hauteur pour la zone de l'illustration.
                                      child:  SafeArea(
                                          // SafeArea évite l'encoche et la barre d'état du téléphone.
                                      child: Center(
                                      // Centre l'enfant horizontalement et verticalement.
                                                    child: 
                                                          Image.asset('assets/images/mockup_main_noire_incline.png',
                                                          height: 560,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                    Positioned(
                              left: 16,
                              right: 16,
                              bottom: 16,
                                    // La carte est décollée de 16 px des bords, comme sur la maquette.
                              child: Container(
                                              // Container = boîte configurable (taille, couleur, bordures...).
                                              padding: const EdgeInsets.all(24),
                                              // Espace intérieur de 24 px sur les 4 côtés.
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(28),
                                              // Coins arrondis.
                                              ),
                                      child: Column(
                                              // Column empile ses enfants verticalement.
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                              // Aligne le contenu à gauche.
                                                    mainAxisSize: MainAxisSize.min,
                                              // La carte ne prend que la hauteur nécessaire (sinon elle prendrait tout l'écran).
                                                    children: [
                                                              // Contenu ajouté aux étapes 6 et 7
                                                                Text(
                                                                      'SMART CARNET DE LOYER',
                                                                        style: GoogleFonts.inter(
                                                                          fontSize: 18,
                                                                          height: 1.9,
                                                                          color: Colors.black,
                                                                          fontWeight: FontWeight.w900
                                                                      ),
                                                                    ),
                                                        const SizedBox(height: 12),
                                                          // SizedBox sert ici d'espace vertical de 12 px.
                                              const Text(
                                                    "Gérez vos locataires en quelques clics."
                                                    "Fini les papiers mouillés et les carnets perdus : "
                                                    "votre gestion locative est désormais à portée de main.",
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    height: 1.5,
                                                    // Interligne : 1,5 × la taille du texte.
                                                    color: Color(0xFF444444),
                                                  ),
                                                  ),
                                       
                                            const SizedBox(height: 20),

                                            SizedBox(
                                            width: double.infinity,
                                            // double.infinity = toute la largeur disponible.
                                            height: 52,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                // Code exécuté au clic. Pour l'instant, on affiche juste un message.
                                                debugPrint('Un appui enclencher');
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Constants.sky,
                                                // Couleur de fond du bouton.
                                                foregroundColor: Colors.white,
                                                // Couleur du texte et de l'icône.
                                                shape: RoundedRectangleBorder(
                                                 borderRadius: BorderRadius.circular(14),
                                                ),
                                               elevation: 6,
                                               // Ombre sous le bouton.
                                              ),
                                              child: const Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                               // Centre texte + flèche dans le bouton.
                                               children: [
                                                  Text(
                                                    'Commencer',
                                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                                                 ),
                                                 SizedBox(width: 8),
                                                 Icon(Icons.arrow_forward, size: 18),
                                               ],
                                              ),
                                            ),
                                          ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    ]
                                  ),
                                  )
                                  );   
                                  }
                                }










      // SafeArea(
      //   child: 
      // Stack(
      //   alignment: Alignment.center,
        
      //   children: [
      //     Container(
      //       decoration: BoxDecoration(
      //         gradient: LinearGradient(
      //           colors: [(Constants.pannel),(Constants.sky)],
      //           begin: Alignment.topCenter,
      //           end: Alignment.bottomCenter,
      //       )
      //       ),
      //     ),
      //     Positioned(
      //       top: 10,
      //       child: 
      //       CircleAvatar(radius: 30,
            
      //       ),
      //     ),
      //       Positioned(
      //       top: -200,
      //       child: 
      //        Image.asset('assets/images/city.jpg', height: 900, 
      //        opacity:AlwaysStoppedAnimation(0.3),),
      //     ),
      //       Positioned(
      //       top: 100,
      //       left: 100,
      //       right: 100,
      //       child: 
      //         Text('Gerer '
      //               'vos locateurs en '
      //               'des simples clics !',
      //               textAlign: TextAlign.center,
      //         style: GoogleFonts.archivoBlack(
      //           color: Constants.myWhite,
      //           fontSize: 20,
      //         ),)
      //     ),
      //                   Positioned(
      //       top: 170,
      //       child: 
      //        Image.asset('assets/images/phone.png', height: 480,
      //        ),
      //     ),
      //       Positioned(
      //         top:400,
      //         left: 20,
      //         right: 20,
      //        bottom: 0,
      //         child: 
      //           Container(
      //             padding: EdgeInsets.all(20),
      //             decoration: BoxDecoration(
      //              color: Constants.myWhite,
      //               borderRadius: BorderRadius.circular(70)
      //             ),
                
      //           child:
      //                 SizedBox(
      //                         width: 50,
      //                         height: 12,
                            
      //                           child: FilledButton(
      //                             onPressed: () {
      
      //                             },
      //                             style: FilledButton.styleFrom(
      //                              backgroundColor: Constants.pannel,
      //                              shape: const StadiumBorder(),
      //                             ),
      //                               child: const Text(
      //                                 'GET STARTED',
      //                                 style: TextStyle(
      //                                   fontSize: 16,
      //                                   fontWeight: FontWeight.w600,
      //                                   letterSpacing: 1,
      //                                 ),
      //                               ),
      //                             ),
      //                 ),
             
      //           ),
      //  )
      //   ],
      // ),
      // )
