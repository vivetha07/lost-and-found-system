import { LightningElement, track } from 'lwc';
import getItems from '@salesforce/apex/LostFoundController.getItems';

export default class LostFoundDashboard extends LightningElement {

@track items = [];
searchKey = '';
statusFilter = '';

statusOptions = [
{ label: 'All', value: '' },
{ label: 'Lost', value: 'LOST' },
{ label: 'Found', value: 'FOUND' },
{ label: 'Claimed', value: 'CLAIMED' }
];

connectedCallback(){
this.loadItems();
}

loadItems(){

getItems({
searchKey : this.searchKey,
statusFilter : this.statusFilter
})
.then(result => {
this.items = result;
})
.catch(error => {
console.error(error);
});

}

handleSearch(event){

this.searchKey = event.target.value;
this.loadItems();

}

handleStatusChange(event){

this.statusFilter = event.detail.value;
this.loadItems();

}

}