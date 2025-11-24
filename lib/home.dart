import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromARGB(9200, 37, 42, 63),

        appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Padding(child: Container(child: Icon(Icons.menu, size: 25, color: Colors.white), decoration: BoxDecoration(color: const Color.fromARGB(83, 255, 255, 255), borderRadius: BorderRadius.circular(20)), padding: EdgeInsets.all(5),), padding: EdgeInsets.only(right: 17)),
        ],
        ),

        body: Padding(padding: EdgeInsets.all(15),
        child: Column(
          children: [

            Row(children: [
              Stack(
                children: [
                  CircleAvatar(radius: 30,backgroundImage: NetworkImage("https://static.vecteezy.com/system/resources/previews/019/896/008/original/male-user-avatar-icon-in-flat-design-style-person-signs-illustration-png.png"),),

                  Positioned(
                  top: 35,
                  right: -2,
                  child: 
                  Icon(Icons.verified_sharp, color: Colors.blue,),
                  ),  
                ],
              ),
            ],),

            Row(children: [
              SizedBox(height: 50,),
              Text("Hi, Ahmed👋", style: TextStyle(color: Colors.white, fontSize: 20, fontFamily: "Roboto", fontWeight: FontWeight.w400)),
            ],),

              Row(children: [
              SizedBox(height: 50,),

              Expanded(child: 
              SearchBar(backgroundColor: MaterialStateProperty.all(const Color.fromARGB(57, 255, 255, 255)), leading: Icon(Icons.search, color: Colors.grey[600]), hintText: "Search For Anything..",  textStyle: MaterialStateProperty.all(
    TextStyle(
      color: Colors.white, // ← لون النص اللي المستخدم بيكتبه
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ),
  ), hintStyle: MaterialStateProperty.all(
    TextStyle(
      color: Colors.grey[400],
      fontSize: 16,
      fontFamily: 'Roboto',
    ),
  ),), 
              )  
            ],),

            Row(
              children: [
                SizedBox(height: 70,),
                Text("Projects", style: TextStyle(color: Colors.white70),)
              ],
            ),

            Row(children: [
              Expanded(child: GridView.count(crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, shrinkWrap: true, children: [
                Container(width: 100, height: 100, decoration: BoxDecoration(color: Color(0xfff040b9), borderRadius: BorderRadius.circular(15)),),
                Container(width: 100, height: 100, decoration: BoxDecoration(color: Color(0xff36b3bd), borderRadius: BorderRadius.circular(15)),),
                Container(width: 100, height: 100, decoration: BoxDecoration(color: Color(0xffa65dcf), borderRadius: BorderRadius.circular(15)),),
                Container(width: 100, height: 100, decoration: BoxDecoration(color: Color(0xfff0a674), borderRadius: BorderRadius.circular(15)),),
              ],))
            ],)


          ],
        )
        
        
        ),

      )
    );
  }
}