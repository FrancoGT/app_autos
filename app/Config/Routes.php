<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
$routes->setAutoRoute(false);

$routes->get('/', 'Login::index');
$routes->get('login', 'Login::index');
$routes->post('login', 'Login::login', ['filter' => 'csrf']);
$routes->post('logout', 'Logout::index', ['filter' => 'csrf']);

$routes->group('vehiculo', ['filter' => 'auth'], static function ($routes) {
    $routes->get('', 'Vehiculo::index');
    $routes->get('index', 'Vehiculo::index');
    $routes->get('ajax_list', 'Vehiculo::ajaxList');
    // El detalle se abre en un modal; el ID viaja en el cuerpo del POST, no en la URL.
    $routes->post('detalle', 'Vehiculo::detalle', ['filter' => 'csrf']);
});
