import 'package:cargo_hub/src/theme/constants.dart';
import 'package:ru_phone_formatter/ru_phone_formatter.dart';
import 'package:flutter/services.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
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

  bool 
      _enterCode = false,
      _enterEmailCode = false;

  TextEditingController 
      _nameController = TextEditingController(),
      _birthDateController = TextEditingController(),
      _numberController = TextEditingController(),
      _emailController = TextEditingController(),
      _cardNumberController = TextEditingController(),
      _editNumberController = TextEditingController(),
      _editEmailController = TextEditingController(),
      _msgCodeController = TextEditingController(),
      _letterCodeController = TextEditingController();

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

  bool isValidPhoneNumber(String? value) =>
    RegExp(r'^((\+7|8) \(\d{3}\) \d{3}-\d{2}-\d{2})$').hasMatch(value ?? '');

  void setNewPhone() {
    if (_msgCodeController.text == MyTemplates.smsCode) {
      setState(() => info.number = _msgCodeController.text);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    _nameController.text = info.name;
    _birthDateController.text = DateFormat('dd.MM.yyyy').format(info.birthDate);
    _numberController.text = info.number;
    _emailController.text = info.email;
    _cardNumberController.text = info.cards
        .firstWhere((element) => element.getID() == info.selectedCard)
        .getLast4Digits();

    final ruFormatter = RuPhoneInputFormatter();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: const Text('Профиль'),
      ),
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Container(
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
                      controller: _nameController,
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
                    controller: _birthDateController,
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
              Row(
                children: [
                  Text("Номер телефона: ",
                      style: MyTemplates.defaultTextStyle
                          .copyWith(fontWeight: FontWeight.bold)),
                  const Gap(10),
                  Expanded(
                    child: TextField(
                      readOnly: true,
                      controller: _numberController,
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
                                  (BuildContext context, StateSetter setState) {
                                
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: TextField(
                                            controller: _editNumberController,
                                            inputFormatters: [ruFormatter],
                                            style: MyTemplates.defaultTextStyle,
                                            keyboardType: TextInputType.phone,
                                            textCapitalization:
                                                TextCapitalization.words,
                                            decoration: InputDecoration(
                                              labelText: "Введите новый номер",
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
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                color: PrimaryColor,
                                              )),
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                            onPressed: () => isValidPhoneNumber(_editNumberController.text)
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
                                      controller: _msgCodeController,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(4),
                                      ],
                                      style: MyTemplates.defaultTextStyle,
                                      keyboardType: TextInputType.number,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        labelText: "Введите код из смс:",
                                        labelStyle: MyTemplates.defaultTextStyle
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
                                      style: TextStyle(color: PrimaryColor)),
                                  onPressed: () => Navigator.pop(context),
                                ),
                                TextButton(
                                  onPressed: () {
                                    if (_msgCodeController.text ==
                                        MyTemplates.smsCode) {
                                      setState(() => info.number =
                                          _editNumberController.text);
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                        content:
                                            Text("Телефон успешно изменен!"),
                                        duration: Duration(seconds: 3),
                                      ));
                                    } else {
                                      onIncorrectInput(
                                          "Неверный код из смс!", context);
                                    }
                                  },
                                  child: Text("Изменить номер",
                                      style: TextStyle(color: PrimaryColor)),
                                ),
                              ],
                            ),
                          ).then((value) {
                            setState(() {});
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
                      controller: _emailController,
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
                                  (BuildContext context, StateSetter setState) {
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: TextField(
                                            controller: _editEmailController,
                                            style: MyTemplates.defaultTextStyle,
                                            keyboardType: TextInputType.emailAddress,
                                            textCapitalization:
                                                TextCapitalization.words,
                                            decoration: InputDecoration(
                                              labelText: "Введите новый адрес",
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
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                color: PrimaryColor,
                                              )),
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                            onPressed: () => EmailValidator.validate(
                                                    _editEmailController.text)
                                                ? setState(
                                                    () => _enterEmailCode = true)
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
                                      controller: _letterCodeController,
                                      style: MyTemplates.defaultTextStyle,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        labelText: "Введите код из письма:",
                                        labelStyle: MyTemplates.defaultTextStyle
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
                                      style: TextStyle(color: PrimaryColor)),
                                  onPressed: () => Navigator.pop(context),
                                ),
                                TextButton(
                                  onPressed: () {
                                    if (_letterCodeController.text ==
                                        MyTemplates.letterCode) {
                                      setState(() => info.email =
                                          _editEmailController.text.toLowerCase());
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                        content: Text("Адрес успешно изменен!"),
                                        duration: Duration(seconds: 3),
                                      ));
                                    } else {
                                      onIncorrectInput(
                                          "Неверный код из письма!", context);
                                    }
                                  },
                                  child: Text("Изменить адрес",
                                      style: TextStyle(color: PrimaryColor)),
                                ),
                              ],
                            ),
                          ).then((value) {
                            setState(() {});
                          }),
                      icon: const Icon(Icons.edit),
                      color: PrimaryColor),
                ],
              ),
              Row(
                children: [
                  Text("Номер курты: ",
                      style: MyTemplates.defaultTextStyle
                          .copyWith(fontWeight: FontWeight.bold)),
                  const Gap(10),
                  Expanded(
                      child: TextField(
                    readOnly: true,
                    controller: _cardNumberController,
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
                                              title: Text(e.getLast4Digits()),
                                              groupValue: info.selectedCard,
                                              onChanged: (int? value) {
                                                setState(() =>
                                                    info.selectedCard = value!);
                                              },
                                            ))
                                        .toList(),
                                  );
                                },
                              ),
                              actions: [
                                TextButton(
                                  child: const Text("Добавить способ оплаты"),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return Scaffold(
                                          appBar: AppBar(
                                              title: const Text(
                                                  'Добавить способ оплаты')),
                                          body: CreditCardWidget(
                                            cardNumber: "",
                                            expiryDate: "",
                                            cardHolderName: "",
                                            cvvCode: "",
                                            showBackView:
                                                false, //true when you want to show cvv(back) view
                                            onCreditCardWidgetChange:
                                                (CreditCardBrand
                                                    brand) {}, // Callback for anytime credit card brand is changed
                                          ),
                                        );
                                      },
                                    ));
                                  },
                                ),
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
      ),
    );
  }
}
