import 'dart:io';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/screens/Explore/explorepage.dart';
import 'package:e_commerce/services/firebase_api.dart';
import 'package:e_commerce/constants.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:provider/provider.dart';

class CompleteUserProfile extends StatefulWidget {
  static const namedRoute = '/complete_user_profile';
  const CompleteUserProfile({Key? key}) : super(key: key);

  @override
  _CompleteUserProfileState createState() => _CompleteUserProfileState();
}

class _CompleteUserProfileState extends State<CompleteUserProfile> {
  bool isChoosed = false;
  File? _imageFile;
  final _formKey = GlobalKey<FormState>();

  FirebaseStorage storage = FirebaseStorage.instance;
  String url =
      'https://eitrawmaterials.eu/wp-content/uploads/2016/09/person-icon.png';
  String _email = '';
  String _fullName = '';

  final ImagePicker _picker = ImagePicker();

  Future _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _imageFile = File(pickedFile!.path);
      isChoosed = true;
    });
  }

  Future uploadFile() async {
    final fileName = basename(_imageFile!.path);
    final destination = 'user_assits/$fileName';

    await FirebaseApi.uploadFile(destination, _imageFile!);

    final ref = FirebaseStorage.instance.ref().child(destination);
    // no need of the file extension, the name will do fine.
    url = await ref.getDownloadURL();
    print(url);
  }

  @override
  Widget build(BuildContext context) {
    var auth = context.read<AuthPhoneProvider>();
    SizeConfig(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Complete Profile',
          style: TextStyle(color: kBlackColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
            key: _formKey,
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                      'Please enter your infotmation to create a user profile',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                          color: kBlackColor,
                          fontSize: getScreenWidth(22),
                          fontWeight: FontWeight.w600)),
                ),
                SizedBox(
                  height: getScreenHeight(40),
                ),
                Text(
                  'Enter your Full Name',
                  style: TextStyle(
                      fontSize: getScreenWidth(16),
                      color: kBlackColor,
                      fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      // color: kSecondaryColor),
                      width: getScreenWidth(350),
                      height: getScreenHeight(60),
                      child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return ('please enter your name');
                            }
                            return null;
                          },
                          onChanged: (value) {
                            _fullName = value;
                          },
                          decoration:
                              InputDecoration(border: InputBorder.none))),
                ),
                SizedBox(
                  height: getScreenHeight(20),
                ),
                Text(
                  'Enter your Email',
                  style: TextStyle(
                      fontSize: getScreenWidth(16),
                      color: kBlackColor,
                      fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    // color: kSecondaryColor),
                    width: getScreenWidth(350),
                    height: getScreenHeight(60),
                    child: TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || !value.contains('@')) {
                          return ('invalid E-mail');
                        }
                        return null;
                      },
                      onChanged: (value) {
                        _email = value;
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: getScreenHeight(20),
                ),
                Text('Upload your Avatar'),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Row(
                    children: [
                      Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          // color: kSecondaryColor),
                          width: getScreenWidth(250),
                          height: getScreenHeight(60),
                          child: Center(
                            child: Text(
                              isChoosed
                                  ? basename(_imageFile!.path)
                                  : "please choose an image",
                              textAlign: TextAlign.center,
                            ),
                          )),
                      SizedBox(
                        width: getScreenWidth(20),
                      ),
                      Container(
                          width: getScreenWidth(100),
                          height: getScreenHeight(60),
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: kPrimaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              onPressed: () {
                                _pickImage();
                              },
                              child: Text(
                                'choose image',
                                textAlign: TextAlign.center,
                              ))),
                    ],
                  ),
                ),
                SizedBox(
                  height: getScreenHeight(200),
                ),
                WideButton(
                    onPress: () {
                      if (_formKey.currentState!.validate()) {
                        uploadFile()
                            .then((value) => auth.createUser(
                                email: _email,
                                imageUrl: url,
                                fullName: _fullName))
                            .then((value) => auth.readPrefs().then((value) =>
                                Navigator.of(context)
                                    .pushNamed(ExplorePage.namedRoute)));
                      }
                    },
                    widget: Text(
                      'Create Account',
                      style: TextStyle(
                        color: kScaffoldColor,
                        fontSize: getScreenWidth(18),
                        fontWeight: FontWeight.w600,
                      ),
                    )),
                SizedBox(
                  height: getScreenHeight(50),
                )
              ],
            )),
      ),
    );
  }
}
