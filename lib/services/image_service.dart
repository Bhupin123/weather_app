
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:skysense/weather_refact.dart';

import '../api_key.dart';
import '../caching.dart';

String backdropCorrection(String text) {
  return textBackground[text] ?? 'clear_sky3.jpg';
}

List<String> assetImageCredit(String name){
  return assetPhotoCredits[name] ?? ["", "", ""];
}

class ImageService {
  final Image image;
  final String username;
  final String userlink;
  final String photolink;

  const ImageService({
    required this.image,
    required this.username,
    required this.userlink,
    required this.photolink
  });

  static Future<ImageService> getUnsplashCollectionImage(String condition, String loc) async {

    String collectionId = conditionToCollection[condition] ?? 'XMGA2-GGjyw';

    final params = {
      'client_id': access_key,
      'collections': collectionId,
      'content_filter' : 'high',
      'count': '1',
    };

    final url = Uri.https('api.unsplash.com', 'photos/random', params);

    var file = await XCustomCacheManager.fetchData(url.toString(), "$condition $loc unsplash");
    var response2 = await file[0].readAsString();
    var unsplashBody = jsonDecode(response2);

    final String imagePath = unsplashBody[0]["urls"]["raw"] + "&w=1500";
    Image image = Image(image: CachedNetworkImageProvider(imagePath), fit: BoxFit.cover,
      width: double.infinity, height: double.infinity);


    final String userLink = (unsplashBody[0]["user"]["links"]["html"]) ?? "";
    final String userName = unsplashBody[0]["user"]["name"] ?? "";

    final String photoLink = unsplashBody[0]["links"]["html"] ?? "";

    return ImageService(
        image: image,
        username: userName,
        userlink: userLink,
        photolink: photoLink
    );
  }

  static ImageService getAssetImage(String condition) {

    final String imagePath = backdropCorrection(condition);
    final Image image = Image.asset("assets/backdrops/$imagePath", fit: BoxFit.cover,
      width: double.infinity, height: double.infinity,);
    final List<String> credits = assetImageCredit(condition);

    final String photoLink = credits[0];
    final String userName = credits[1];
    final String userLink = credits[2];

    return ImageService(
      image: image,
      username: userName,
      userlink: userLink,
      photolink: photoLink
    );

  }

  static Future<ImageService> getImageService(String condition, String loc, settings) async {

    if (settings["Image source"] == "network") {
      try {
        //ImageService i = await getUnsplashImage(condition, loc);
        ImageService i = await getUnsplashCollectionImage(condition, loc);
        return i;
      }
      catch (e) {
        String error = e.toString().replaceAll(access_key, "<key>");
        if (kDebugMode) {
          print(error);
        }
        return getAssetImage(condition);
      }
    }
    else {
      return getAssetImage(condition);
    }
  }

}