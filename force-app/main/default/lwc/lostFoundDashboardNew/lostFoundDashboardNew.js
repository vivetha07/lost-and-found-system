import { LightningElement, wire } from 'lwc';
import getDashboardItems from '@salesforce/apex/LostFoundDashboardService.getDashboardItems';

export default class LostFoundDashboardNew extends LightningElement {

    lostItems = [];
    foundItems = [];

    @wire(getDashboardItems)
    wiredData({ data, error }) {
        if (data) {
            this.lostItems = data.lost;
            this.foundItems = data.found;
        } else if (error) {
            console.error('Error:', error);
        }
    }
}