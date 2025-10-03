import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class homePage extends StatefulWidget{

  final String nameHome;
  final String resultMessage;

  homePage(this.nameHome, this.resultMessage);

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  final scafforldKey = GlobalKey<ScaffoldState>();
  // late TabController  tabController;
  List<Map<String, dynamic>> hotItemList = [
    {'name': 'Latte', 'description': 'Best Coffee', 'price': 20},
    {'name': 'Cappuccino', 'description': 'Delicious Coffee', 'price': 15},
    // Add more items as needed
    {'name': 'Mocha', 'description': 'Chocolate Coffee', 'price': 25},
    {'name': 'Espresso', 'description': 'Strong Coffee', 'price': 18},
  ];

  List<Map<String, dynamic>> coldItemList = [
    {'name': 'Latte', 'description': 'Best Coffee', 'price': 20},
    {'name': 'Cappuccino', 'description': 'Delicious Coffee', 'price': 15},
    // Add more items as needed
    {'name': 'Mocha', 'description': 'Chocolate Coffee', 'price': 25},
    {'name': 'Espresso', 'description': 'Strong Coffee', 'price': 18},
  ];
  List<Map<String, dynamic>> greenItemList = [
    {'name': 'Gyokuro', 'description': 'Tea', 'price': 20},
    {'name': 'Gyokuro', 'description': 'Tea', 'price': 15},
    // Add more items as needed
    {'name': 'Mocha', 'description': 'Chocolate Coffee', 'price': 25},
    {'name': 'Espresso', 'description': 'Strong Coffee', 'price': 18},
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SafeArea(
        child: Scaffold(
          key: scafforldKey,
          backgroundColor: Color(0xff5C4033),
          appBar: AppBar(
            leading: IconButton(icon: Icon(Icons.menu, color: Colors.white,), onPressed: (){
              //Scaffold.of(context).openDrawer();
              scafforldKey.currentState?.openDrawer();
            },),
            title: AnimatedTextKit(
              animatedTexts: [
                TyperAnimatedText('Its a Great day for coffee!', textStyle: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w700,
                  fontSize: 30,
                  fontFamily: 'CookieRegular',
                )),
              ],
              totalRepeatCount: 5,
            ),
            // Text('Its a Great day for coffee!',style: TextStyle(
            //     color: Colors.white,fontFamily: 'CookieRegular',fontWeight: FontWeight.w700,fontSize: 30),
            // ),
            backgroundColor: Color(0xff5C4033),
            bottom: TabBar(
              labelColor: Colors.green,
              unselectedLabelColor: Colors.white,
              // isScrollable: true,
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(
                  width: 6,
                  color: Colors.redAccent,
                ),
                insets: EdgeInsets.symmetric(horizontal: 60),
              ),
              tabs: [
                Tab(
                  child:  Text('Hot Coffee',style:TextStyle(color: Colors.white),),
                ),
                Tab(
                  child: Text('Cold Coffee',style:TextStyle(color: Colors.white),),
                ),
                Tab(
                  child: Text('Green Tea',style:TextStyle(color: Colors.white),),
                ),
              ],
            ),
            actions: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton(
                      onPressed: (){},
                      icon: Icon(
                        Icons.notifications,color: Colors.white,size: 25,
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade500,
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/man.jpg'),

                    // NetworkImage('https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1'),
                  ),
                  accountName: Text(' Salman'),
                  accountEmail: Text('salman@gmail.com'),
                ),
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Home',),
                  onTap: (){
                    // Navigator.pushNamed(context, HomeScreen.id);

                  },
                ),
                ListTile(
                  leading: Icon(Icons.calculate),
                  title: Text('Calculate'),
                  onTap: (){

                  },
                ),
                ListTile(
                  leading: Icon(Icons.login_outlined,color: Colors.red,),
                  title: Text('Logout'),
                  onTap: (){
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                ),
              ],
            ),
          ),
          body:
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TabBarView(
              children: [
                ListView.builder(
                  itemCount: hotItemList.length, // Replace with the actual length of your item list
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xff5C4033).withOpacity(0.6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 9,
                              blurStyle: BlurStyle.outer,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {},
                              child: Container(
                                margin: EdgeInsets.all(10),
                                child: Image(
                                  image: AssetImage('assets/images/cof.png'),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Latte',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'Best Coffee',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white60,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$20',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.red,
                                    ),
                                    child: InkWell(
                                      onTap: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),



                ListView.builder(
                  itemCount: coldItemList.length, // Replace with the actual length of your item list
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xff5C4033).withOpacity(0.6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 9,
                              blurStyle: BlurStyle.outer,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {},
                              child: Container(
                                margin: EdgeInsets.all(10),
                                child: Image(
                                  image: AssetImage('assets/images/wing.png'),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Vietnamese',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'Best Coffee',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white60,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$20',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.red,
                                    ),
                                    child: InkWell(
                                      onTap: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                ListView.builder(
                  itemCount: hotItemList.length, // Replace with the actual length of your item list
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xff5C4033).withOpacity(0.6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 9,
                              blurStyle: BlurStyle.outer,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {},
                              child: Container(
                                margin: EdgeInsets.all(10),
                                child: Image(
                                  width: 250,
                                  height: 250,
                                  image: AssetImage('assets/images/gree.png',),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Gyokuro',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'Tea',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white60,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$20',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.red,
                                    ),
                                    child: InkWell(
                                      onTap: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

              ],

            ),
          ),
        ),
      ),
    );
  }
}