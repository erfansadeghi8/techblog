class ListCategorysucsesModal {
  int? id;
  final String namelistCategorysucses;
  ListCategorysucsesModal({required this.namelistCategorysucses, this.id});

  factory ListCategorysucsesModal.formJson(Map<String, dynamic> json) {
    return ListCategorysucsesModal(
      id: int.tryParse(json["id"].toString()) ?? 0,
      namelistCategorysucses: json["nameCategory"],
    );
  }
  Map<String, dynamic> toJsonlist() {
    return {"id": id, "nameCategory": namelistCategorysucses};
  }
}

////////////////////////////////////////////////

// Home مودال برای پستر صفحه
class PostsImageModal {
  String? id;
  String? imagePosts;
  String? nameUserPosts;
  DateTime? datePosts;
  int? amountOfLike;
  String? titlePosts;

  PostsImageModal({
    required this.id,
    required this.imagePosts,
    required this.amountOfLike,
    required this.datePosts,
    required this.nameUserPosts,
    required this.titlePosts,
  });

  factory PostsImageModal.formJson(Map<String, dynamic> json) {
    return PostsImageModal(
      id: json["id"]?.toString(),
      imagePosts: json["imagePost"]?.toString(),
      nameUserPosts: json["nameUserPost"]?.toString(),
      titlePosts: json["titlePostImage"]?.toString(),
      amountOfLike: int.tryParse(json["amountOfLike"].toString()) ?? 0,
      datePosts: json["datePost"] != null
          ? DateTime.parse(json["datePost"])
          : null,
    );
  }
}

//Home مودال برای گته گوری صفحه
class CategoryModalHome {
  int? id;
  String? nameCategory;

  CategoryModalHome({required this.id, required this.nameCategory});

  factory CategoryModalHome.formJson(Map<String, dynamic> json) {
    return CategoryModalHome(
      id: int.tryParse(json["id"].toString()) ?? 0,
      nameCategory: json["nameCategory"],
    );
  }
}

// Home  مودال برای قسمت متن ورود به مقاله ها
class ListArticlesModal {
  int? id;
  String? imageArticles;
  String? titleArticles;
  String? userNameArticles;
  int? visitArticles;
  String? articlesType;
  DateTime? dateArticles;
  String? imageUserArticles;
  String? articleDescriptionOne;
  int? idUser;

  ListArticlesModal({
    this.id,
    required this.imageArticles,
    required this.titleArticles,
    required this.userNameArticles,
    required this.visitArticles,
    required this.articlesType,
    this.dateArticles,
    required this.imageUserArticles,
    required this.articleDescriptionOne,
    required this.idUser,
  });

  factory ListArticlesModal.formJson(Map<String, dynamic> json) {
    return ListArticlesModal(
      id: int.tryParse(json["id"].toString()) ?? 0,
      imageArticles: json["imageArticles"],
      titleArticles: json["titleArticles"],
      userNameArticles: json["userNameArticles"],
      visitArticles: json["visitArticles"],
      articlesType: json["articleType"],
      dateArticles: json["dateArticles"] != null
          ? DateTime.parse(json["dateArticles"])
          : null,
      imageUserArticles: json["imageUserArticle"],
      articleDescriptionOne: json["articleDescriptionOne"],
      idUser: int.tryParse(json["idUser"].toString()),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "imageArticles": imageArticles,
      "titleArticles": titleArticles,
      "userNameArticles": userNameArticles,
      "visitArticles": visitArticles,
      "articlesType": articlesType,
      "imageUserArticles": imageUserArticles,
      "articleDescriptionOne": articleDescriptionOne,
      "idUser": idUser,
    };
  }
}

// Home ایتم های زیر متن اول  صفحه
class ItemImageListModal {
  int? id;
  String? imageItemList;
  String? userItemList;
  int? likeitemList;
  String? titleItemList;

  ItemImageListModal({
    required this.id,
    required this.imageItemList,
    required this.likeitemList,
    required this.titleItemList,
    required this.userItemList,
  });

  factory ItemImageListModal.formJson(Map<String, dynamic> json) {
    return ItemImageListModal(
      id: int.tryParse(json["id"].toString()),
      imageItemList: json["imageItemList"],
      likeitemList: int.tryParse(json["likeitemList"].toString()) ?? 0,
      titleItemList: json["titleItemList"],
      userItemList: json["userItemList"],
    );
  }
}

