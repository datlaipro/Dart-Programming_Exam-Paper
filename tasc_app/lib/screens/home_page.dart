import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List places = [];

  // Hàm gọi API từ Spring Boot
  Future<void> fetchPlaces() async {
    try {
      // Thay '10.0.2.2' bằng IP máy bạn nếu chạy máy ảo Android
      final response = await http.get(Uri.parse('http://localhost:8080/api/getAllPlace'));
      if (response.statusCode == 200) {
        setState(() {
          places = json.decode(response.body);
        });
      }
    } catch (e) {
      print("Lỗi gọi API: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchPlaces();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hi Guy!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text("Where are you going next"),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "Search your destination",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildCategoryItem(Icons.hotel, "Hotels"),
                  _buildCategoryItem(Icons.flight, "Flights"),
                  _buildCategoryItem(Icons.all_inclusive, "All"),
                ],
              ),
              SizedBox(height: 20),
              Text("Popular Destinations", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              
              // PHẦN QUAN TRỌNG: Vùng có thể cuộn (Scrollable)
              Expanded(
                child: ListView.builder(
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: EdgeInsets.only(bottom: 15),
                      child: ListTile(
                        leading: Container(
                          width: 60,
                          color: Colors.grey[300],
                          child: Icon(Icons.image), // Có thể thay bằng Image.network nếu có link ảnh
                        ),
                        title: Text(places[index]['name']),
                        subtitle: Text("⭐ ${places[index]['rating']}"),
                        trailing: Icon(Icons.favorite_border),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(child: Icon(icon)),
        Text(label),
      ],
    );
  }
}