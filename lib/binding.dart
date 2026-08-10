import 'package:get/get.dart';
import 'package:techblog/features/Articles/ArticlesController/ArticlesController.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';
import 'package:techblog/features/ListArticles/ListArticlesController/ListArticlesController.dart';
import 'package:techblog/features/SearchScreen/searchScreenController/searchScreenController.dart';
import 'package:techblog/features/Podcasts/padcastPageController/padcastPageController.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPageController/WritingPodcastPageController.dart';
import 'package:techblog/screens/signUp/signUpController/signUpController.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';
import 'package:techblog/features/sucsseceSignUpPage/SucsseceSignUpPageController/sucsseceSignUpPageController.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';
import 'package:techblog/screens/LoginScreen/LoginScreencontroller/LoginScreencontroller.dart';
import 'package:techblog/screens/mainScreen/mainScreenController/main_controller.dart';
import 'package:techblog/core/widgets/splaceScreen/splaceScreenController/splaceScreenController.dart';
import 'package:techblog/screens/profieScreen/ProfileescreenController/profieScreenController.dart';
// ignore: camel_case_types

class SplaceScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}

class MainScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.put(Profiescreencontroller());
    Get.put(Homescreencontroller());
    Get.put(PostLinkListController(), permanent: true);
    Get.put(ListpadcastController());
  }
}

// ignore: camel_case_types
class searchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Searchscreencontroller());
  }
}

class LoginscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Loginscreencontroller());
  }
}

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Signupcontroller());
  }
}

class ListArticlesBilding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ListarticlesController());
  }
}

class ListPadcastsBilding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListpadcastController>(() => ListpadcastController());
  }
}

class PadcastPageBilding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Padcastpagecontroller>(() => Padcastpagecontroller());
  }
}

class SucsseceSignUpPageBilding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SucsseceSignUpPageController>(
      () => SucsseceSignUpPageController(),
    );
  }
}

class PostLinkPageBildig extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Homescreencontroller>(() => Homescreencontroller());
  }
}

class ListPadcastBilding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListpadcastController>(() => ListpadcastController());
  }
}

class WritingPageBildng extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListarticlesController>(() => ListarticlesController());
    Get.lazyPut<ListpadcastController>(() => ListpadcastController());
    Get.lazyPut<WritingController>(() => WritingController());
  }
}

class WritingArticlesPageBildig extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WritingArticlesPageController());
  }
}

class ArticlesPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Articlescontroller());
    Get.lazyPut(() => Homescreencontroller());
    Get.lazyPut(() => PostLinkListController());
  }
}

class WritingPodcastPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WritingPodcastsPageController());
  }
}
