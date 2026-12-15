/**
 * Basic Example - Historical Figures API
 *
 * This example demonstrates how to use the Historical Figures API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const historicalfiguresAPI = require('../index.js');

// Initialize the API client
const api = new historicalfiguresAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  name: "Abraham Lincoln",
  id: "pr_4fjvpxf8",
  occupation: "painter",
  country: "France",
  century: "19",
  limit: 1
};

// Make the API request using callback
console.log('Making request to Historical Figures API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
