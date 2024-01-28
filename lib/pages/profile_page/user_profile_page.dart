

import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  static const double smoothBorderValue = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
      ),

      // нужен json файл с теми значениями которые будут отображаться
      // по кнопке редактировать значения в json
      // + эффект на фото для понимания возможности редактирования

      // ПЕРЕДЕЛАТЬ ЧТОБЫ БЫЛ STATEFul
      body: Container(width: 337.88, height: 651.09, // margin для нужных размеров (-верх и -низ), по всем сторонам один отступ
        
        // создаю колонку и выравниваю по левой стороне
        // в колонку все нужные элементы (виджет отвечающий за аватарку профиля есть(поискать))
        child: Stack( //to delete! just use containers
          children: [
            Positioned(left: 0, top: 0,
              child: Container(width: 337.88, height: 651.09,
                decoration: ShapeDecoration(color: OnBackGroundColor,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 2.0, color: AccentColor),
                    borderRadius: BorderRadius.circular(smoothBorderValue),
                  ),
                ),
              ),
            ),

            ...List.generate(9, //to delete!  использовать Column - выровнять по левой странице, сделать так чтобы колонка занимала все пространство
              (index) => Positioned(left: 22, top: (213 + 40 * index.toDouble()),
                child: SizedBox(width: 300, height: 25,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: index == 0 ? 'Имя:' : index == 1 ? 'Фамилия:' : index == 2 ? 'Дата рождения:' : index == 3 ? 'Номер телефона:' : index == 4 ? 'Почта:' : index == 5 ? 'Номер карты:' : 'Редактировать',
                          style: TextStyle(
                            color: AccentColor,
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: index == 8 ? FontWeight.w400 : FontWeight.w700,
                            height: 0,
                          ),
                        ),
                        index == 8 ? TextSpan(
                          text: ' Редактировать',
                          style: TextStyle(
                            color: SecondaryColor,
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            height: 0,
                          ),
                        )
                        : TextSpan(
                          text: index == 5 ? ' **** **** **** ****' : index == 4 ? ' jmih@aboba.ru' : index == 3 ? ' 8 800 555 35 35' : index == 2 ? ' 15.13.1063' : index == 1 ? ' Жмышено' : index == 0 ? ' Валерий' : '',
                          style: TextStyle(
                            color: AccentColor,
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            height: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Positioned(left: 114, top: 24,
              child: Container(width: 112, height: 112,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage("https://via.placeholder.com/112x112"),
                    fit: BoxFit.fill,
                  ), //change to icon
                ),
              ),
            ),

            Positioned(left: 20, top: 580.09,
              child: Container(width: 302.22, height: 48.53,
                decoration: ShapeDecoration(color: PrimaryColor,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: AccentColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const SizedBox(width: 302.22, height: 19.41,
                  child: Text('Редактировать', textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF252120),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

