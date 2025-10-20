import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/theme.dart';
import 'package:portfolio/theme_provider.dart';
import 'package:provider/provider.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> skills = [
      'Flutter',
      'Dart',
      'Git',
      'React',
      'Node.js',
      'Javascript',
      'Figma',
    ];
    final List<Color> colors = [
      Colors.blue,
      Colors.lightBlue,
      Colors.deepOrange,
      Colors.cyanAccent,
      Colors.green,
      Colors.amber,
      Colors.purple,
    ];
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            actions: [
              Row(
                children: [
                  Icon(
                    Provider.of<ThemeProvider>(context).themeData == darkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  Switch(
                    value:
                        Provider.of<ThemeProvider>(context).themeData ==
                        darkMode,
                    onChanged: (value) {
                      Provider.of<ThemeProvider>(
                        context,
                        listen: false,
                      ).toggleTheme();
                    },
                  ),
                ],
              ),
            ],

            pinned: true,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'My Skills',
                style: GoogleFonts.agbalumo(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              centerTitle: true,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                return SkillCard(skill: skills[index], color: colors[index]);
              }, childCount: skills.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillCard extends StatelessWidget {
  final String skill;
  final Color color;

  const SkillCard({super.key, required this.color, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Theme.of(context).colorScheme.onPrimary,
      elevation: 4,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Center(
        child: Text(
          skill,
          style: GoogleFonts.agbalumo(
            fontSize: 18,
            color: Colors.white,
            shadows: [Shadow(color: Colors.black, offset: Offset(2, 2))],
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
