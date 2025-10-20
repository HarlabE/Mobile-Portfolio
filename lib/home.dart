import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
          ),
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.asset(
                'assets/image.jpeg',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Welcome to My Digital Workshop',
          textAlign: TextAlign.center,
          style: GoogleFonts.playfair(
            textStyle: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        SizedBox(height: 16),
        Card(
          margin: EdgeInsets.symmetric(horizontal: 10),

          shadowColor: Colors.transparent,

          child: Text(
            "I'm a passionate software developer based in Lagos, Nigeria. I build elegant, efficient, and scalable solutions that bring ideas to life. Whether it's crafting intuitive user interfaces, or deploying full-stack applications, I thrive on turning complex challenges into clean code.",
            style: GoogleFonts.playfair(fontSize: 16),
          ),
        ),

        SizedBox(height: 5),
        Card(
          margin: EdgeInsets.symmetric(horizontal: 10),
          color: Theme.of(context).colorScheme.primary.withAlpha(0),
          shadowColor: Colors.transparent,
          child: Text(
            "Explore my portfolio to see how I blend creativity with technology to deliver impactful results. From startups to solo projects, I bring precision, performance, and a touch of innovation to every line of code.",
            style: GoogleFonts.playfair(fontSize: 16),
          ),
        ),
        SizedBox(height: 30),
        Text(
          "Let's build something extraordinary together...",
          textAlign: TextAlign.center,
          style: GoogleFonts.playfair(
            fontSize: 16,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
