import 'package:flutter/material.dart';

class ClinicV extends StatefulWidget {
  const ClinicV({super.key});
  @override
  State<ClinicV> createState() => _Clinic();
}

class _Clinic extends State<ClinicV> {
  List<Map<String,dynamic>> clinkImg = [
   {
    'img':"assets/123.png",
     'addre':"Katraj,Pune",
      'dis':"5.2km",
     'time':"Opened at 10:00AM - 8:00PM",
   },
     {
    'img':"assets/posimg1.png",
     'addre':"Narhe,Pune",
     'dis':"2.2km",
     'time':"Opened at 10:00AM - 8:00PM",
   }
  
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text("Select Clinic",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              )),
          centerTitle: true,
        ),
        body: Column(children: [
          Row(
            children: [
              SizedBox(
                width: 10,
              ),
              Text("Near You",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),
          listView(),
        ]));
  }

  Widget listView() {
    return Expanded(
      child: ListView.builder(
        itemCount: clinkImg.length,
        itemBuilder: (context, index) {
          return Padding(
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              child: GestureDetector(
                onTap:() {
                  
                },
                child: Container(
                    width: 320,
                    height: 320,
                    decoration: BoxDecoration(
                      borderRadius:BorderRadius.circular(10),
                        border: Border.all(
                      color: const Color.fromARGB(255, 233, 231, 231),
                    )),
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10)),
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(clinkImg[index]['img']))),
                          SizedBox(height:5,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              
                              Text(clinkImg[index]['addre'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  )),
                                  Text(clinkImg[index]['dis'],
                                  style: TextStyle(
                                    color:Colors.grey
                                  )),
                            ],
                          ),
                           SizedBox(height:5,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              
                              Text(clinkImg[index]['time'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  )),
                                 
                            ],
                          )
                        ],
                      ),
                    )),
              ));
        },
      ),
    );
  }
}
