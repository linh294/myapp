<?php
return [
    'DB_HOST'     => getenv('DB_HOST') ?: 'localhost',
    'DB_USERNAME' => getenv('DB_USER') ?: '',
    'DB_PASSWORD' => getenv('DB_PASS') ?: '',
    'DB_DATABASE' => getenv('DB_NAME') ?: '',
];