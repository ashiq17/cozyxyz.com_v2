<?php

return [
    /*
    |--------------------------------------------------------------------------
    | SMS / SMS Gateway configuration
    |--------------------------------------------------------------------------
    |
    | Provide the default driver and provider-specific credentials below.
    | Supported drivers: "twilio", "http", "elitbuzz".
    |
    */

    'driver' => env('SMS_DRIVER', 'twilio'),

    'twilio' => [
        'sid' => env('TWILIO_SID'),
        'token' => env('TWILIO_TOKEN'),
        'from' => env('TWILIO_FROM'),
    ],

    'http' => [
        'url' => env('SMS_HTTP_URL'),
        'method' => env('SMS_HTTP_METHOD', 'GET'),
        'params' => [],
        'auth' => [
            'username' => env('SMS_HTTP_USERNAME'),
            'password' => env('SMS_HTTP_PASSWORD'),
        ],
    ],

    'elitbuzz' => [
        'api_key' => env('ELITBUZZ_API_KEY'),
        'senderid' => env('ELITBUZZ_SENDERID'),
        'base_url' => env('ELITBUZZ_BASE_URL', 'https://msg.elitbuzz-bd.com'),
        'chunk' => env('ELITBUZZ_CHUNK', 100),
    ],
];
