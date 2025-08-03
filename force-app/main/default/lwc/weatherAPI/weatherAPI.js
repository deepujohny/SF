import {LightningElement} from 'lwc';
import getWeather from '@salesforce/apex/WeatherAPI.getWeather';
export default class WeatherAPI extends LightningElement {
    city;
    condition;
    imageURL;
    timezone;



    handleonchange(event) {
        this.city = event.target.value;    }
    buttonClick() {
        getWeather({ city: this.city }).then((response)  => {
                console.log('Weather Data:', response);
                let parsedData = JSON.parse(response);
                this.imageURL = parsedData.current.condition.icon;
                this.condition = parsedData.current.condition.text;
                this.timezone = parsedData.location.tz_id;

            })
            .catch((error) => {
                this.timezone = null;
                this.imageURL = null;
                this.condition = 'No matching data found';
                 
                console.log('Error: ' + JSON.stringify(error));
                // Handle the error appropriately
            });
    }
}