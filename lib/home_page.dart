import 'package:flutter/material.dart';

import 'api_service.dart';
import 'article_model.dart';
import 'detail_page.dart';
import 'favorite_page.dart';
import 'notification_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  int currentIndex = 0;

  final ApiService apiService =
      ApiService();

  Widget homeTab() {

    return FutureBuilder<
        List<ArticleModel>>(
      future:
          apiService.getArticles(),
      builder:
          (context, snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        List<ArticleModel>
            articles =
            snapshot.data!;

        return ListView(
          padding:
              const EdgeInsets.all(16),
          children: [

            Container(
              height: 200,
              decoration:
                  BoxDecoration(
                borderRadius:
                    BorderRadius
                        .circular(
                            20),
                image:
                    articles.isNotEmpty
                        ? DecorationImage(
                            image:
                                NetworkImage(
                              articles
                                  .first
                                  .imageUrl,
                            ),
                            fit: BoxFit
                                .cover,
                          )
                        : null,
              ),
            ),

            const SizedBox(
                height: 20),

            const Text(
              "Headline News",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            ...articles.map(
              (article) {
                return Card(
                  child: ListTile(
                    leading:
                        SizedBox(
                      width: 70,
                      child:
                          Image.network(
                        article
                            .imageUrl,
                        fit: BoxFit
                            .cover,
                        errorBuilder:
                            (_, __,
                                    ___) =>
                                const Icon(
                          Icons.image,
                        ),
                      ),
                    ),
                    title: Text(
                      article.title,
                      maxLines: 2,
                    ),
                    subtitle:
                        Text(
                      article
                          .newsSite,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailPage(
                            article:
                                article,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final pages = [
      homeTab(),
      const FavoritePage(),
      const NotificationPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex:
            currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex =
                value;
          });
        },
        type:
            BottomNavigationBarType
                .fixed,
        items: const [

          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite,
            ),
            label: "Favorite",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.notifications,
            ),
            label:
                "Notification",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}