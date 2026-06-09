<?php

namespace App\Http\Controllers;

use App\Services\PrologService;
use Illuminate\Http\Request;

class Controller extends BaseController {

    private PrologService $prolog;

    public function __construct(PrologService $prolog){
        $this->prolog = $prolog;
    }

    public function index(){
        return view('index');
    }

    public function enlistarPersonajes(){
        $resultado = $this->prolog->consultar('lista_personajes(M), write(M)');
        return view('index', ['resultado' => $resultado]);
    }

    public function enlistarMisiones(){
        $resultado = $this->prolog->consultar('lista_misiones(M), write(M)');
        return view('index', ['resultado' => $resultado]);
    }

    public function enlistarEnemigos(){
        $resultado = $this->prolog->consultar('lista_enemigos(M), write(M)');
        return view('index', ['resultado' => $resultado]);
    }

    public function enlistarArmas(){
        $resultado = $this->prolog->consultar('lista_armas(M), write(M)');
        return view('index', ['resultado' => $resultado]);
    }

    public function obtenerInventario(Request $request){
        $personaje = $request->input('personaje');
        $resultado = $this->prolog->consultar("ver_inventario('{$personaje}', M), write(M)");
        return view('index', ['resultado' => $resultado]);
    }

    public function consultarMision(Request $request){
        $personaje = $request->input('personaje');
        $mision = $request->input('mision');
        $resultado = $this->prolog->consultar("mensaje_mision('{$personaje}', {$mision}, M), write(M)");
        return view('index', ['resultado' => $resultado]);
    }

    public function consultarMisionEquipo(Request $request){
        $personajes = $request->input('personajes', []);
        $mision = $request->input('mision');
        $lista = $this->arrayListaProlog($personajes);
        $resultado = $this->prolog->consultar("mensaje_mision_equipo({$lista}, {$mision}, M), write(M)");
        return view('index', ['resultado' => $resultado]);
    }

    public function atacarEnemigo(Request $request){
        $personaje = $request->input('personaje');
        $enemigo = $request->input('enemigo');
        $resultado = $this->prolog->consultar("atacar_enemigo('{$personaje}', '{$enemigo}', M), write(M)");
        return view('index', ['resultado' => $resultado]);
    }

    public function atacarEnemigoGrupo(Request $request){
        $personajes = $request->input('personajes', []);
        $enemigo = $request->input('enemigo');
        $lista = $this->arrayListaProlog($personajes);
        $resultado = $this->prolog->consultar("atacar_enemigo_grupo({$lista}, '{$enemigo}', M), write(M)");
        return view('index', ['resultado' => $resultado]);
    }


    private function arrayListaProlog(array $personajes):string{
        $union = array_map(fn($p) => "'{$p}'", $personajes);
        return '[' . implode(',', $union) . ']';
    }

}
