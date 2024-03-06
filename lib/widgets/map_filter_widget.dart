import 'package:cargo_hub/src/controllers/map_data_controller.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.all(20),
      height: isExpanded ? 300 : 50,
      width: isExpanded ? screenWidth : 50,
      decoration: BoxDecoration(
        color: PrimaryColor,
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Stack(
        children: [
          Align(
              alignment: Alignment.topRight,
              child: SizedBox(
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
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 50, left: 10, bottom: 20),
                          child: const Text(
                            'Количество грузчиков',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 50, right: 10, bottom: 20),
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
                                widget.dataController.requiredNumbersOfMovers =
                                    howManyMovers;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, left: 10, bottom: 20),
                          child: const Text(
                            'Разборка',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, right: 10, bottom: 20),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, left: 10, bottom: 20),
                          child: const Text(
                            'Такелаж',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, right: 10, bottom: 20),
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
