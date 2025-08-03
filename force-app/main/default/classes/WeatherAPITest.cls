/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
public class WeatherAPITest {
    
    // Mock implementation to simulate callout response
    public class WeatherAPIMock implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setBody('{"location":{"name":"London"},"current":{"temp_c":20,"condition":{"text":"Sunny"}}}');
            res.setStatusCode(200);
            return res;
        }
    }

    @isTest
    static void testGetWeather() {
        // Set mock callout
        Test.setMock(HttpCalloutMock.class, new WeatherAPIMock());

        // Perform test within callout context
        Test.startTest();
        String response = WeatherAPI.getWeather('London');
        Test.stopTest();

        // Validate response (optional)
        System.assertNotEquals(null, response, 'Response should not be null');
        System.assert(response.contains('London'), 'Response should contain city name');
    }
}