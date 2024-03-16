import 'package:cargo_hub/src/controllers/map_data_controller.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MapFilterWidget extends StatefulWidget {
  final MapDataController dataController;
  const MapFilterWidget({super.key, required this.dataController});

  @override
  State<MapFilterWidget> createState() => _MapFilterWidgetState();
}

class _MapFilterWidgetState extends State<MapFilterWidget> {
  bool isExpanded = false;
  bool isVisible = false;

  int howManyMovers = 0;
  bool toolsForDisassembly = false;
  bool rigging = false;

  double filterPositionSized = 55;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.all(20),
      height: isExpanded ? 250 : 50,
      width: isExpanded ? 250 : 50,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 79, 118, 125),
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Stack(
        children: [
          Align(
              alignment: Alignment.topRight,
              child: Container(
                  //margin: EdgeInsets.all(10),
                  //padding: EdgeInsets.all(10),
                  height: 50,
                  width: 50,
                  child: IconButton(
                    icon: isExpanded
                        ? Icon(
                            Icons.check_outlined,
                            size: 30,
                            color: BackgroundColor,
                          )
                        : Icon(
                            Icons.tune_outlined,
                            size: 30,
                            color: BackgroundColor,
                          ),
                    onPressed: () {
                      setState(() {
                        isExpanded = !isExpanded;
                        if (!isExpanded) {
                          widget.dataController.update();
                          widget.dataController.updateMap();
                        }
                      });
                    },
                  ))),
          if (isExpanded)
            Visibility(
                visible: isVisible,
                child: Column(
                  //mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Gap(50),
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(left: 10, right: 10),
                      height: filterPositionSized,
                      decoration: BoxDecoration(
                        color: PrimaryColor,
                        border: Border.all(
                          color: Colors.white,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            child: const Text(
                              'Грузчики',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            child: DropdownButton(
                              value: howManyMovers,
                              dropdownColor: Colors.white,
                              items: const [
                                DropdownMenuItem(
                                    value: 0,
                                    child: Text(
                                      'Без грузчиков',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    )),
                                DropdownMenuItem(
                                    value: 1,
                                    child: Text(
                                      '1 грузчик',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    )),
                                DropdownMenuItem(
                                    value: 2,
                                    child: Text(
                                      '2 грузчика',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    ))
                              ],
                              onChanged: (value) {
                                setState(() {
                                  howManyMovers = value!;
                                  widget.dataController
                                      .requiredNumbersOfMovers = howManyMovers;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(10),
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(left: 10, right: 10),
                      height: filterPositionSized,
                      decoration: BoxDecoration(
                        color: PrimaryColor,
                        border: Border.all(
                          color: Colors.white,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            child: const Text(
                              'Разборка',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            child: DropdownButton(
                              value: toolsForDisassembly,
                              dropdownColor: Colors.white,
                              items: const [
                                DropdownMenuItem(
                                    value: true,
                                    child: Text(
                                      'Есть',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    )),
                                DropdownMenuItem(
                                    value: false,
                                    child: Text(
                                      'Нет',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    ))
                              ],
                              onChanged: (value) {
                                setState(() {
                                  toolsForDisassembly = value!;
                                  widget.dataController.toolsForDisassembly =
                                      toolsForDisassembly;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(10),
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(left: 10, right: 10),
                      height: filterPositionSized,
                      decoration: BoxDecoration(
                        color: PrimaryColor,
                        border: Border.all(
                          color: Colors.white,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            child: const Text(
                              'Такелаж',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            child: DropdownButton(
                              value: rigging,
                              dropdownColor: Colors.white,
                              items: const [
                                DropdownMenuItem(
                                  value: true,
                                  child: Text(
                                    'Да',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                ),
                                DropdownMenuItem(
                                    value: false,
                                    child: Text(
                                      'Нет',
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 15),
                                    ))
                              ],
                              onChanged: (value) {
                                setState(() {
                                  rigging = value!;
                                  widget.dataController.rigging = rigging;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ))
        ],
      ),
      onEnd: () {
        setState(() {
          isVisible = !isVisible;
        });
      },
    );
  }
}
