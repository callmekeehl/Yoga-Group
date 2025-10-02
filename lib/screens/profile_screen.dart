import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:yoga_group/constants/colors.dart';
import 'package:yoga_group/utils/screen_size.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    bool isSwitched = false;

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 70,),
              Text("Account", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 15,),
              // profile container
              Stack(
                children: [
                  //Main container
                  Container(
                    height: AppMedia.height(context) * 0.14,
                    width: AppMedia.width(context) * 0.32,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle
                    ),
                  ),
                  Positioned(
                    top: 9,
                    left: 7,
                    child: Container(
                      height: AppMedia.height(context) * 0.12,
                      width: AppMedia.width(context) * 0.28,
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage("assets/images/pp2.jpg"), fit: BoxFit.cover
                          )
                      ),
                    ),
                  ),

                  // Edit Button
                  Positioned(
                      right: 0,
                      bottom: 5,
                      child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          child: Icon(Icons.edit, size: 20,)
                      )
                  )
                ],
              ),
              SizedBox(height: 10,),
              // name
              Text("Sandra Dee", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              // mail
              Text("sandra.dee@email.com", style: TextStyle(color: Colors.grey.shade600),),
              SizedBox(height: 20,),

              // personal info container
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                height: AppMedia.height(context) * 0.18,
                width: AppMedia.width(context) * 8.8/11,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: Offset(2, 2),
                        blurRadius: 1,
                        spreadRadius: 0.5
                    )
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Personnal Information", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 8,
                              width: 8,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.deepPurple
                              ),
                            ),
                            SizedBox(width: 10,),
                            Text("Edit Profile"),

                          ],
                        ),
                        Icon(CupertinoIcons.info, color: Colors.grey,)
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Container(
                          height: 8,
                          width: 8,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text("Change Password"),

                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Container(
                          height: 8,
                          width: 8,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text("Privacy Settings"),

                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20,),
              // Subscription container
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                height: AppMedia.height(context) * 0.15,
                width: AppMedia.width(context) * 9/11,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: Offset(2, 2),
                        blurRadius: 1,
                        spreadRadius: 0.5
                    )
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Subscription", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Premium Plan"),
                            Text("Valid until 25 Dec 2025"),
                          ],
                        ),
                        Container(
                          height: 50,
                          width: 100,
                          decoration: BoxDecoration(
                              color: Colors.deepPurple,
                              borderRadius: BorderRadius.circular(50)
                          ),
                          child: Center(child: Text("Sub now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),),
                        )
                      ],
                    ),

                  ],
                ),
              ),

              SizedBox(height: 20,),

              // notification container
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                height: AppMedia.height(context) * 0.15,
                width: AppMedia.width(context) * 8.8/11,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: Offset(2, 2),
                        blurRadius: 1,
                        spreadRadius: 0.5
                    )
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Notifications", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Help Center"),
                        Text("Push Notifications"),
                      ],
                    ),

                  ],
                ),
              ),

              // support container
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                height: AppMedia.height(context) * 0.18,
                width: AppMedia.width(context) * 8.8/11,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: Offset(2, 2),
                        blurRadius: 1,
                        spreadRadius: 0.5
                    )
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Support", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Contact Us"),
                            Switch(value: isSwitched,
                                onChanged: (value){
                              setState(() {
                                isSwitched = value;
                              });
                                }),
                          ],
                        ),
                        SizedBox(height: 8,),
                        Text("More...")
                      ],
                    ),

                  ],
                ),
              ),

              SizedBox(
                height: 150,
              )
            ],
          ),
        )
      ),
    );
  }
}
