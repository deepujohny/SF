@RestResource(urlMapping='/myfisrtWebservice')
global class myfisrtWebservice {

    @httpGet
    global static string doGet() {
    String Name=RestContext.request.params.get('Name');
    return 'You have passed' +name;
    }
   
}