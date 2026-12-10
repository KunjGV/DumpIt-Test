import { LightningElement, api, track } from 'lwc';

export default class HeavyDeployWidget13 extends LightningElement {
    @api recordId;
    @api title = 'Heavy Deployment Widget 13';
    @track items = [];
    @track isLoading = false;

    connectedCallback() {
        this.generateMockRows();
    }

    generateMockRows() {
        const rows = [];
        for (let i = 1; i <= 25; i++) {
            rows.push({
                id: `row-${i}`,
                label: `Metric Node ${i} - Component 13`,
                score: (i * 13 * 3.14).toFixed(2),
                status: i % 2 === 0 ? 'Active' : 'Pending'
            });
        }
        this.items = rows;
    }

    handleRefresh() {
        this.isLoading = true;
        this.generateMockRows();
        this.isLoading = false;
    }
}