//متن های مربوط به هر کدام از  مقاله ها

// ignore: camel_case_types
class listItemArticlesModal {
  int? id;
  int? articlesId;
  String? nameList;

  listItemArticlesModal({
    required this.id,
    required this.articlesId,
    required this.nameList,
  });

  factory listItemArticlesModal.formJson(Map<String, dynamic> json) {
    return listItemArticlesModal(
      id: int.tryParse(json["id"].toString()) ?? 0,
      articlesId: int.tryParse(json["articleId"].toString()) ?? 0,
      nameList: json["nameList"],
    );
  }
}

//لیست پادکست های در صفحه home و قسمت متن رو به لسست پادسکت ها
// ignore: camel_case_types
class padcastListModel {
  int? id;
  String? namePadcast;
  String? imageUrlPadcast;
  String? nameUserPadcast;
  String? imageUrlUserName;
  int? userId;

  padcastListModel({
    this.id,
    required this.imageUrlPadcast,
    required this.imageUrlUserName,
    required this.namePadcast,
    required this.nameUserPadcast,
    required this.userId,
  });

  factory padcastListModel.formJson(Map<String, dynamic> json) {
    return padcastListModel(
      id: int.tryParse(json["id"].toString()) ?? 0,
      namePadcast: json["namePadcast"],
      imageUrlPadcast: json["imageUrlPadcast"],
      nameUserPadcast: json["nameUserPadcast"],
      imageUrlUserName: json["imageUrlUserName"],
      userId: int.tryParse(json["userId"].toString()) ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "namePadcast": namePadcast,
      "imageUrlPadcast": imageUrlPadcast,
      "nameUserPadcast": nameUserPadcast,
      "imageUrlUserName": imageUrlUserName,
      "userId": userId,
    };
  }
}

// ignore: camel_case_types
class PlayListPadcastModal {
  int? id;
  int? idPadcast;
  String? padcastFileNameList;
  String? padcastFileList;
  String? choseTimeListPodacast;

  PlayListPadcastModal({
    this.id,
    this.idPadcast,
    required this.padcastFileList,
    required this.padcastFileNameList,
    required this.choseTimeListPodacast,
  });

  factory PlayListPadcastModal.formJson(Map<String, dynamic> json) {
    return PlayListPadcastModal(
      id: int.tryParse(json["id"].toString()) ?? 0,
      idPadcast: int.tryParse(json["idPadcast"].toString()) ?? 0,
      padcastFileList: json["padcastFileList"],
      padcastFileNameList: json["padcastFileNameList"],
      choseTimeListPodacast: json["choseTimeListPodcast"],
    );
  }
  Map<String, dynamic> json() {
    return {
      "padcastFileList": padcastFileList,
      "padcastFileNameList": padcastFileNameList,
      "choseTimeListPodcast": choseTimeListPodacast,
    };
  }
}

class SignUpListModal {
  int? id;
  String? urlImagePorfile;
  String? nameAndFamily;
  String? email;
  bool? isActive;
  DateTime? registrationDate;

  SignUpListModal({
    required this.id,
    this.urlImagePorfile = 'assets/images/porfile.png',
    required this.nameAndFamily,
    required this.email,
    this.isActive = true,
    required this.registrationDate,
  });

  factory SignUpListModal.formJson(Map<String, dynamic> json) {
    return SignUpListModal(
      id: int.tryParse(json['id']),
      urlImagePorfile: json['urlImagePorfile'],
      nameAndFamily: json['nameAndFamily'],
      email: json['email'],
      registrationDate: json["registrationDate"] != null
          ? DateTime.parse(json["registrationDate"])
          : null,
    );
  }
}

// ignore: camel_case_types
class profaileTokenLoginModal {
  int? id;
  String? name;
  String? family;
  String? email;
  String? urlImageProfile;

  profaileTokenLoginModal({
    required this.id,
    required this.name,
    required this.family,
    required this.email,
    this.urlImageProfile,
  });

  factory profaileTokenLoginModal.formJson(Map<String, dynamic> json) {
    return profaileTokenLoginModal(
      id: json["id"],
      name: json["name"],
      family: json["family"],
      email: json["email"],
      urlImageProfile: json["urlImageProfile"],
    );
  }
}
