import 'package:cargo_hub/src/theme/constants.dart';
import 'package:ru_phone_formatter/ru_phone_formatter.dart';
import 'package:email_validator/email_validator.dart';
import 'package:cargo_hub/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfilePage> {
  UserInfo info = MyTemplates.user1;
  bool edits = false;

  TextEditingController
    nameController = TextEditingController(),
    birthDateController = TextEditingController(),
    numberController = TextEditingController(),
    emailController = TextEditingController(),
    cardNumberController = TextEditingController();
  
  List<bool> editFields = <bool>[true,true,true,true,true];
  List<bool> correct = <bool>[true,true,true,true,true];
  
  Future<void> _selectDate(BuildContext context) async {
    DateTime selectedDate = info.birthDate;
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1900, 1),
        lastDate: DateTime.now());
    if (picked != null && picked != selectedDate) {
      setState(() {
        info.birthDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    nameController.text = info.name;
    birthDateController.text = DateFormat('dd.MM.yyyy').format(info.birthDate);
    numberController.text = info.number;
    emailController.text = info.email;
    cardNumberController.text = info.cards.firstWhere((element) => element.getID() == info.selectedCard).getLast4Digits();

    final ruFormatter = RuPhoneInputFormatter();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: const Text('Профиль'),
      ),
      body: Container(
        height: screenHeight - 2 * appBarHeight - navigationBarHeight,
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(Icons.person_pin, size: 250),
                ),
                Row(
                  children: [
                    Text("Имя: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(10),
                    Expanded(child: TextField(
                      readOnly: editFields[0],
                      controller: nameController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: -1),
                      ),
                    ),),
                    const Gap(10),
                    IconButton(onPressed: (){setState(() {
                      editFields[0] = !editFields[0];
                    });}, 
                    icon: const Icon(Icons.edit), color: PrimaryColor),
                  ],
                ),
                Row(
                  children: [
                    Text("Дата рождения: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(10),
                    Expanded(child: TextField(
                      readOnly: true,
                      controller: birthDateController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: -1),
                      ),
                    )),
                    const Gap(10),
                    IconButton(onPressed: (){setState(()=> _selectDate(context));}, 
                    icon: const Icon(Icons.edit), color: PrimaryColor),
                  ],
                ),
                Row(
                  children: [
                    Text("Номер телефона: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(10),
                    Expanded(child: TextField(
                      readOnly: editFields[2],
                      controller: numberController,
                      inputFormatters: [ruFormatter],
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: -1),
                      ),
                    ),),
                    const Gap(10),
                    IconButton(onPressed: (){setState(() {
                      editFields[2] = !editFields[2];
                    });}, 
                    icon: const Icon(Icons.edit), color: PrimaryColor),
                  ],
                ),
                Row(
                  children: [
                    Text("Почта: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(10),
                    Expanded(child: TextField(
                      readOnly: editFields[3],
                      controller: emailController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: -1),
                      ),
                      style: TextStyle(color: correct[3]?Colors.white:Colors.red),
                    ),),
                    const Gap(10),
                    IconButton(onPressed: (){setState(() {
                      editFields[3] = !editFields[3];
                    });},
                    icon: const Icon(Icons.edit), color: PrimaryColor),
                  ],
                ),
                Row(
                  children: [
                    Text("Номер курты: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(10),
                    Expanded(child: TextField(
                      readOnly: editFields[4],
                      controller: cardNumberController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: -1),
                      ),
                    )),
                    const Gap(10),
                    IconButton(
                      onPressed: () => showDialog(
                        context: context, 
                        builder: (BuildContext context) => AlertDialog(
                          title: const Text("Способы оплаты:"),
                          content: StatefulBuilder(
                            builder: (BuildContext context, StateSetter setState){
                              int? selectedCard = info.selectedCard;
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: info.cards.map((e) => RadioListTile(
                                  value: e.getID(),
                                  title: Text(e.getLast4Digits()),
                                  groupValue: selectedCard, 
                                  onChanged: (int? value){
                                    setState(() {
                                      selectedCard = value;
                                      info.selectedCard = selectedCard!;
                                    });
                                  },
                                  )).toList(),
                              );
                            },
                          ),
                          actions: [
                            TextButton(
                              onPressed: (){}, 
                              child: const Text("Добавить способ оплаты"),
                            ),
                          ],
                        ),
                      ).then((value){setState((){});}),
                      icon: const Icon(Icons.edit), color: PrimaryColor
                    ),
                  ],
                ),
              ],
            ),
            Center(
              child: ElevatedButton(
                  onLongPress: null,
                  onPressed: edits ? (){} : null, 
                  child: 
                    Text("Сохранить изменения", style: MyTemplates.defaultTextStyle.copyWith(color: Colors.black))),
            ),
          ],
        ),
      ),
    );
  }
}
