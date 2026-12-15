"""
Historical Figures API - Basic Usage Example

This example demonstrates the basic usage of the Historical Figures API.
API Documentation: https://docs.apiverve.com/ref/historicalfigures
"""

import os
import requests
import json

API_KEY = os.getenv('APIVERVE_API_KEY', 'YOUR_API_KEY_HERE')
API_URL = 'https://api.apiverve.com/v1/historicalfigures'

def call_historicalfigures_api():
    """
    Make a GET request to the Historical Figures API
    """
    try:
        # Query parameters
        params &#x3D; {&#x27;name&#x27;: &#x27;Abraham Lincoln&#x27;, &#x27;id&#x27;: &#x27;pr_4fjvpxf8&#x27;, &#x27;occupation&#x27;: &#x27;painter&#x27;, &#x27;country&#x27;: &#x27;France&#x27;, &#x27;century&#x27;: &#x27;19&#x27;}

        headers = {
            'x-api-key': API_KEY
        }

        response = requests.get(API_URL, headers=headers, params=params)

        # Raise exception for HTTP errors
        response.raise_for_status()

        data = response.json()

        # Check API response status
        if data.get('status') == 'ok':
            print('✓ Success!')
            print('Response data:', json.dumps(data['data'], indent=2))
            return data['data']
        else:
            print('✗ API Error:', data.get('error', 'Unknown error'))
            return None

    except requests.exceptions.RequestException as e:
        print(f'✗ Request failed: {e}')
        return None

if __name__ == '__main__':
    print('📤 Calling Historical Figures API...\n')

    result = call_historicalfigures_api()

    if result:
        print('\n📊 Final Result:')
        print(json.dumps(result, indent=2))
    else:
        print('\n✗ API call failed')
