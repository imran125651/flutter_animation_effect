import 'package:flutter/material.dart';

import '../widgets/hero_animation_ui.dart';

class HeroAnimationList extends StatefulWidget {
  const HeroAnimationList({super.key});

  @override
  State<HeroAnimationList> createState() => _HeroAnimationListState();
}

class _HeroAnimationListState extends State<HeroAnimationList> {
  List<String> imageList = [
    "https://justtotaltech.com/wp-content/uploads/2022/07/How-Rest-API-works.png",
    "https://www.syncfusion.com/blogs/wp-content/uploads/2024/06/Whats-New-in-C-13-for-Developers.jpeg",
    "https://prod.socialgoodplatform.com/p/ff9e491c-49be-4734-803e-a79e6e83dab1/407c875e-1b8b-11ec-9621-0242ac130003/image.png",
    "https://t4.ftcdn.net/jpg/02/92/83/57/360_F_292835773_oImixQGFKLpOPnjfsbesHyqdjOk5hsxL.jpg",
    "https://external-preview.redd.it/how-to-change-the-launcher-icon-in-flutter-v0-vtWEhJrrrKnvw0timoTsqmvf0sjV0JvWlFHHjpKue1I.jpg?auto=webp&s=b75556e3a8ecc98a130ce31d24b018bfcb46457e",
  ];
  String text = '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, w
  ''';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hero Animation"),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: ListView.builder(
          itemCount: imageList.length,
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => HeroAnimationUi(
                  imageUrl: imageList[index],
                    title: text,
                  )),
                );
              },
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Hero(
                        tag: imageList[index],
                        child: Image.network(
                          imageList[index],
                          width: 180,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Hero(
                          tag: '${imageList[index]}icon',
                          child: Icon(Icons.heart_broken)
                        ),


                        Expanded(
                          child: Text(text),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
