import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newsify2/models/article_model.dart';
import 'package:newsify2/screen_size.dart';
import 'package:newsify2/widgets/custom_news_content.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({
    super.key,
    required this.articleModel,
    required this.onTap,
  });
  final ArticleModel articleModel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CachedNetworkImage(
            imageUrl: articleModel.urlToImage,
            width: ScreenSize.width * 0.4,
            height: ScreenSize.hight * 0.19,
            fit: BoxFit.cover,
            placeholder: (context, url) => SizedBox(
              width: ScreenSize.width * 0.4,
              height: ScreenSize.hight * 0.19,
              child: Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => SizedBox(
              width: ScreenSize.width * 0.4,
              height: ScreenSize.hight * 0.19,
              child: Center(child: Icon(Icons.error)),
            ),
          ),
          CustomNewsContent(articleModel: articleModel),
        ],
      ),
    );
  }
}
