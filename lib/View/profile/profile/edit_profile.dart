
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/edit_acont_cubit.dart';
import 'package:flutter_application_4/bloc/image/image_cubit.dart';
import 'package:flutter_application_4/bloc/image/image_stute.dart';
import 'package:flutter_application_4/data/data_list.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/TextFiald.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:image_picker/image_picker.dart';


class EdetProfil extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  late final File? _image;

  EdetProfil({super.key});
  @override
  Widget build(BuildContext context) {
    
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
   
    String imge;
    Future<Uint8List> lodeimage(String image)async{
       var initialImage = await rootBundle.load(image);
       Uint8List initialImageUint = initialImage.buffer.asUint8List();
       return initialImageUint;
    }
    nameController.text  = boxData!.get("name");
    emailController.text = boxData!.get("email");
    // ignore: unused_local_variable
    Uint8List imeg = base64.decode(boxData!.get("Image"));
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "تعديل الملف الشخصي",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 17,
              fontFamily: 'Lyon Arabic Display',
            ),
          ),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.close,
                color: Colors.blue,
                size: 25,
              )),
          centerTitle: true,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
        ),
        body: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          padding: const EdgeInsets.all(1),
          child: Column(
            children: [
              Container(
                height: 0.2,
                color: isDarkMode
                    ? const Color.fromARGB(78, 255, 255, 255)
                    : const Color.fromARGB(80, 33, 149, 243),
              ),
              const SizedBox(
                height: 15,
              ),
              BlocBuilder<ImageGetCubit, ImageGetState>(
                builder: (context, state) {
                  return Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue, width: 1),
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.blue,
                          image: DecorationImage(
                            image: MemoryImage(imeg), // مسار الصورة
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 1,
                        right: 9,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Column(
                            children: [
                              Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.blue, width: 2),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(50)),
                                      color: Colors.white),
                                  child: InkWell(
                                    onTap: () async {
                                      final picker = ImagePicker();
                                      final pickedFile = await picker.pickImage(
                                          source: ImageSource.gallery);

                                      _image = File(pickedFile!.path);
                                      Uint8List k = await _image!.readAsBytes();
                                      boxData!.put("images", k);
                                      imge = base64.encode(k);
                                      boxData!.put("imageMy", imge);
                                      imeg = base64.decode(boxData!.get("imageMy"));
                                      BlocProvider.of<ImageGetCubit>(context)
                                          .setImage(imge);
                                      // print(BlocProvider.of<ImageGetCubit>(context).gatImage());
                                    },
                                    child: const Icon(
                                      Icons.camera,
                                      size: 18,
                                      color: Colors.blue,
                                    ),
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "أو أختار أحد الصور",
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(
                height: 15,
              ),
              SizedBox(
                height: 100,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                     
                     
                      return Row(
                        children: [
                          InkWell(
                            onTap: () async {
                              var initialImage =
                                  await rootBundle.load(images[index]);
                              Uint8List initialImageUint =
                                  initialImage.buffer.asUint8List();
                              boxData!.put("images", initialImageUint);
                              imge = base64.encode(initialImageUint);
                              boxData!.put("imageMy", imge);
                              imeg = base64.decode(boxData!.get("imageMy"));
                                 BlocProvider.of<ImageGetCubit>(context)
                                          .setImage(imge);
                            },
                            child: Images(
                               75,
                               75,
                              true,
                              imageAsset:images[index] ,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          )
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                color: const Color.fromRGBO(108, 177, 255, 0.555),
                height: 1,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "  أسم المستخدم",
                            style: Theme.of(context).textTheme.displayLarge,
                          )),
                      const SizedBox(
                        height: 17,
                      ),
                      TextField_CodeTime(
                        isenabled: true,
                        Controller: nameController,
                        label_text: '',
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "   عنوان الإيميل",
                            style: Theme.of(context).textTheme.displayLarge,
                          )),
                      const SizedBox(
                        height: 17,
                      ),
                      TextField_CodeTime(
                        isenabled: false,
                        Controller: emailController,
                        label_text: '',
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<EditAcontCubit>(context).editAcont(
                        nameController.text,
                        emailController.text, 
                        boxData!.get("imageMy"),
                        context);
                    
                  },
                  child: Container(
                    height: 55,
                    width: 350,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                    ),
                    child: const Center(
                      child: Text(
                        'تعديل',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
