import 'dart:convert';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app2/Hourly_Forcast_Item.dart';
import 'package:weather_app2/Additional_info.dart';
import 'User_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'serects.dart';
import 'Login_page.dart';

class WeatherScreen extends StatefulWidget {
  
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController cityController = TextEditingController();
  String cityName = "London";
  Future<Map<String, dynamic>> getCurrentWeather() async {
  try {
    final res = await http.get(
      Uri.parse(
        "http://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$OpenWeatherAPIKey"
      ),
    );
    final data = jsonDecode(res.body);

    if (data["cod"] != "200") {
      throw data["message"] ?? 'City not found';
    }
    // Get Kelvin value and convert to Fahrenheit
    // double kelvin = data['main']['temp'];
    // double fahrenheit = (kelvin);
    return data;

  } catch (e) {
    throw e.toString();
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
           style: TextStyle(fontWeight: FontWeight.bold,
           fontSize: 24),
           ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            FirebaseAuth.instance.signOut();
            Navigator.pushNamed(context, '/login_page');
          }, icon: const Icon(Icons.logout)),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Add refresh functionality here

              setState(() {
    
              });
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: getCurrentWeather(),
        builder:(context,snapshot) {
          print(snapshot);
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator());
          }
          if(snapshot.hasError){
            return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      children: [
        TextField(
          controller: cityController,
          decoration: InputDecoration(
            hintText: "Enter city name",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              cityName = cityController.text;
            });
          },
          
          child: Text("Get Weather"),
        ),
        SizedBox(height: 20),
        Text(
          snapshot.error.toString(),
          style: TextStyle(fontSize: 18, color: Colors.red),
        ),
        Text("Tap refresh or enter a new city."),
      ],
    ),
  );
          }
          final data=snapshot.data!;
          
          final CurrentTemp=data['list'][0]['main']['temp'];
          final CurrentSky=data['list'][0]['weather'][0]['main'];
          final CurrentPressure=data['list'][0]['main']['pressure'];
          final CurrentHumidity=data['list'][0]['main']['humidity'];
          final CurrentWindSpeed=data['list'][0]['wind']['speed'];
          return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // main card
              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child:  Padding(
                      padding:  EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                        
                          // Text("London", style: TextStyle(
                          //   fontSize: 40, fontWeight: FontWeight.bold
                          // ),
                          // ),
                          TextField(
                            controller: cityController,
                            decoration: InputDecoration(
                              hintText: "Enter city name",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                // Update the city name and fetch new weather data
                                // You might want to add validation here
                                 cityName = cityController.text;
                                // Call your method to fetch weather data for the new city
                              });
                            },
                            child: Text("Get Weather"),
                          ),
                          Text("${CurrentTemp}°F", style:TextStyle(
                            fontSize: 32, fontWeight: FontWeight.bold
                          ),
                          ),
                          SizedBox(height: 16),
                          Icon(CurrentSky=='Clouds' || CurrentSky=='Rain' ? Icons.cloud : Icons.sunny, size: 64
                          ),
                          SizedBox(height: 16),
                          Text("${CurrentSky}", style: TextStyle(
                            fontSize: 20
                          ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                ),
              ),
              const SizedBox(height: 20),
              Text("Weather Forecast", style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(height: 16),
              // weather forcast cards
              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     children: [
              //       for(int i=0;i<5;i++)
              //         HourlyForcastItem(time:data['list'][i+1]['dt_txt'].substring(11, 16),  
              //         icon: data['list'][i+1]['weather'][0]['main']=='Clouds' || data['list'][i+1]['weather'][0]['main']=='Rain' ? Icons.cloud : Icons.sunny, 
              //         temperature: data['list'][i+1]['main']['temp'].toString(),
              //         )
              //     ],
              //     ),
              // ),

              SizedBox(
                height: 120,
                child: ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return HourlyForcastItem(
                      time: data['list'][index + 1]['dt_txt'].substring(11, 16),
                      icon: data['list'][index + 1]['weather'][0]['main'] == 'Clouds' || data['list'][index + 1]['weather'][0]['main'] == 'Rain'
                          ? Icons.cloud
                          : Icons.sunny,
                      temperature: data['list'][index + 1]['main']['temp'].toString(),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text("Additional Information", style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  additionalinfo(icon: Icons.water_drop, label: "Humidity", value: CurrentHumidity.toString()),
                  additionalinfo(icon: Icons.air, label: "Wind", value: CurrentWindSpeed.toString()),
                  additionalinfo(icon: Icons.umbrella, label: "Pressure", value: CurrentPressure.toString()),
                ],
              ),
            ],
          ),
        );
        },
      ),
    ); 
  }
}




