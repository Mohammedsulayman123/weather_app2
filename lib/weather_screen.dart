import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app2/Hourly_Forcast_Item.dart';
import 'package:weather_app2/Additional_info.dart';
import 'package:http/http.dart' as http;
import 'serects.dart';

class WeatherScreen extends StatefulWidget {
  
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Future<Map<String, dynamic>> getCurrentWeather() async {
  try {
    String CityName = "London";
    final res = await http.get(
      Uri.parse(
        "http://api.openweathermap.org/data/2.5/forecast?q=$CityName&APPID=$OpenWeatherAPIKey"
      ),
    );
    final data = jsonDecode(res.body);

    if (data["cod"] != "200") {
      throw 'An unexpected error occurred';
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
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Add refresh functionality here

              setState(() {});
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
            return Text(snapshot.error.toString());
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




