import 'package:flutter/material.dart';
import 'package:yoga_group/constants/colors.dart';
import 'package:yoga_group/utils/screen_size.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _selectDate(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildCalendarItem(String number, label, int index){
    return GestureDetector(
      onTap: (){
        _selectDate(index);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3),
        padding: EdgeInsets.symmetric(vertical: 15),
        height: AppMedia.height(context) * 0.10,
        width: AppMedia.width(context) * 0.14,
        decoration: BoxDecoration(
            color: _selectedIndex==index? Colors.black : Colors.transparent,
            border: Border.all(
              color: Colors.grey
            ),
            borderRadius: BorderRadius.circular(25)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // dot container
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                  color:_selectedIndex==index? Colors.white : Colors.grey,
                  shape: BoxShape.circle
              ),
            ),
            // Day name
            Text(label, style: TextStyle(color: _selectedIndex==index? Colors.white : Colors.grey, fontSize: 16, height: 1.2),),
            // Day number
            Text(number, style: TextStyle(fontSize: 16, color:_selectedIndex==index? Colors.white : Colors.black, height: 1.2),)
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {

    // date list
    List<Widget> _dateList = [
      _buildCalendarItem("22", "Sun", 0),
      _buildCalendarItem("23", "Mon", 1),
      _buildCalendarItem("24", "Tue", 2),
      _buildCalendarItem("25", "Wed", 3),
      _buildCalendarItem("26", "Thu", 4),
      _buildCalendarItem("27", "Fri", 5),
      _buildCalendarItem("28", "Sat", 6),


    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      color: Colors.white,
      child: Scaffold(
        backgroundColor: Colors.white,

        // appbar
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Container(
            height: AppMedia.height(context) * 0.1,
            width: AppMedia.width(context) * 0.2,
            decoration: BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.circle,
                image: DecorationImage(image: AssetImage("assets/images/pp2.jpg"), fit: BoxFit.cover)
            ),
          ),
          title: Column(
            children: [
              // Greeting message
              Text("Hello, Sandra", style: TextStyle(letterSpacing: -1, fontSize: 20, fontWeight: FontWeight.bold),),
              // Date text
              Text("Today 02 Oct.", style: TextStyle(letterSpacing: -1, fontSize: 15, height: 1.5, color: Colors.grey.shade500),)
            ],
          ),
          actions: [
            // Search icon Container
            Container(
              height: AppMedia.height(context) * 0.1,
              width: AppMedia.width(context) * 0.2,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.grey.shade300
                  )
              ),
              child: IconButton(
                  onPressed: (){},
                  icon: SvgPicture.asset("assets/icons/search.svg", height: 35,)),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25,),
              // purple card
              Stack(
                children: [
                  // Background Container
                  Container(
                    height: AppMedia.height(context) * 0.26,
                    width: AppMedia.width(context) * 9.2/10,
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: AppMedia.height(context) * 0.23,
                      width: AppMedia.width(context) * 9.2/10,
                      decoration: BoxDecoration(
                          color: purpleColor,
                          borderRadius: BorderRadius.circular(20)
                      ),
                    ),),

                  // item 1 Positioned Container
                  Positioned(
                      bottom: AppMedia.height(context) * 0.01,
                      right: AppMedia.width(context) * 0.04,
                      child: Container(
                        height: AppMedia.height(context) * 0.25,
                        width: AppMedia.width(context) * 0.4,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            image: DecorationImage(image: AssetImage("assets/images/item1.png"), fit: BoxFit.contain)
                        ),
                      )
                  ),
                  // Text Container
                  Positioned(
                      left: 15,
                      top: AppMedia.height(context) * 0.05,
                      child: Container(
                        padding: EdgeInsets.only(left: 5),
                        height: AppMedia.height(context) * 0.13,
                        width: AppMedia.width(context) * 0.45,
                        decoration: BoxDecoration(
                            color: Colors.transparent
                        ),
                        child: Column(
                          children: [

                            // Header text
                            Text("Daily challenge", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, height: 1.2),),
                            SizedBox(height: 5,),
                            // second text
                            Text("Do your plan before 09:00 AM", style: TextStyle(fontSize: 11, letterSpacing: -0.5, height: 1.5),)
                          ],
                        ),
                      )
                  ),

                  // user row
                  Positioned(
                      left: 20,
                      bottom: AppMedia.height(context) * 0.01,
                      child: Stack(
                        children: [
                          // Background Container
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.yellow
                            ),
                            width: 200,
                          ),

                          //image 1
                          Positioned(
                            child: Container(
                              height: AppMedia.height(context) * 0.1,
                              width: AppMedia.width(context) * 0.12,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage("assets/images/pp3.jpg"), fit: BoxFit.cover)
                              ),
                            ),
                          ),
                          //image 2
                          Positioned(
                            left: 30,
                            child: Container(
                              height: AppMedia.height(context) * 0.1,
                              width: AppMedia.width(context) * 0.12,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage("assets/images/pp4.png"), fit: BoxFit.cover)
                              ),
                            ),
                          ),
                          // more (+4) container
                          Positioned(
                            left: 110,
                            child: Container(
                              height: AppMedia.height(context) * 0.1,
                              width: AppMedia.width(context) * 0.12,
                              decoration: BoxDecoration(
                                color: Colors.deepPurple,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text("+4", style: TextStyle(color: Colors.white),),
                              ),
                            ),
                          ),
                          //image 3
                          Positioned(
                            left: 70,
                            child: Container(
                              height: AppMedia.height(context) * 0.1,
                              width: AppMedia.width(context) * 0.12,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage("assets/images/pp2.jpg"), fit: BoxFit.cover)
                              ),
                            ),
                          ),
                        ],
                      )
                  )
                ],
              ),
              SizedBox(height: 20,),
              // Calendar scroll
              Container(
                height: AppMedia.height(context) * 0.10,
                width: AppMedia.width(context),
                child: ListView.builder(
                    itemCount: _dateList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, int index){
                      return _dateList[index];
                    }
                ),
              ),

              SizedBox(height: 15,),
              // Your plan text
              Text("Your plan", style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),),
              SizedBox(height: 10,),

              //Bento card 1list
              Container(
                height: AppMedia.height(context) * 0.3,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                ),
                child: Row(
                  children: [
                    // orange Container
                    Container(
                      width: AppMedia.width(context) / 2.1,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      decoration: BoxDecoration(
                          color: orangeColor,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // difficulty container
                          Container(
                            height: AppMedia.height(context) * 0.03,
                            width: AppMedia.width(context) * 0.23,
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Center(child: Text("Medium"),),
                          ),
                          SizedBox(height: 20,),
                          Text("Yoga Group", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.2),),
                          SizedBox(height: 10,),
                          Text("25 Nov.", style: TextStyle(letterSpacing: -0.2),),
                          Text("14:00-15:00", style: TextStyle(letterSpacing: -0.2)),
                          Text("A5 room",  style: TextStyle(letterSpacing: -0.2)),

                          Expanded(child: Container()),
                          // Trainer info rows
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // image container
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(image: AssetImage("assets/images/pp5.webp"), fit: BoxFit.cover)
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  //title
                                  Text("Trainer", style: TextStyle(letterSpacing: -0.5),),
                                  // trainer name
                                  Text("Lawrence Way", style: TextStyle(letterSpacing: -0.5, fontWeight: FontWeight.bold),),
                                ],
                              )
                            ],
                          )


                        ],
                      ),
                    ),
                    SizedBox(width: 10,),
                    Column(
                      children: [
                        // Blue Container
                        Stack(
                          children: [

                            // Stack Size Container
                            Container(
                              height: AppMedia.height(context) * 0.2,
                              width: AppMedia.width(context) / 2.3,
                            ),
                            // blue background
                            Container(
                              height: AppMedia.height(context) * 0.2,
                              width: AppMedia.width(context) / 2.4,
                              decoration: BoxDecoration(
                                  color: blueColor,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                            ),
                            // Text Column
                            Positioned(
                                left: 10,
                                bottom: 15,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    // difficulty Container
                                    Container(
                                      height: AppMedia.height(context) * 0.03,
                                      width: AppMedia.width(context) * 0.18,
                                      decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.4),
                                          borderRadius: BorderRadius.circular(20)
                                      ),
                                      child: Center(child: Text("Light"),),
                                    ),
                                    SizedBox(height: 20,),
                                    Text("Balance", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.2),),
                                    SizedBox(height: 10,),
                                    Text("28 Nov.", style: TextStyle(letterSpacing: -0.2),),
                                    Text("18:00-19:30", style: TextStyle(letterSpacing: -0.2)),
                                    Text("A2 room",  style: TextStyle(letterSpacing: -0.2)),
                                  ],
                                )
                            ),

                            // Item container
                            Positioned(
                                right: -8,
                                bottom: 7,
                                child: Container(
                                  height: 110,
                                  width: 110,
                                  decoration: BoxDecoration(
                                      image: DecorationImage(image: AssetImage("assets/images/item2.png"), fit: BoxFit.contain)
                                  ),
                                )
                            )
                          ],
                        ),

                        SizedBox(height: 10,),
                        // Pink Container
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: AppMedia.height(context) * 0.088,
                          width: AppMedia.width(context) / 2.3,
                          decoration: BoxDecoration(
                              color: pinkColor,
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Instagram container
                              Container(
                                padding: EdgeInsets.all(6),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/ig.svg", color: pinkColor,),
                              ),
                              // Youtube container
                              Container(
                                padding: EdgeInsets.all(6),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/yt.svg", color: pinkColor,),
                              ),
                              // twitter container
                              Container(
                                padding: EdgeInsets.all(7),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/twt.svg", color: pinkColor,),
                              )
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: 20,),
              //Bento card 2list
              Container(
                height: AppMedia.height(context) * 0.3,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                ),
                child: Row(
                  children: [
                    Column(
                      children: [
                        // Blue Container
                        Stack(
                          children: [

                            // Stack Size Container
                            Container(
                              height: AppMedia.height(context) * 0.2,
                              width: AppMedia.width(context) / 2.3,
                            ),
                            // blue background
                            Container(
                              height: AppMedia.height(context) * 0.2,
                              width: AppMedia.width(context) / 2.4,
                              decoration: BoxDecoration(
                                  color: Colors.lightGreenAccent,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                            ),
                            // Text Column
                            Positioned(
                                left: 10,
                                bottom: 15,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    // difficulty Container
                                    Container(
                                      height: AppMedia.height(context) * 0.03,
                                      width: AppMedia.width(context) * 0.18,
                                      decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.4),
                                          borderRadius: BorderRadius.circular(20)
                                      ),
                                      child: Center(child: Text("Medium"),),
                                    ),
                                    SizedBox(height: 20,),
                                    Text("Balance", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.2),),
                                    SizedBox(height: 10,),
                                    Text("30 Nov.", style: TextStyle(letterSpacing: -0.2),),
                                    Text("18:00-19:30", style: TextStyle(letterSpacing: -0.2)),
                                    Text("B2 room",  style: TextStyle(letterSpacing: -0.2)),
                                  ],
                                )
                            ),

                            // Item container
                            Positioned(
                                right: -8,
                                bottom: 7,
                                child: Container(
                                  height: 110,
                                  width: 110,
                                  decoration: BoxDecoration(
                                      image: DecorationImage(image: AssetImage("assets/images/item3.png"), fit: BoxFit.contain)
                                  ),
                                )
                            )
                          ],
                        ),

                        SizedBox(height: 10,),
                        // Pink Container
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: AppMedia.height(context) * 0.088,
                          width: AppMedia.width(context) / 2.3,
                          decoration: BoxDecoration(
                              color: pinkColor,
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Instagram container
                              Container(
                                padding: EdgeInsets.all(6),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/tk.svg", color: pinkColor,),
                              ),
                              // Youtube container
                              Container(
                                padding: EdgeInsets.all(6),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/sc.svg", color: pinkColor,),
                              ),
                              // twitter container
                              Container(
                                padding: EdgeInsets.all(7),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: weirdPink,
                                        width: 4
                                    )
                                ),
                                child: SvgPicture.asset("assets/icons/fb.svg", color: pinkColor,),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(width: 10,),
                    // orange Container
                    Container(
                      width: AppMedia.width(context) / 2.1,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // difficulty container
                          Container(
                            height: AppMedia.height(context) * 0.03,
                            width: AppMedia.width(context) * 0.23,
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Center(child: Text("Hard"),),
                          ),
                          SizedBox(height: 20,),
                          Text("Yoga Group", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.2),),
                          SizedBox(height: 10,),
                          Text("02 Oct.", style: TextStyle(letterSpacing: -0.2),),
                          Text("14:00-15:00", style: TextStyle(letterSpacing: -0.2)),
                          Text("C1 room",  style: TextStyle(letterSpacing: -0.2)),

                          Expanded(child: Container()),
                          // Trainer info rows
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // image container
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(image: AssetImage("assets/images/pp5.webp"), fit: BoxFit.cover)
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  //title
                                  Text("Trainer", style: TextStyle(letterSpacing: -0.5),),
                                  // trainer name
                                  Text("Lawrence Way", style: TextStyle(letterSpacing: -0.5, fontWeight: FontWeight.bold),),
                                ],
                              )
                            ],
                          )


                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 150,
              )
            ],
          ),
        ),
      ),
    );
  }
}
