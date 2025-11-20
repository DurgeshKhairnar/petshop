import 'package:flutter/material.dart';
import 'package:petshop/model/clinic.dart';
import 'package:provider/provider.dart';

class Doctor extends StatefulWidget {
  const Doctor({super.key});
  @override
  State<Doctor> createState() => _Doctor();
}

class _Doctor extends State<Doctor> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ClinicDetails>(context,listen:false);
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
            child: Column(children: [
          Image.asset(
            "assets/clinik1.jpg",
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          // SizedBox(height:5,),
          Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  border: Border(
                      top: BorderSide(
                          width: 2,
                          color: const Color.fromARGB(255, 247, 242, 242)),
                      bottom: BorderSide(
                          width: 2,
                          color: const Color.fromARGB(255, 247, 242, 242)))),
              child: Row(children: [
                Icon(Icons.alarm),
                SizedBox(width: 5),
                Text("Open 10:00 AM - 8:00 AM")
              ])),
          Expanded(
              child: StreamBuilder<List<Clinic>>(
            stream: provider.clinicStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                  child: Text("No Data in Database"),
                );
              }
              final product = snapshot.data!;
              return ListView.builder(
                itemCount: product.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                     Row(
                            children: [
                              Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: const Color.fromARGB(255, 207, 203, 203)),
                                      borderRadius:BorderRadius.circular(10),
                                      ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ClipRRect(
                                            //  borderRadius: BorderRadius.circular(12),
                                            child: Image.network(
                                              product[index].docotrImg,
                                              height: 120,
                                              width: 120,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Text(product[index].name),
                                          Text(product[index].degree),
                                          Text(product[index].ex),
                                        ]),
                                  )),
                            ],
                          ),
                          SizedBox(height: 5,),
                          Text("Services",style:TextStyle(
                            fontSize:20,
                            fontWeight:FontWeight.bold
                          )),
                          Container(
                            decoration:BoxDecoration(
                               border: Border(
                      top: BorderSide(
                          width: 2,
                          color: const Color.fromARGB(255, 247, 242, 242)),
                      bottom: BorderSide(
                          width: 2,
                          color: const Color.fromARGB(255, 247, 242, 242)))),
                            child: Padding(padding:EdgeInsets.all(5),
                         child:
                          Row(
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                children: [
                                  Text(product[index].services[0]['sname']),
                                  Text(product[index].services[0]['sdescription']),
                                  Text("\u20b9${product[index].services[0]['price']}"),
                                  SizedBox(height: 10,),
                                  GestureDetector(
                                    onTap: (){
                                      showBottom();
                                    },
                                    child:
                                  Container(
                                    width:100,
                                    height:40,
                                    decoration:BoxDecoration(
                                      color:Colors.black,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    alignment:Alignment.center,
                                    child:Text("Book Now",style:TextStyle(
                                      color:Colors.white
                                    ))
                                  )
                            )],),
                            ),
                            ClipRRect(
                                             borderRadius: BorderRadius.circular(12),
                                            child: Image.asset(
                                              "assets/clinik1.jpg",
                                              height: 120,
                                              width: 120,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                          ],)
                  ))
                  ]),
                  );
                },
              );
            },
          ))
        ])));
  }
   void showBottom() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                    
                  ])
        );
      }
    );
}
}
