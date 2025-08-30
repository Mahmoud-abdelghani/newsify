import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newsify2/models/article_model.dart';
import 'package:newsify2/screen_size.dart';

class ArticleView extends StatefulWidget {
  const ArticleView({super.key});
  static String routeName = "AreticleView";

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  @override
  Widget build(BuildContext context) {
    ArticleModel articleModel =
        ModalRoute.of(context)!.settings.arguments as ArticleModel;
    ScreenSize.init(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "News Details",
          style: Theme.of(context).appBarTheme.titleTextStyle!.copyWith(
            fontSize: ScreenSize.hight * 0.04,
          ),
        ),
        iconTheme: Theme.of(
          context,
        ).iconTheme.copyWith(size: ScreenSize.hight * 0.03),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: ScreenSize.hight * 0.01,
                horizontal: ScreenSize.width * 0.02,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(ScreenSize.hight * 0.02),
                child: CachedNetworkImage(
                  imageUrl: articleModel.urlToImage,
                  width: ScreenSize.width,
                  height: ScreenSize.hight * 0.26,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => SizedBox(
                    width: ScreenSize.width,
                    height: ScreenSize.hight * 0.26,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => SizedBox(
                    width: ScreenSize.width,
                    height: ScreenSize.hight * 0.26,
                    child: Center(child: Icon(Icons.error)),
                  ),
                ),
              ),
            ),
            ListTile(
              dense: true,
              leading: CircleAvatar(
                radius: ScreenSize.hight * 0.02,
                backgroundImage: NetworkImage(articleModel.urlToImage),
              ),
              title: Text(
                articleModel.author,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: ScreenSize.hight * 0.017,
                ),
              ),
              subtitle: Text(
                "Pblised in : ${articleModel.publishedAt.split('T')[0]} \nAt : ${articleModel.publishedAt.split('T')[1].split('Z')[0]}",
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: ScreenSize.width * 0.04),
              child: Text(
                articleModel.title,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: ScreenSize.hight * 0.02,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: ScreenSize.width * 0.04),
              child: Text(
                articleModel.description,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontSize: ScreenSize.hight * 0.02,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: ScreenSize.width * 0.04),
              child: Text(
                articleModel.content,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: ScreenSize.hight * 0.02,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
