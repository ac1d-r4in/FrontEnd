import 'package:cargo_hub/src/templates.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:ru_phone_formatter/ru_phone_formatter.dart';
import 'package:flutter/services.dart';
import 'package:email_validator/email_validator.dart';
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

  bool _enterCode = false, _enterEmailCode = false;

  final Map<String, TextEditingController> _controllers = {
    'name': TextEditingController(),
    'birth_date': TextEditingController(),
    'phone_number': TextEditingController(),
    'email': TextEditingController(),
    'card_number': TextEditingController(),
    'edit_phone': TextEditingController(),
    'msg_code': TextEditingController(),
    'edit_email': TextEditingController(),
    'letter_code': TextEditingController(),
  };

  void onIncorrectInput(String msgText, BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
              content: Text(msgText),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("OK", style: TextStyle(color: PrimaryColor)),
                ),
              ],
            ));
  }

  bool isValidPhoneNumber(String value) =>
      RegExp(r'^((\+7|8) \(\d{3}\) \d{3}-\d{2}-\d{2})$').hasMatch(value);

  void defaultEditing() => setState(() {
        _controllers['edit_phone']!.text = "";
        _controllers['edit_email']!.text = "";
        _controllers['msg_code']!.text = "";
        _controllers['letter_code']!.text = "";

        _enterCode = false;
        _enterEmailCode = false;
      });

  @override
  Widget build(BuildContext context) {
    _controllers['name']!.text = info.name;
    _controllers['birth_date']!.text =
        DateFormat('dd.MM.yyyy').format(info.birthDate);
    _controllers['phone_number']!.text = info.number;
    _controllers['email']!.text = info.email;
    _controllers['card_number']!.text = info.cards
        .firstWhere((element) => element.getID() == info.selectedCard)
        .getLast4Digits();

    final ruFormatter = RuPhoneInputFormatter();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        //toolbarHeight: appBarHeight,
        title: const Text('Профиль'),
      ),
      body: CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              //height: MediaQuery.of(context).size.height,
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Center(
                    child: Icon(Icons.person_pin, size: 250),
                  ),
                  Row(
                    children: [
                      Text("Имя: ",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      const Gap(10),
                      Expanded(
                        child: TextField(
                          readOnly: true,
                          controller: _controllers['name']!,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.only(bottom: -1),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text("Дата рождения: ",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      const Gap(10),
                      Expanded(
                          child: TextField(
                        readOnly: true,
                        controller: _controllers['birth_date']!,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.only(bottom: -1),
                        ),
                      )),
                    ],
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Text("Телефон: ",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      Expanded(
                        child: TextField(
                          readOnly: true,
                          controller: _controllers['phone_number']!,
                          inputFormatters: [ruFormatter],
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.only(bottom: -1),
                          ),
                        ),
                      ),
                      const Gap(10),
                      IconButton(
                          onPressed: () => showDialog(
                                context: context,
                                builder: (BuildContext context) => AlertDialog(
                                  title: const Text("Изменить номер телефона:"),
                                  content: StatefulBuilder(builder:
                                      (BuildContext context,
                                          StateSetter setState) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: TextField(
                                                controller:
                                                    _controllers['edit_phone']!,
                                                inputFormatters: [ruFormatter],
                                                style: MyTemplates
                                                    .defaultTextStyle,
                                                keyboardType:
                                                    TextInputType.phone,
                                                textCapitalization:
                                                    TextCapitalization.words,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      "Введите новый номер",
                                                  labelStyle: MyTemplates
                                                      .defaultTextStyle
                                                      .copyWith(
                                                          color: Colors.grey),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .always,
                                                  contentPadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                          vertical: 5),
                                                  enabledBorder:
                                                      const UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                    color: Colors.white,
                                                  )),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                    color: PrimaryColor,
                                                  )),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                                onPressed: () => isValidPhoneNumber(
                                                        _controllers[
                                                                'edit_phone']!
                                                            .text)
                                                    ? setState(
                                                        () => _enterCode = true)
                                                    : onIncorrectInput(
                                                        "Некорректный номер телефона!",
                                                        context),
                                                icon: const Icon(Icons.check),
                                                color: PrimaryColor),
                                          ],
                                        ),
                                        const Gap(10),
                                        TextField(
                                          enabled: _enterCode,
                                          controller: _controllers['msg_code']!,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(4),
                                          ],
                                          style: MyTemplates.defaultTextStyle,
                                          keyboardType: TextInputType.number,
                                          textCapitalization:
                                              TextCapitalization.words,
                                          decoration: InputDecoration(
                                            labelText: "Введите код из смс:",
                                            labelStyle: MyTemplates
                                                .defaultTextStyle
                                                .copyWith(color: Colors.grey),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.always,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 5),
                                            enabledBorder:
                                                const UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                              color: Colors.white,
                                            )),
                                            focusedBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                              color: PrimaryColor,
                                            )),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                  actions: [
                                    TextButton(
                                      child: Text("Отмена",
                                          style:
                                              TextStyle(color: PrimaryColor)),
                                      onPressed: () => Navigator.pop(context),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        if (_controllers['msg_code']!.text ==
                                            MyTemplates.smsCode) {
                                          setState(() => info.number =
                                              _controllers['edit_phone']!.text);
                                          Navigator.pop(context);
                                          // ScaffoldMessenger.of(context)
                                          //     .showSnackBar(const SnackBar(
                                          //   content: Text(
                                          //       "Телефон успешно изменен!"),
                                          //   duration: Duration(seconds: 3),
                                          // )
                                          // );
                                        } else if (_enterCode) {
                                          onIncorrectInput(
                                              "Неверный код из смс!", context);
                                        }
                                      },
                                      child: Text("Изменить номер",
                                          style:
                                              TextStyle(color: PrimaryColor)),
                                    ),
                                  ],
                                ),
                              ).then((value) {
                                setState(() => defaultEditing());
                              }),
                          icon: const Icon(Icons.edit),
                          color: PrimaryColor),
                    ],
                  ),
                  Row(
                    children: [
                      Text("Почта: ",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      const Gap(10),
                      Expanded(
                        child: TextField(
                          readOnly: true,
                          controller: _controllers['email']!,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.only(bottom: -1),
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const Gap(10),
                      IconButton(
                          onPressed: () => showDialog(
                                context: context,
                                builder: (BuildContext context) => AlertDialog(
                                  title: const Text(
                                      "Изменить адрес электронной почты:"),
                                  content: StatefulBuilder(builder:
                                      (BuildContext context,
                                          StateSetter setState) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: TextField(
                                                controller:
                                                    _controllers['edit_email']!,
                                                style: MyTemplates
                                                    .defaultTextStyle,
                                                keyboardType:
                                                    TextInputType.emailAddress,
                                                textCapitalization:
                                                    TextCapitalization.none,
                                                decoration: InputDecoration(
                                                  labelText:
                                                      "Введите новый адрес",
                                                  labelStyle: MyTemplates
                                                      .defaultTextStyle
                                                      .copyWith(
                                                          color: Colors.grey),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .always,
                                                  contentPadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                          vertical: 5),
                                                  enabledBorder:
                                                      const UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                    color: Colors.white,
                                                  )),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                    color: PrimaryColor,
                                                  )),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                                onPressed: () => EmailValidator
                                                        .validate(
                                                            _controllers[
                                                                    'edit_email']!
                                                                .text)
                                                    ? setState(() =>
                                                        _enterEmailCode = true)
                                                    : onIncorrectInput(
                                                        "Некорректный адрес!",
                                                        context),
                                                icon: const Icon(Icons.check),
                                                color: PrimaryColor),
                                          ],
                                        ),
                                        const Gap(10),
                                        TextField(
                                          enabled: _enterEmailCode,
                                          controller:
                                              _controllers['letter_code']!,
                                          style: MyTemplates.defaultTextStyle,
                                          textCapitalization:
                                              TextCapitalization.words,
                                          decoration: InputDecoration(
                                            labelText: "Введите код из письма:",
                                            labelStyle: MyTemplates
                                                .defaultTextStyle
                                                .copyWith(color: Colors.grey),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.always,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 5),
                                            enabledBorder:
                                                const UnderlineInputBorder(
                                                    borderSide: BorderSide(
                                              color: Colors.white,
                                            )),
                                            focusedBorder: UnderlineInputBorder(
                                                borderSide: BorderSide(
                                              color: PrimaryColor,
                                            )),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                  actions: [
                                    TextButton(
                                      child: Text("Отмена",
                                          style:
                                              TextStyle(color: PrimaryColor)),
                                      onPressed: () => Navigator.pop(context),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        if (_controllers['letter_code']!.text ==
                                            MyTemplates.letterCode) {
                                          setState(() => info.email =
                                              _controllers['edit_email']!
                                                  .text
                                                  .toLowerCase());
                                          Navigator.pop(context);
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                            content:
                                                Text("Адрес успешно изменен!"),
                                            duration: Duration(seconds: 3),
                                          ));
                                        } else if (_enterEmailCode) {
                                          onIncorrectInput(
                                              "Неверный код из письма!",
                                              context);
                                        }
                                      },
                                      child: Text("Изменить адрес",
                                          style:
                                              TextStyle(color: PrimaryColor)),
                                    ),
                                  ],
                                ),
                              ).then((value) {
                                setState(() => defaultEditing());
                              }),
                          icon: const Icon(Icons.edit),
                          color: PrimaryColor),
                    ],
                  ),
                  Row(
                    children: [
                      Text("Номер карты: ",
                          style: MyTemplates.defaultTextStyle
                              .copyWith(fontWeight: FontWeight.bold)),
                      const Gap(10),
                      Expanded(
                          child: TextField(
                        readOnly: true,
                        controller: _controllers['card_number']!,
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
                                    builder: (BuildContext context,
                                        StateSetter setState) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: info.cards
                                            .map((e) => RadioListTile(
                                                  value: e.getID(),
                                                  title:
                                                      Text(e.getLast4Digits()),
                                                  groupValue: info.selectedCard,
                                                  onChanged: (int? value) {
                                                    setState(() => info
                                                        .selectedCard = value!);
                                                  },
                                                ))
                                            .toList(),
                                      );
                                    },
                                  ),
                                  actions: [
                                    TextButton(
                                      child: Text("Отмена",
                                          style:
                                              TextStyle(color: PrimaryColor)),
                                      onPressed: () => Navigator.pop(context),
                                    ),
                                    TextButton(
                                        child: Text("Добавить",
                                            style:
                                                TextStyle(color: PrimaryColor)),
                                        onPressed: () {}),
                                  ],
                                ),
                              ).then((value) {
                                setState(() {});
                              }),
                          icon: const Icon(Icons.edit),
                          color: PrimaryColor),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// SingleChildScrollView(
