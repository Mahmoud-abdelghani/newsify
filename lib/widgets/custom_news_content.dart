import 'package:flutter/material.dart';
import 'package:newsify2/models/article_model.dart';
import 'package:newsify2/screen_size.dart';

class CustomNewsContent extends StatelessWidget {
  const CustomNewsContent({super.key, required this.articleModel});
  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return SizedBox(
      width: ScreenSize.width * 0.5,
      height: ScreenSize.hight * 0.19,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: ScreenSize.hight * 0.02,
              backgroundImage: NetworkImage(articleModel.urlToImage),
            ),
            title: Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              articleModel.author == "" ? "1" : articleModel.author,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: ScreenSize.hight * 0.017,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: ScreenSize.width * 0.04),
            child: Text(
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              articleModel.description,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                fontSize: ScreenSize.hight * 0.017,
              ),
            ),
          ),
          SizedBox(height: ScreenSize.hight * 0.012),
          Padding(
            padding: EdgeInsetsGeometry.only(right: ScreenSize.width * 0.01),
            child: Text(
              textAlign: TextAlign.right,
              articleModel.publishedAt.split('T')[0],
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: ScreenSize.hight * 0.015,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
