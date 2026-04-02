import 'package:flutter/material.dart';
import 'package:flutter_application_10/core/constants/app_colors.dart';
import 'package:flutter_application_10/core/constants/app_strings.dart';
import 'package:flutter_application_10/presentation/screen/home/widget/youtube_nav_tile.dart';
import 'package:flutter_application_10/presentation/screen/youtube/youtube_screen.dart'; // ✅ import add

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //  Open URL function
  void _openUrl(String title, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YoutubeScreen(title: title, url: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceDark,

      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,

        title: Row(
          children: [
            // YouTube Logo Box
            Container(
              width: 30,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.youtubePrimary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),

            const SizedBox(width: 8),

            Text(
              AppStrings.appName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.cast, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),

      body: ListView(
        children: [

          //  Browse Section
          _buildSectionHeader(AppStrings.sectionBrowse),

          YoutubeNavTile(
            icon: Icons.home,
            label: AppStrings.navHome,
            onTap: () {
              _openUrl("Home", "https://youtube.com");
            },
          ),

          YoutubeNavTile(
            icon: Icons.play_arrow,
            label: AppStrings.navShorts,
            onTap: () {
              _openUrl("Shorts", "https://youtube.com/shorts");
            },
          ),

          YoutubeNavTile(
            icon: Icons.subscriptions,
            label: AppStrings.navSubscriptions,
            onTap: () {
              _openUrl("Subscriptions", "https://youtube.com/feed/subscriptions");
            },
          ),

          YoutubeNavTile(
            icon: Icons.explore,
            label: AppStrings.navExplore,
            onTap: () {},
          ),

          YoutubeNavTile(
            icon: Icons.trending_up,
            label: AppStrings.navTrending,
            onTap: () {},
          ),

          //  Library Section
          _buildSectionHeader(AppStrings.sectionLibrary),

          YoutubeNavTile(
            icon: Icons.history,
            label: AppStrings.navHistory, 
            onTap: () {},
          ),

          YoutubeNavTile(
            icon: Icons.watch_later,
            label: AppStrings.navWatchLater,
            onTap: () {},
          ),

          YoutubeNavTile(
            icon: Icons.thumb_up,
            label: AppStrings.navLikedVideos,
            onTap: () {},
          ),

          //  More Section
          _buildSectionHeader(AppStrings.sectionMore),

          YoutubeNavTile(
            icon: Icons.settings,
            label: AppStrings.navSettings,
            onTap: () {},
          ),

          YoutubeNavTile(
            icon: Icons.help,
            label: AppStrings.navHelp,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  // Section Header Widget
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left:15,top:15,bottom:15),
      child: Text(
        title,
        style: const TextStyle(
          color: Color.fromARGB(150, 255, 255, 255),
          fontSize: 14,
        ),
      ),
    );
  }
}