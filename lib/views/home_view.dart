import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newsify2/models/article_model.dart';
import 'package:newsify2/screen_size.dart';
import 'package:newsify2/services/news_service.dart';
import 'package:newsify2/views/article_view.dart';
import 'package:newsify2/widgets/custom_button.dart';
import 'package:newsify2/widgets/news_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
    required this.onSwitch,
    required this.selectedMode,
  });
  static String routeName = "HomeView";
  final VoidCallback onSwitch;
  final ThemeMode selectedMode;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<String> categories = [
    'general',
    'Science',
    'Business',
    'Entertainment',
    'Health',
    'Sports',
    'Technology',
  ];
  String mainArticle = "";
  String selected = "general";
  late Future<List<ArticleModel>> listOfArticles;
  bool mode = true;

  @override
  void initState() {
    super.initState();

    listOfArticles = NewsService().getNews(selected);
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return Scaffold(
      appBar: AppBar(
        iconTheme: Theme.of(context).iconTheme,
        leading: IconButton(
          onPressed: () {
            mode = false;
            widget.onSwitch();
          },

          icon: Icon(
            widget.selectedMode == ThemeMode.light ||
                    (MediaQuery.of(context).platformBrightness ==
                            Brightness.light) &
                        mode
                ? Icons.dark_mode
                : Icons.light_mode,
            size: ScreenSize.hight * 0.03,
          ),
        ),
        title: Text(
          "Newsify",
          style: Theme.of(context).appBarTheme.titleTextStyle!.copyWith(
            fontSize: ScreenSize.hight * 0.04,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.02),
            child: Text(
              "Breaking News",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: ScreenSize.hight * 0.023,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.02),
            child: FutureBuilder(
              future: listOfArticles,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: SizedBox(
                      width: ScreenSize.width,
                      height: ScreenSize.hight * 0.245,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  );
                } else if (snapshot.hasData) {
                  return ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(
                      ScreenSize.hight * 0.035,
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: ScreenSize.hight * 0.005,
                        bottom: ScreenSize.hight * 0.01,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: snapshot.data![0].urlToImage,
                        width: ScreenSize.width,
                        height: ScreenSize.hight * 0.23,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => SizedBox(
                          width: ScreenSize.width,
                          height: ScreenSize.hight * 0.23,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        errorWidget: (context, url, error) => SizedBox(
                          width: ScreenSize.width,
                          height: ScreenSize.hight * 0.23,
                          child: Center(child: Icon(Icons.error)),
                        ),
                      ),
                    ),
                  );
                } else {
                  return Text("No data");
                }
              },
            ),
          ),
          SizedBox(
            height: ScreenSize.hight * 0.05,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenSize.width * 0.025,
              ),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => CustomButton(
                txt: categories[index] == "general" ? "All" : categories[index],
                onTap: () {
                  setState(() {
                    selected = categories[index] == "All"
                        ? "general"
                        : categories[index];

                    listOfArticles = NewsService().getNews(selected);
                  });
                },
                isSelected: selected == categories[index],
              ),
              separatorBuilder: (context, index) =>
                  SizedBox(width: ScreenSize.width * 0.02),
              itemCount: categories.length,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.02),
            child: Text(
              "News for you",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: ScreenSize.hight * 0.023,
              ),
            ),
          ),
          FutureBuilder(
            future: listOfArticles,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Expanded(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (snapshot.hasData) {
                return Expanded(
                  child: ListView.separated(
                    itemCount: snapshot.data!.length,
                    separatorBuilder: (context, index) =>
                        Divider(color: Colors.grey),
                    itemBuilder: (context, index) => Padding(
                      padding: EdgeInsets.only(
                        top: ScreenSize.hight * 0.0025,
                        bottom: ScreenSize.hight * 0.0025,
                        left: ScreenSize.width * 0.01,
                      ),
                      child: NewsWidget(
                        articleModel: snapshot.data![index],
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            ArticleView.routeName,
                            arguments: snapshot.data![index],
                          );
                        },
                      ),
                    ),
                  ),
                );
              } else {
                return Text("No data");
              }
            },
          ),
        ],
      ),
    );
  }
}
