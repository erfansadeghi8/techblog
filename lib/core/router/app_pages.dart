import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:techblog/binding.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/widgets/splaceScreen/splach_screen.dart';
import 'package:techblog/features/Articles/ArticlesPage.dart';
import 'package:techblog/features/SearchScreen/SearchScreen.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPage.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPage.dart';
import 'package:techblog/features/listArticles/ListArticles.dart';
import 'package:techblog/features/PostLInkPage/PostLinkPage.dart';
import 'package:techblog/features/ListPodcast/ListPadcast.dart';
import 'package:techblog/features/Podcasts/padcastPage.dart';
import 'package:techblog/features/sucsseceSignUpPage/SucsseceSignUpPage.dart';
import 'package:techblog/features/writing/writingPage.dart';
import 'package:techblog/screens/LoginScreen/LoginScreen.dart';
import 'package:techblog/screens/mainScreen/main_screen.dart';
import 'package:techblog/screens/signUp/signUp.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => SplachScreen(),
      binding: SplaceScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.mainscreen,
      page: () => MainScreen(),
      binding: MainScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.article,
      page: () => ArticlesPage(post: Get.arguments),
      binding: ArticlesPageBinding(),
    ),
    GetPage(
      name: AppRoutes.listarticles,
      page: () => Listarticles(),
      binding: ListArticlesBilding(),
    ),
    GetPage(
      name: AppRoutes.listpadcast,
      page: () => ListPadcast(),
      binding: ListPadcastsBilding(),
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => Searchscreen(),
      binding: searchBinding(),
    ),

    GetPage(
      name: AppRoutes.loging,
      page: () => Loginscreen(),
      binding: LoginscreenBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => SignUp(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.padcastpage,
      page: () => PadcastPage(post: Get.arguments),
      binding: PadcastPageBilding(),
    ),
    GetPage(
      name: AppRoutes.postlinkpage,
      page: () => PostLinkPage(post: Get.arguments),
      binding: PostLinkPageBildig(),
    ),
    GetPage(
      name: AppRoutes.sucssecesignuppage,
      page: () => SucsseceSignUpPage(
        message: Get.arguments["message"],
        token: Get.arguments["token"],
      ),
      binding: SucsseceSignUpPageBilding(),
    ),
    GetPage(
      name: AppRoutes.writing,
      page: () => WritingPage(),
      binding: WritingPageBildng(),
    ),
    GetPage(
      name: AppRoutes.newArticle,
      page: () => WritingArticlesPage(),
      binding: WritingArticlesPageBildig(),
    ),
    GetPage(
      name: AppRoutes.newPodcast,
      page: () => WritingPodcastsPage(),
      binding: WritingPodcastPageBinding(),
    ),
  ];
}
