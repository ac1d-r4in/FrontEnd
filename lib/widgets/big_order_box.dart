import 'dart:io';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter/gestures.dart';
import 'package:image_picker/image_picker.dart';
import 'package:map_launcher/map_launcher.dart';
import 'full_screen_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';

class BigOrderBox extends StatefulWidget {
  final OrderInfo info;
  final bool isCurrentOrder;
  const BigOrderBox({
    super.key,
    required this.info,
    required this.isCurrentOrder,
  });

  @override
  State<BigOrderBox> createState() => _ExpandingBoxState();
}

class _ExpandingBoxState extends State<BigOrderBox> {
  GestureDetector wrapImageInGestDet(Image img) {
    return GestureDetector(
      child: SizedBox(height: 100, width: 100, child: img),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return FullScreenImage(img: img);
        }));
      },
      onLongPress: () {
        int indexToDelete = widget.info.images.indexOf(img);
        setState(() {
          widget.info.images.removeAt(indexToDelete);
        });
      },
    );
  }

  Widget buttonArray() {
    return widget.isCurrentOrder
        ? Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                      onPressed: () {
                        //на страницу чата с поддержкой
                      },
                      icon: const Icon(Icons.question_mark),
                      color: PrimaryColor),
                  IconButton(
                      onPressed: () async {
                        XFile? photo = await ImagePicker()
                            .pickImage(source: ImageSource.camera);
                        if (photo != null) {
                          setState(() {
                            widget.info.images
                                .add(Image.file(File(photo.path)));
                          });
                        }
                      },
                      icon: const Icon(Icons.photo_camera),
                      color: PrimaryColor),
                  IconButton(
                      onPressed: () {
                        String num = widget.info.clientNumber;
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Звонок заказчику"),
                              content:
                                  Text("Позвонить заказчику по номеру $num?"),
                              actions: [
                                TextButton(
                                  child: const Text("Отмена"),
                                  onPressed: () {},
                                ),
                                TextButton(
                                  child: const Text("Позвонить"),
                                  onPressed: () async {
                                    launchCaller() async {
                                      const url = "tel:+79817085783";
                                      if (await canLaunch(url)) {
                                        await launch(url);
                                      } else {
                                        throw 'Could not launch $url';
                                      }
                                    }

                                    launchCaller();
                                    //нужно разрешение на доступ к звонкам?
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                      icon: const Icon(Icons.call),
                      color: PrimaryColor),
                ],
              ),
              const Gap(10),
              ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "Завершить заказ",
                    style: MyTemplates.defaultTextStyle
                        .copyWith(color: Colors.black),
                  ))
            ],
          )
        : ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              "Назад",
              style: MyTemplates.defaultTextStyle.copyWith(color: Colors.black),
            ));
  }

  Future<void> openInstalledMap(Coords destination) async {
    final avaliableMaps = await MapLauncher.installedMaps;

    showModalBottomSheet(
        context: context,
        builder: (
          BuildContext context,
        ) {
          return SafeArea(
              child: Column(
            children: [
              Expanded(
                  child: SingleChildScrollView(
                child: Wrap(
                  children: [
                    for (var map in avaliableMaps)
                      ListTile(
                        title: Text(map.mapName),
                        onTap: () {
                          map.showMarker(
                            coords: destination,
                            title: 'Центральный район',
                          );
                        },
                      )
                  ],
                ),
              ))
            ],
          ));
        });
  }

  @override
  Widget build(BuildContext context) {
    DateTime date = widget.info.date;
    String title = widget.info.title,
        addrFrom = widget.info.addrFrom,
        addrTo = widget.info.addrTo,
        description = widget.info.description,
        clientName = widget.info.clientName;

    ScrollController listViewScroll = ScrollController(),
        imageListScroll = ScrollController();
    List<Widget> imageFulls = widget.info.images
        .map((e) => Row(children: [wrapImageInGestDet(e), const Gap(1)]))
        .toList();

    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(100, 53, 51, 76),
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
                child: ListView(
                    controller: listViewScroll,
                    shrinkWrap: true,
                    primary: false,
                    physics: const BouncingScrollPhysics(),
                    children: [
                  RichText(
                    softWrap: true,
                    overflow: TextOverflow.fade,
                    text: TextSpan(
                        text:
                            "${DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(date)}\n\n",
                        style: MyTemplates.defaultTextStyle,
                        children: <TextSpan>[
                          TextSpan(
                              text: "$title\n\n",
                              style: MyTemplates.defaultTextStyle
                                  .copyWith(fontWeight: FontWeight.bold)),
                          TextSpan(
                            text: "Погрузка: ",
                            style: MyTemplates.defaultTextStyle
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                              text: "$addrFrom\n\n",
                              recognizer: widget.isCurrentOrder
                                  ? (TapGestureRecognizer()
                                    ..onTap = () {
                                      openInstalledMap(
                                          Coords(59.915909, 30.421128));
                                    })
                                  : null),
                          TextSpan(
                            text: "Разгрузка: ",
                            style: MyTemplates.defaultTextStyle
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                              text: "$addrTo\n\n",
                              recognizer: widget.isCurrentOrder
                                  ? (TapGestureRecognizer()
                                    ..onTap = () {
                                      openInstalledMap(
                                          Coords(59.973744, 30.308591));
                                    })
                                  : null),
                          TextSpan(
                              text: "Описание: ",
                              style: MyTemplates.defaultTextStyle
                                  .copyWith(fontWeight: FontWeight.bold)),
                          TextSpan(text: "$description\n\n"),
                          TextSpan(
                              text: "Заказчик: ",
                              style: MyTemplates.defaultTextStyle
                                  .copyWith(fontWeight: FontWeight.bold)),
                          TextSpan(text: clientName),
                        ]),
                  ),
                ])),
            const Gap(10),
            imageFulls.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Прикрепленные фотографии:",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      const Gap(5),
                      SizedBox(
                        height: 100, //!!!
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          controller: imageListScroll,
                          children: imageFulls,
                        ),
                      ),
                    ],
                  )
                : const Gap(0),
            const Gap(10),
            Center(
              child: buttonArray(),
            ),
          ]),
    );
  }
}
