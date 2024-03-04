import 'package:cargo_hub/pages/widgets/refresh_widget.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'package:gap/gap.dart';

class ExpandedStatisticsWidget extends StatefulWidget {
  const ExpandedStatisticsWidget({super.key});

  @override
  State<ExpandedStatisticsWidget> createState() =>
      _ExpandedStatisticsWidgetState();
}

class ListViewScrollController {
  late ItemScrollController itemScrollController;
  late bool _isScrollable;
  VoidCallback updateListState = () {};
  void setFunction(VoidCallback func) {
    updateListState = func;
  }

  ListViewScrollController() {
    _isScrollable = true;
    itemScrollController = ItemScrollController();
  }

  ScrollPhysics getScrollPhysics() {
    return _isScrollable
        ? BouncingScrollPhysics()
        : NeverScrollableScrollPhysics();
  }

  void changeScrollPhysics() {
    _isScrollable = !_isScrollable;
    updateListState();
  }
}

List<OrderInfo> ordersInfo = <OrderInfo>[
  OrderInfo(
      date: DateTime.now(),
      title: "Вынос квартиры 5500 3 человека (незаконно)",
      addrFrom: "Улица Пушкина 1 корпус блять 2 нахуй",
      addrTo: "Дом Колотушкина 2",
      description:
          "Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.",
      clientName: "Фикалис А.П."),
  OrderInfo(
      date: DateTime.now(),
      title: "Заказ 1488р перевозка скибиди туалет это просто полный пиздец",
      addrFrom: "Улица Яхтенная дом 9 корпу 1",
      addrTo: "Улица яхтенная дом 9 корпус 2",
      description:
          "Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!",
      clientName: "Камера М.Н."),
  OrderInfo(
      date: DateTime.now(),
      title: "Новый заказ перевезти холодильник 6000р",
      addrFrom: "Валдайская резиденция бункер 1",
      addrTo: "Мавзолей Ленина Красная Площадь",
      description: "внутрь холодильника не заглядывать",
      clientName: "Удмурт В.В.")
];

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

  @override
  Widget build(BuildContext context) {
    DateTime date = widget.info.date;
    String title = widget.info.title,
        addrFrom = widget.info.addrFrom,
        addrTo = widget.info.addrTo,
        description = widget.info.description,
        clientName = widget.info.clientName;
    ScrollController listViewScroll = ScrollController();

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
            Flexible(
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
                ])),
            const Gap(10),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(300, 50), //???
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13.0), //???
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
            duration: Duration(milliseconds: 500), curve: Curves.bounceOut);
        widget.scrollController.itemScrollController.scrollTo(
            index: widget.index, duration: const Duration(milliseconds: 200));
      },
    );
  }
}

class _ExpandedStatisticsWidgetState extends State<ExpandedStatisticsWidget> {
  ListViewScrollController listViewScrollController =
      ListViewScrollController();
  final keyRefresh = GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    listViewScrollController.updateListState = ControllerListUpdate;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return buildList();
  }

  Future ControllerListUpdate() async {
    setState(() {});
  }

  Future updateDate() async {
    keyRefresh.currentState?.show();
    setState(() {});
  }

  Widget buildList() => ordersInfo.isEmpty
      ? const Center(
          child: CircularProgressIndicator(),
        )
      : RefreshWidget(
          keyRefresh: keyRefresh,
          onRefresh: updateDate,
          child: ScrollablePositionedList.builder(
            itemScrollController: listViewScrollController.itemScrollController,
            shrinkWrap: true,
            physics: listViewScrollController.getScrollPhysics(),
            itemCount: ordersInfo.length,
            itemBuilder: (BuildContext context, int index) {
              return ExpandingBox(
                index: index,
                info: ordersInfo[index],
                scrollController: listViewScrollController,
              );
            },
          ),
        );
}
