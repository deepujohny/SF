public with sharing class WeatherAPI {
    @AuraEnabled
    public static string getWeather(String city){
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        String encodedCity = EncodingUtil.urlEncode(city, 'UTF-8');
        req.setEndpoint('callout:WeatherAPI/current.json?q='+encodedCity);
        req.setMethod('GET');
        httpResponse res = http.send(req);
        return res.getBody();
    }   
}