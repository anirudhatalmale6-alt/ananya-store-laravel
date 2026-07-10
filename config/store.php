<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Store / Brand settings
    |--------------------------------------------------------------------------
    |
    | Central place for the storefront brand name and the administrator email
    | address that receives order notifications. Override in your .env file.
    |
    */

    'name' => env('APP_NAME', 'Ananya'),

    'tagline' => 'Where Tradition Meets Excellence',

    // Administrator inbox that receives a copy of every order + status email.
    'admin_email' => env('ADMIN_EMAIL', 'admin@ananya.com'),

    // "From" identity used on outgoing notification emails.
    'mail_from' => env('MAIL_FROM_ADDRESS', 'no-reply@ananya.com'),
    'mail_from_name' => env('MAIL_FROM_NAME', 'Ananya'),

    // Currency shown across the storefront.
    'currency' => '₹',
];
