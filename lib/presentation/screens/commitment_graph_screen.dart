import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';

class CommitmentGraphScreen extends StatelessWidget {
  const CommitmentGraphScreen({super.key});

  Widget _buildProgressTracker(int step, int total) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            value: step / total,
            strokeWidth: 3,
            backgroundColor: FTColors.navyBorder.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(FTColors.blue),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          Positioned(
            top: -100, right: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [FTColors.blue.withOpacity(0.15), Colors.transparent],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/commitment-selection');
                          }
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: FTColors.glassNavy(0.5),
                            shape: BoxShape.circle,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(left: 6.0),
                            child: Icon(Icons.arrow_back_ios, color: FTColors.textPrimary, size: 20),
                          ),
                        ),
                      ),
                      _buildProgressTracker(18, 20),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: FTColors.textPrimary,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                      children: const [
                        TextSpan(text: 'Committing for a year is a '),
                        TextSpan(
                          text: 'great start ',
                          style: TextStyle(color: FTColors.blue),
                        ),
                        TextSpan(text: 'to building healthy habits'),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Graph Visualization
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           // Simple Mock Graph representation
                           Stack(
                             clipBehavior: Clip.none,
                             children: [
                               // Base curve visualization using container and border
                               Container(
                                 height: 150,
                                 width: double.infinity,
                                 decoration: BoxDecoration(
                                   gradient: LinearGradient(
                                     begin: Alignment.bottomCenter,
                                     end: Alignment.topCenter,
                                     colors: [
                                       FTColors.blue.withOpacity(0.0),
                                       FTColors.blue.withOpacity(0.3),
                                     ],
                                   ),
                                   borderRadius: const BorderRadius.only(
                                     topLeft: Radius.circular(100),
                                     topRight: Radius.circular(10),
                                   ),
                                   border: const Border(
                                     top: BorderSide(color: FTColors.blue, width: 3),
                                     bottom: BorderSide(color: Colors.black12, width: 1),
                                   ),
                                 ),
                               ),
                               
                               // Markers
                               Positioned(
                                 left: 20,
                                 bottom: 0,
                                 child: Container(
                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                   decoration: BoxDecoration(
                                     color: Colors.white,
                                     borderRadius: BorderRadius.circular(10),
                                     border: Border.all(color: Colors.black12),
                                   ),
                                   child: Text(
                                     'Today',
                                     style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
                                   ),
                                 ),
                               ),
                               
                               Positioned(
                                 right: 20,
                                 bottom: 0,
                                 child: Container(
                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                   decoration: BoxDecoration(
                                     color: Colors.white,
                                     borderRadius: BorderRadius.circular(10),
                                     border: Border.all(color: Colors.black12),
                                   ),
                                   child: Text(
                                     'In 1 Year',
                                     style: GoogleFonts.poppins(fontSize: 12, color: FTColors.blue),
                                   ),
                                 ),
                               ),
                               
                               // Icons floating
                               Positioned(
                                 right: 20,
                                 top: -20,
                                 child: Column(
                                   children: [
                                     Container(
                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                       decoration: BoxDecoration(
                                         color: FTColors.blue,
                                         borderRadius: BorderRadius.circular(15),
                                       ),
                                       child: Text(
                                         'With GymBot',
                                         style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                       ),
                                     ),
                                     const SizedBox(height: 8),
                                     Container(
                                       width: 40,
                                       height: 40,
                                       decoration: const BoxDecoration(
                                         color: FTColors.blue,
                                         shape: BoxShape.circle,
                                       ),
                                       child: const Icon(Icons.emoji_events, color: Colors.white),
                                     ),
                                   ],
                                 ),
                               ),
                             ],
                           ),
                           const SizedBox(height: 32),
                           Text(
                             'Keep going after you reach your fitness goals to create a lifestyle that lasts.',
                             style: GoogleFonts.poppins(
                               color: Colors.black87,
                               fontSize: 14,
                             ),
                             textAlign: TextAlign.center,
                           ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: FTColors.blueGradient,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: FTColors.blue.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                         context.push('/workout-length-selection');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
