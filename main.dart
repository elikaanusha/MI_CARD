<!DOCTYPE html>
<html>
<head>
    <title>Smart Traffic Management</title>
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCc38k2vInGnt7Pe4J0LxgTNwSZk03VQl8"></script>
</head>
<body>
    <h2>🚦 Smart Traffic Management</h2>
    <input type="text" id="origin" placeholder="Enter Start Location">
    <input type="text" id="destination" placeholder="Enter Destination">
    <button onclick="getRoute()">Get Route</button>

    <div id="results"></div>

    <script>
        async function getRoute() {
            const origin = document.getElementById('origin').value;
            const destination = document.getElementById('destination').value;

            const response = await fetch('/get_route', {
                method: 'POST',
                headers: {'Conimport 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal,
        body: SafeArea(
          child: Column(
            children: <Widget>[
              CircleAvatar(
                radius: 50.0,
                backgroundImage: AssetImage('images/anusha.jpg'
                    ),
              ),
              Text(
                'anusha',
                style: TextStyle(
                  fontFamily: 'Pacifico',
                  fontSize: 40.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'FLUTTER DEVELOPER',
                style: TextStyle(
                  fontFamily: 'Source Sans Pro',
                  color: Colors.teal.shade100,
                  fontSize: 20.0,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 150.0,
                  child: Divider(
                  color: Colors.teal.shade100,
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.phone,
                    color: Colors.teal,
                  ),
                  title: Text(
                    '+91 6890536420',
                    style: TextStyle(
                      color: Colors.teal.shade900,
                      fontFamily: 'Source Sans Pro',
                      fontSize: 20.0,
                    ),
                  ),
              )),

              Card(
                  margin: EdgeInsets.symmetric(vertical:10.0, horizontal: 25.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.email,
                      color: Colors.teal,
                    ),
                    title: Text(
                      'anusha@gamil.com',
                      style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.teal.shade900,
                          fontFamily: 'Source Sans Pro'),
                    ),
                  )
              )

            ],
            )),
          ),
        );
  }
}




tent-Type': 'application/json'},
                body: JSON.stringify({origin, destination})
            });

            const data = await response.json();

            if (data.error) {
                document.getElementById('results').innerHTML = `<p style="color:red">${data.error}</p>`;
                return;
            }

            let html = "<h3>Available Routes:</h3>";
            data.forEach((route, index) => {
                html += `<b>Route ${index+1}: ${route.summary}</b><br>`;
                html += `Distance: ${route.distance} <br>`;
                html += `Duration: ${route.duration} <br>`;
                html += `Duration in Traffic: ${route.duration_in_traffic} <br>`;
                html += `Steps:<ul>`;
                route.steps.forEach(step => {
                    html += `<li>${step.instruction} (${step.distance})</li>`;
                });
                html += `</ul><hr>`;
            });

            document.getElementById('results').innerHTML = html;
        }
    </script>
</body>
</html>
