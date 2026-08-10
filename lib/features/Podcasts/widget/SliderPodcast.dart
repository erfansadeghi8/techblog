import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/features/Podcasts/padcastPageController/padcastPageController.dart';
import 'package:techblog/model/model.dart';

class SliderPodcast extends StatelessWidget {
  final padcastListModel post;

  SliderPodcast({super.key, required this.post});
  final Padcastpagecontroller padcastpagecontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final entries = padcastpagecontroller.getListPalyer(post.id!);
      padcastpagecontroller.currentPlaylist.assignAll(entries);
      return Positioned(
        left: 0,
        right: 0,
        bottom: 16,
        child: Center(
          child: Container(
            width: AppSizes.width(context) / 1.15,
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradiantColors.navbarAppGradiant,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          padcastpagecontroller.formatDuration(
                            padcastpagecontroller.totalPosition.value,
                          ),
                          style: TextStyle(
                            fontFamily: "dana",
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // اصلاح شده: نمایش زمان جاری به جای کل زمان
                        Text(
                          padcastpagecontroller.formatDuration(
                            padcastpagecontroller.currentPosition.value,
                          ),
                          style: TextStyle(
                            fontFamily: "dana",
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.amber,
                      inactiveTrackColor: Colors.grey[300],
                      thumbColor: Colors.amber,
                      overlayColor: Colors.red.withAlpha(32),
                      trackHeight: 6,
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Slider(
                        min: 0,
                        value: padcastpagecontroller
                            .currentPosition
                            .value
                            .inSeconds
                            .toDouble(),
                        max: padcastpagecontroller.totalPosition.value.inSeconds
                            .toDouble(),

                        onChangeStart: (_) =>
                            padcastpagecontroller.audiPlayer.pause(),
                        onChanged: (value) async {
                          await padcastpagecontroller.audiPlayer.seek(
                            Duration(seconds: value.toInt()),
                          );
                          padcastpagecontroller.audiPlayer.resume();
                          padcastpagecontroller.isPlaying.value = true;
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // اصلاح شده: ارسال لیست و پرانتز
                        GestureDetector(
                          onTap: () => {padcastpagecontroller.NextPadcast()},
                          child: Image.asset(
                            "assets/images/nextMusic.png",
                            width: 30,
                            height: 30,
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            if (padcastpagecontroller.currentsAudio.value ==
                                null) {
                              padcastpagecontroller.currentsAudio.value =
                                  entries.first.padcastFileList!;
                              padcastpagecontroller.currentIndex.value = 0;
                            }
                            if (padcastpagecontroller.isPlaying.value) {
                              await padcastpagecontroller.audiPlayer.pause();
                            } else {
                              await padcastpagecontroller.playAudio(
                                padcastpagecontroller.currentsAudio.value!,
                              );
                            }
                            padcastpagecontroller.isPlaying.value =
                                !padcastpagecontroller.isPlaying.value;
                          },
                          child: Image.asset(
                            padcastpagecontroller.isPlaying.value
                                ? "assets/images/pause.png"
                                : "assets/images/playMusic.png",
                            width: 40,
                            height: 40,
                            color: Colors.white,
                          ),
                        ),
                        // اصلاح شده: ارسال لیست و پرانتز
                        GestureDetector(
                          onTap: () => padcastpagecontroller.BackPadcast(),
                          child: Image.asset(
                            "assets/images/backMusic.png",
                            width: 30,
                            height: 30,
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await padcastpagecontroller.audiPlayer.seek(
                              Duration.zero,
                            );
                            padcastpagecontroller.currentPosition.value =
                                Duration.zero;
                            padcastpagecontroller.rotateicon();
                          },
                          child: RotationTransition(
                            turns: padcastpagecontroller.container,
                            child: Icon(
                              CupertinoIcons.refresh,
                              size: 35,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
