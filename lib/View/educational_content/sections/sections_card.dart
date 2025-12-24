import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/sections/section_map/section_map.dart';
import 'package:flutter_application_4/main.dart';

class SectionsCard extends StatelessWidget {
  final String id;
  final String title;
  final String image;
  final String content;
  final String isOpen;
  final bool isDarkMode;
  const SectionsCard({
    super.key,
    required this.title,
    required this.image,
    required this.content,
    required this.id,
    required this.isDarkMode,
    required this.isOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Card(
        elevation: 0.5,
        shadowColor: const Color.fromARGB(82, 216, 215, 211),
        child: Container(
          height: MediaQuery.of(context).size.height / 2,
          decoration: BoxDecoration(
            borderRadius:const BorderRadius.all(Radius.circular(8)),
            color: isOpen == "1"
                ? Theme.of(context).cardColor
                : const Color.fromARGB(158, 230, 230, 230),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: ListView(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 4.5,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                  child: Center(
                    child: Image.asset(
                     
                      "assets/imiges/sectionspictures/$image",
                      height: 250,
                      width: 250,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "${boxData!.get("languageName")} :  $title ",textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Lyon Arabic Display',
                    
                    color: isOpen == "1"
                        ?const Color.fromRGBO(48, 128, 217, 1)
                        :const Color.fromRGBO(48, 127, 217, 0.377),
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: 200,
                  child: Text(
                    content,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      height: 2,
                      fontSize: 12,
                      fontFamily: 'Lyon Arabic Display',
                      fontWeight: FontWeight.w600,
                      color: isOpen == "1"
                          ? isDarkMode
                              ? Colors.white
                              : const Color.fromRGBO(15, 46, 110, 1)
                          :const Color.fromARGB(223, 202, 201, 201),
                    ),
                  ),
                ),
                const SizedBox(height: 27),
                SizedBox(
                  height: 55,
                  width: 300,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStatePropertyAll(
                        isOpen == "1"
                            ? const Color.fromRGBO(48, 128, 217, 1)
                            :const Color.fromARGB(255, 202, 201, 201),
                      ),
                    ),
                    onPressed: () {
                      boxData!.put("sectionId", id);
                       boxData!.put("sectionName", title);
                      isOpen == "1"
                          ? Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SectionMap(
                                        sectionId: id,
                                        sectionName: title,
                                      )
                                )
                          ): Null;
                    },
                    child: const Center(
                      child: Text(
                        'أنطلق الآن',
                        style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'Lyon Arabic Display',
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
