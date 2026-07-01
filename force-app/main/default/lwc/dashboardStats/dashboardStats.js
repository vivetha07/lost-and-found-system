import { LightningElement, wire } from 'lwc';
import getDashboardCounts from '@salesforce/apex/LostFoundDashboardController.getDashboardCounts';

export default class DashboardStats extends LightningElement {

    total = 0;
    lost = 0;
    found = 0;

    @wire(getDashboardCounts)
    wiredCounts({data,error}){

        if(data){
            this.total = data.total;
            this.lost = data.lost;
            this.found = data.found;
        }

        if(error){
            console.error(error);
        }
    }
}