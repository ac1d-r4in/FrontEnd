import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'scroll_controller.dart';

import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:gap/gap.dart';

class ExpandingBox extends StatefulWidget {
  final OrderInfo info;
  final ListViewScrollController scrollController;
  final int index;
  const ExpandingBox(
      {super.key,
      required this.index,
      required this.info,
      required this.scrollController}); //???

  @override
  State<ExpandingBox> createState() => _ExpandingBoxState();
}

class _ExpandingBoxState extends State<ExpandingBox> {
  double expandedMargin = screenHeight * 0.01;
  bool isExpand = false;

  GestureDetector wrapImageInGestDet(Image img) {
    return GestureDetector(
      child: img,
      onTap: () {
        showImageViewer(context, img.image, swipeDismissible: true);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    DateTime date = widget.info.date;
    String title = widget.info.title,
        addrFrom = widget.info.addrFrom,
        addrTo = widget.info.addrTo,
        description = widget.info.description,
        clientName = widget.info.clientName;
    List<GestureDetector> image_gestdects =
        widget.info.images.map((e) => wrapImageInGestDet(e)).toList();
    ScrollController listViewScroll = ScrollController();
    PageController imageCarouselSwipe = PageController();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: isExpand
          ? (screenHeight - 2 * appBarHeight - navigationBarHeight) -
              1 * expandedMargin
          : 250, //!!!
      alignment: Alignment.center,
      margin: EdgeInsets.all(expandedMargin),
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
                    physics: isExpand
                        ? BouncingScrollPhysics()
                        : NeverScrollableScrollPhysics(),
                    children: [
                  RichText(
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
                                  .copyWith(fontWeight: FontWeight.bold)),
                          TextSpan(text: "$addrFrom\n\n"),
                          TextSpan(
                              text: "Разгрузка: ",
                              style: MyTemplates.defaultTextStyle
                                  .copyWith(fontWeight: FontWeight.bold)),
                          TextSpan(text: "$addrTo\n\n"),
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
                  const Gap(10),
                  SizedBox(
                    height: 300, //!!!
                    child: PageView(
                      controller: imageCarouselSwipe,
                      children: image_gestdects,
                    ),
                  ),
                ])),
            const Gap(10),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(300, 50), //!!! ???
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13.0), //??? !!!
                    side: const BorderSide(
                        color: Color.fromRGBO(186, 186, 186, 100), width: 2.0),
                  ),
                  backgroundColor: const Color.fromRGBO(246, 233, 208, 100),
                ),
                onPressed: () {
                  setState(() {
                    isExpand = !isExpand;
                    widget.scrollController.changeScrollPhysics();
                  });
                },
                child: Text(isExpand ? "Свернуть" : "Открыть полностью",
                    style: MyTemplates.defaultTextStyle
                        .copyWith(color: Colors.black)),
              ),
            ),
          ]),
      onEnd: () {
        listViewScroll.animateTo(0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.bounceOut);
        widget.scrollController.itemScrollController.scrollTo(
            index: widget.index, duration: const Duration(milliseconds: 200));
      },
    );
  }
}
