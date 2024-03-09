import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'big_order_box.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';

class SmallOrderBox extends StatelessWidget {
  final OrderInfo info;
  final bool isCurrentOrder;
  const SmallOrderBox({
    super.key,
    required this.isCurrentOrder,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    DateTime date = info.date;
    String title = info.title, addrFrom = info.addrFrom, addrTo = info.addrTo;
    return Container(
      height: 250, //!!!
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
                    TextSpan(text: "$addrFrom → $addrTo"),
                  ]),
            ),
            const Gap(10),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      PageRouteBuilder(
                          pageBuilder: (_, __, ___) => Scaffold(
                                appBar: AppBar(
                                  title: const Text('Заказ 1488'),
                                  toolbarHeight: appBarHeight,
                                ),
                                body: Center(
                                  child: BigOrderBox(
                                      info: info,
                                      isCurrentOrder: isCurrentOrder),
                                ),
                              ),
                          transitionDuration: const Duration(milliseconds: 500),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin = Offset(0.0, 1.0);
                            const end = Offset.zero;
                            const curve = Curves.easeInOutCubic;

                            final tween = Tween(begin: begin, end: end);
                            final curvedAnimation = CurvedAnimation(
                              parent: animation,
                              curve: curve,
                            );

                            return SlideTransition(
                              position: tween.animate(curvedAnimation),
                              child: child,
                            );
                          }));
                },
                child: Text("Показать полностью",
                    style: MyTemplates.defaultTextStyle
                        .copyWith(color: Colors.black)),
              ),
            ),
          ]),
    );
  }
}
