void main() {
  double celsius = 25.0;
  double fahrenheit = 100.0;
 
  
  
  print('=== Tempearature Converter ===');
  
  
 double convertedToF = celsiusToFahrenheit(celsius);
print('${celsius}°C = ${convertedToF.toStringAsFixed(1)}°F');  
  
  double convertedToC = fahrenheitToCelsius(fahrenheit);
  print('${fahrenheit}°F = ${convertedToC.toStringAsFixed(1)}°C');
  
  
   describeWeather(celsius);
   describeWeather(convertedToC);
}


double celsiusToFahrenheit(double celsius) {
double F = (celsius * 9/5) + 32;
  return F;
}



double fahrenheitToCelsius(double fahrenheit) {
  double C = (fahrenheit - 32) * 5/9;
  return C;
}



void describeWeather(double celsius) {
  String description;
  String activity;
  if(celsius <= 25){
    description = 'Warm and pleasent';
    activity = 'Great weather for outdoor activities!';
  } else{
    description ='Extremely hot';
    activity  = '  Avoid outdoor activities during peak hours!';
  }
print('${celsius.toStringAsFixed(1)}°C: $description - $activity'); 
}
