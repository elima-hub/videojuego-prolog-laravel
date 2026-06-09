<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Controller;

Route::get('/', [Controller::class, 'index']);

Route::get('/personajes', [Controller::class, 'enlistarPersonajes']);
Route::get('/misiones', [Controller::class, 'enlistarMisiones']);
Route::get('/enemigos', [Controller::class, 'enlistarEnemigos']);
Route::get('/armas', [Controller::class, 'enlistarArmas']);
Route::post('/inventario', [Controller::class, 'obtenerInventario']);
Route::post('/mision', [Controller::class, 'consultarMision']);
Route::post('/mision-equipo', [Controller::class, 'consultarMisionEquipo']);
Route::post('/atacar', [Controller::class, 'atacarEnemigo']);
Route::post('/atacar-grupo', [Controller::class, 'atacarEnemigoGrupo']);
