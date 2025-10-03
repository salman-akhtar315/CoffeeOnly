import 'package:coffe_app/homePage.dart';
import 'package:coffe_app/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Login App',
      home: SplashScreen(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscureText = true;
  TextEditingController emailText = TextEditingController();
  TextEditingController pasText = TextEditingController();
// var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5C4033),
      appBar: AppBar(
        backgroundColor: Color(0xff5C4033),
        title: Center(child: Text('Coffee', style: TextStyle(fontSize: 60,fontFamily: 'CookieRegular',color: Color(0xfffdf5c9)),textAlign: TextAlign.center,)),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: Container(
          alignment: Alignment.bottomCenter,
          width: 100,
          height: 100,
          child: Image(
            image: AssetImage('assets/images/coffee.png',),
          ),
          // Image.network('https://www.freepnglogos.com/uploads/coffee-logo-png/vector-food-coffee-logo-download-vector-logos-18.png'),
        ),
      ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              textInputAction: TextInputAction.newline,
              keyboardType: TextInputType.emailAddress,
              controller: emailText,
              cursorColor: Colors.white,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.withOpacity(.2),
                  hintText: 'Enter Your Email',
                  hintStyle: TextStyle(color: Colors.white),
                  label: Text('Email', style: TextStyle(fontSize: 20),),
                labelStyle: TextStyle(color: Colors.white),
             focusedBorder: OutlineInputBorder(
               borderRadius: BorderRadius.circular(25),
               borderSide: BorderSide(
                   color: Colors.redAccent,
                   width: 2
               ),
             ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                      color: Colors.redAccent,
                      width: 2
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                      color: Colors.redAccent,
                      width: 2
                  ),
                ),
                suffixIcon: Icon(Icons.email_outlined, color: Colors.white,),
              ),
            ),

            SizedBox(height: 20.0),

            TextField(
              keyboardType: TextInputType.visiblePassword,
              controller: pasText,
              cursorColor: Colors.white,
              obscureText: _obscureText,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.withOpacity(.2),
                  hintText: 'password here!1',
                hintStyle: TextStyle(color: Colors.white),
                label: Text('Pssword', style: TextStyle(fontSize: 20),),
                labelStyle: TextStyle(color: Colors.white),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                      color: Colors.redAccent,
                      width: 2
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                      color: Colors.redAccent,
                      width: 2
                  ),
                ),
                suffixIcon: GestureDetector(onTap: () {
                  setState(() {
                    _obscureText =! _obscureText;
                  });
                }, child: Icon(_obscureText ? Icons.visibility : Icons.visibility_off, color: Colors.white,),
                ),
                // Icon(Icons.remove_red_eye_sharp, color: Colors.white,),
              ),
            ),


            Text('Forget password', style: TextStyle(color: Color(0xfff8f4f1),decoration: TextDecoration.underline,decorationColor: Color(0xfff8f4f1), fontWeight: FontWeight.bold),),
            SizedBox(height: 10.0),
            RichText(
                text: TextSpan(
                  // text: 'By continuing, you accept our',
                  style: Theme.of(context).textTheme.bodyLarge,
                  children: [
                    TextSpan(text: 'By continuing, you accept our', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                    TextSpan(text: ' Terms and', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                    TextSpan(text: '\nPrivacy Policy', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                  ],
                ),
            ),
            SizedBox(height: 30.0),
            SizedBox(
              width: 400,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String uEmail = emailText.text.toString();
                  String uPass =  pasText.text.toString();
                  // Replace this with your authentication logic

                  if (uEmail.isNotEmpty && uPass.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => homePage(
                        '',
                        '',
                      )),
                    );
                  } else {
                    // Show an error message or handle invalid login
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Invalid User ID'),
                          content: Text('Please enter your valid Email and Password.'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  };

                },
                style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                  backgroundColor: Color(0xfffdf5c9),
                ),
                child: Text('Login', style: TextStyle(fontSize: 20),),
              ),
            ),
            // Text(result, style: TextStyle(fontSize: 25),),
          ],
        ),
      ),
    );
  }
}