//         physics: const NeverScrollableScrollPhysics(),
//         // slivers: [
//         //   SliverFillRemaining(
//         //     hasScrollBody: false,
//         child: Container(
//           //height: MediaQuery.of(context).size.height,
//           alignment: Alignment.center,
//           margin: const EdgeInsets.all(10),
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: const Color.fromARGB(100, 53, 51, 76),
//             border: Border.all(
//               color: Colors.white,
//             ),
//             borderRadius: const BorderRadius.all(Radius.circular(10)),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               const Center(
//                 child: Icon(Icons.person_pin, size: 250),
//               ),
//               Row(
//                 children: [
//                   Text("Имя: ",
//                       style: MyTemplates.defaultTextStyle
//                           .copyWith(fontWeight: FontWeight.bold)),
//                   const Gap(10),
//                   Expanded(
//                     child: TextField(
//                       readOnly: true,
//                       controller: _controllers['name']!,
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                         contentPadding: EdgeInsets.only(bottom: -1),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Text("Дата рождения: ",
//                       style: MyTemplates.defaultTextStyle
//                           .copyWith(fontWeight: FontWeight.bold)),
//                   const Gap(10),
//                   Expanded(
//                       child: TextField(
//                     readOnly: true,
//                     controller: _controllers['birth_date']!,
//                     decoration: const InputDecoration(
//                       border: InputBorder.none,
//                       focusedBorder: InputBorder.none,
//                       enabledBorder: InputBorder.none,
//                       errorBorder: InputBorder.none,
//                       disabledBorder: InputBorder.none,
//                       contentPadding: EdgeInsets.only(bottom: -1),
//                     ),
//                   )),
//                 ],
//               ),
//               const Gap(10),
//               Text("Номер телефона: ",
//                   style: MyTemplates.defaultTextStyle
//                       .copyWith(fontWeight: FontWeight.bold)),
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       readOnly: true,
//                       controller: _controllers['phone_number']!,
//                       inputFormatters: [ruFormatter],
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                         focusedBorder: InputBorder.none,
//                         enabledBorder: InputBorder.none,
//                         errorBorder: InputBorder.none,
//                         disabledBorder: InputBorder.none,
//                         contentPadding: EdgeInsets.only(bottom: -1),
//                       ),
//                     ),
//                   ),
//                   const Gap(10),
//                   IconButton(
//                       onPressed: () => showDialog(
//                             context: context,
//                             builder: (BuildContext context) => AlertDialog(
//                               title: const Text("Изменить номер телефона:"),
//                               content: StatefulBuilder(builder:
//                                   (BuildContext context, StateSetter setState) {
//                                 return Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: TextField(
//                                             controller:
//                                                 _controllers['edit_phone']!,
//                                             inputFormatters: [ruFormatter],
//                                             style: MyTemplates.defaultTextStyle,
//                                             keyboardType: TextInputType.phone,
//                                             textCapitalization:
//                                                 TextCapitalization.words,
//                                             decoration: InputDecoration(
//                                               labelText: "Введите новый номер",
//                                               labelStyle: MyTemplates
//                                                   .defaultTextStyle
//                                                   .copyWith(color: Colors.grey),
//                                               floatingLabelBehavior:
//                                                   FloatingLabelBehavior.always,
//                                               contentPadding:
//                                                   const EdgeInsets.symmetric(
//                                                       vertical: 5),
//                                               enabledBorder:
//                                                   const UnderlineInputBorder(
//                                                       borderSide: BorderSide(
//                                                 color: Colors.white,
//                                               )),
//                                               focusedBorder:
//                                                   UnderlineInputBorder(
//                                                       borderSide: BorderSide(
//                                                 color: PrimaryColor,
//                                               )),
//                                             ),
//                                           ),
//                                         ),
//                                         IconButton(
//                                             onPressed: () => isValidPhoneNumber(
//                                                     _controllers['edit_phone']!
//                                                         .text)
//                                                 ? setState(
//                                                     () => _enterCode = true)
//                                                 : onIncorrectInput(
//                                                     "Некорректный номер телефона!",
//                                                     context),
//                                             icon: const Icon(Icons.check),
//                                             color: PrimaryColor),
//                                       ],
//                                     ),
//                                     const Gap(10),
//                                     TextField(
//                                       enabled: _enterCode,
//                                       controller: _controllers['msg_code']!,
//                                       inputFormatters: [
//                                         FilteringTextInputFormatter.digitsOnly,
//                                         LengthLimitingTextInputFormatter(4),
//                                       ],
//                                       style: MyTemplates.defaultTextStyle,
//                                       keyboardType: TextInputType.number,
//                                       textCapitalization:
//                                           TextCapitalization.words,
//                                       decoration: InputDecoration(
//                                         labelText: "Введите код из смс:",
//                                         labelStyle: MyTemplates.defaultTextStyle
//                                             .copyWith(color: Colors.grey),
//                                         floatingLabelBehavior:
//                                             FloatingLabelBehavior.always,
//                                         contentPadding:
//                                             const EdgeInsets.symmetric(
//                                                 vertical: 5),
//                                         enabledBorder:
//                                             const UnderlineInputBorder(
//                                                 borderSide: BorderSide(
//                                           color: Colors.white,
//                                         )),
//                                         focusedBorder: UnderlineInputBorder(
//                                             borderSide: BorderSide(
//                                           color: PrimaryColor,
//                                         )),
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               }),
//                               actions: [
//                                 TextButton(
//                                   child: Text("Отмена",
//                                       style: TextStyle(color: PrimaryColor)),
//                                   onPressed: () => Navigator.pop(context),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     if (_controllers['msg_code']!.text ==
//                                         MyTemplates.smsCode) {
//                                       setState(() => info.number =
//                                           _controllers['edit_phone']!.text);
//                                       Navigator.pop(context);
//                                       // ScaffoldMessenger.of(context)
//                                       //     .showSnackBar(const SnackBar(
//                                       //   content: Text(
//                                       //       "Телефон успешно изменен!"),
//                                       //   duration: Duration(seconds: 3),
//                                       // )
//                                       // );
//                                     } else if (_enterCode) {
//                                       onIncorrectInput(
//                                           "Неверный код из смс!", context);
//                                     }
//                                   },
//                                   child: Text("Изменить номер",
//                                       style: TextStyle(color: PrimaryColor)),
//                                 ),
//                               ],
//                             ),
//                           ).then((value) {
//                             setState(() => defaultEditing());
//                           }),
//                       icon: const Icon(Icons.edit),
//                       color: PrimaryColor),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Text("Почта: ",
//                       style: MyTemplates.defaultTextStyle
//                           .copyWith(fontWeight: FontWeight.bold)),
//                   const Gap(10),
//                   Expanded(
//                     child: TextField(
//                       readOnly: true,
//                       controller: _controllers['email']!,
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                         focusedBorder: InputBorder.none,
//                         enabledBorder: InputBorder.none,
//                         disabledBorder: InputBorder.none,
//                         contentPadding: EdgeInsets.only(bottom: -1),
//                       ),
//                       style: const TextStyle(color: Colors.white),
//                     ),
//                   ),
//                   const Gap(10),
//                   IconButton(
//                       onPressed: () => showDialog(
//                             context: context,
//                             builder: (BuildContext context) => AlertDialog(
//                               title: const Text(
//                                   "Изменить адрес электронной почты:"),
//                               content: StatefulBuilder(builder:
//                                   (BuildContext context, StateSetter setState) {
//                                 return Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: TextField(
//                                             controller:
//                                                 _controllers['edit_email']!,
//                                             style: MyTemplates.defaultTextStyle,
//                                             keyboardType:
//                                                 TextInputType.emailAddress,
//                                             textCapitalization:
//                                                 TextCapitalization.none,
//                                             decoration: InputDecoration(
//                                               labelText: "Введите новый адрес",
//                                               labelStyle: MyTemplates
//                                                   .defaultTextStyle
//                                                   .copyWith(color: Colors.grey),
//                                               floatingLabelBehavior:
//                                                   FloatingLabelBehavior.always,
//                                               contentPadding:
//                                                   const EdgeInsets.symmetric(
//                                                       vertical: 5),
//                                               enabledBorder:
//                                                   const UnderlineInputBorder(
//                                                       borderSide: BorderSide(
//                                                 color: Colors.white,
//                                               )),
//                                               focusedBorder:
//                                                   UnderlineInputBorder(
//                                                       borderSide: BorderSide(
//                                                 color: PrimaryColor,
//                                               )),
//                                             ),
//                                           ),
//                                         ),
//                                         IconButton(
//                                             onPressed: () =>
//                                                 EmailValidator.validate(
//                                                         _controllers[
//                                                                 'edit_email']!
//                                                             .text)
//                                                     ? setState(() =>
//                                                         _enterEmailCode = true)
//                                                     : onIncorrectInput(
//                                                         "Некорректный адрес!",
//                                                         context),
//                                             icon: const Icon(Icons.check),
//                                             color: PrimaryColor),
//                                       ],
//                                     ),
//                                     const Gap(10),
//                                     TextField(
//                                       enabled: _enterEmailCode,
//                                       controller: _controllers['letter_code']!,
//                                       style: MyTemplates.defaultTextStyle,
//                                       textCapitalization:
//                                           TextCapitalization.words,
//                                       decoration: InputDecoration(
//                                         labelText: "Введите код из письма:",
//                                         labelStyle: MyTemplates.defaultTextStyle
//                                             .copyWith(color: Colors.grey),
//                                         floatingLabelBehavior:
//                                             FloatingLabelBehavior.always,
//                                         contentPadding:
//                                             const EdgeInsets.symmetric(
//                                                 vertical: 5),
//                                         enabledBorder:
//                                             const UnderlineInputBorder(
//                                                 borderSide: BorderSide(
//                                           color: Colors.white,
//                                         )),
//                                         focusedBorder: UnderlineInputBorder(
//                                             borderSide: BorderSide(
//                                           color: PrimaryColor,
//                                         )),
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               }),
//                               actions: [
//                                 TextButton(
//                                   child: Text("Отмена",
//                                       style: TextStyle(color: PrimaryColor)),
//                                   onPressed: () => Navigator.pop(context),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     if (_controllers['letter_code']!.text ==
//                                         MyTemplates.letterCode) {
//                                       setState(() => info.email =
//                                           _controllers['edit_email']!
//                                               .text
//                                               .toLowerCase());
//                                       Navigator.pop(context);
//                                       ScaffoldMessenger.of(context)
//                                           .showSnackBar(const SnackBar(
//                                         content: Text("Адрес успешно изменен!"),
//                                         duration: Duration(seconds: 3),
//                                       ));
//                                     } else if (_enterEmailCode) {
//                                       onIncorrectInput(
//                                           "Неверный код из письма!", context);
//                                     }
//                                   },
//                                   child: Text("Изменить адрес",
//                                       style: TextStyle(color: PrimaryColor)),
//                                 ),
//                               ],
//                             ),
//                           ).then((value) {
//                             setState(() => defaultEditing());
//                           }),
//                       icon: const Icon(Icons.edit),
//                       color: PrimaryColor),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Text("Номер карты: ",
//                       style: MyTemplates.defaultTextStyle
//                           .copyWith(fontWeight: FontWeight.bold)),
//                   const Gap(10),
//                   Expanded(
//                       child: TextField(
//                     readOnly: true,
//                     controller: _controllers['card_number']!,
//                     decoration: const InputDecoration(
//                       border: InputBorder.none,
//                       focusedBorder: InputBorder.none,
//                       enabledBorder: InputBorder.none,
//                       errorBorder: InputBorder.none,
//                       disabledBorder: InputBorder.none,
//                       contentPadding: EdgeInsets.only(bottom: -1),
//                     ),
//                   )),
//                   const Gap(10),
//                   IconButton(
//                       onPressed: () => showDialog(
//                             context: context,
//                             builder: (BuildContext context) => AlertDialog(
//                               title: const Text("Способы оплаты:"),
//                               content: StatefulBuilder(
//                                 builder: (BuildContext context,
//                                     StateSetter setState) {
//                                   return Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: info.cards
//                                         .map((e) => RadioListTile(
//                                               value: e.getID(),
//                                               title: Text(e.getLast4Digits()),
//                                               groupValue: info.selectedCard,
//                                               onChanged: (int? value) {
//                                                 setState(() =>
//                                                     info.selectedCard = value!);
//                                               },
//                                             ))
//                                         .toList(),
//                                   );
//                                 },
//                               ),
//                               actions: [
//                                 TextButton(
//                                   child: Text("Отмена",
//                                       style: TextStyle(color: PrimaryColor)),
//                                   onPressed: () => Navigator.pop(context),
//                                 ),
//                                 TextButton(
//                                     child: Text("Добавить",
//                                         style: TextStyle(color: PrimaryColor)),
//                                     onPressed: () {}),
//                               ],
//                             ),
//                           ).then((value) {
//                             setState(() {});
//                           }),
//                       icon: const Icon(Icons.edit),
//                       color: PrimaryColor),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),