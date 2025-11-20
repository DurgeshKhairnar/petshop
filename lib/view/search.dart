import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Search extends StatefulWidget{
  const Search({super.key});
  @override
  State<Search>createState()=> _Search();
}

class _Search extends State<Search>{
   String  searchText = "";
   Stream <QuerySnapshot>searchProduct(String text){
    if(text.isEmpty){
      return FirebaseFirestore.instance.collection('food').orderBy('name').snapshots();
    }else{
      return FirebaseFirestore.instance.collection('food').orderBy('name').startAt([text.toUpperCase()]).endAt(['${text.toUpperCase()}\uf8ff']).snapshots();
     }
   }
  @override
  Widget build(BuildContext context){
 
    return Scaffold(
      backgroundColor:Colors.white,
      body:SafeArea(child:Column(
        children:[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                onChanged:(value) {
                  setState(() {
                     searchText = value;
                  },);  
                },
                decoration:InputDecoration(
                  prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Search Clinics, Services and Food",
                    hintStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                    ),
                    border:OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.5), // No border when unfocused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.black, width: 1.5), // Change this color
                    ),
                
                ),
                
              ),
            ),
            SizedBox(height: 10,),
            Expanded(child:searchText.isEmpty ? Center(child:Text("Search the Data") ,):
            StreamBuilder(
              stream:searchProduct(searchText),
              builder:(context, snapshot) {
                 if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text('No results found.'));
                  }
                   var results = snapshot.data!.docs;
                   return ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      var productData = results[index].data() as Map<String, dynamic>;
                      return ListTile(
                        leading:Image.network(productData['img']),
                        title: Text(productData['name'] ?? 'No Name'),
                        subtitle: Text("\u20b9${productData['price'] ?? '0'}"),
                      );
                    },
                  );
            },),)
        ]
      ))
    );
  }
}  