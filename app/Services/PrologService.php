<?php

namespace App\Services;

class PrologService {

    private string $swipl;
    private string $archivoProlog;

    public function __construct(){

        $this->swipl = 'C:\\Program Files\\swipl\\bin\\swipl.exe';
        $this->archivoProlog = base_path('base_conocimiento.pl');

    }

    public function consultar(string $consulta): string
    {
        $objetivo = $consulta . ', halt';

        $comando = sprintf(
            '"%s" -g "%s" -t "halt(1)" "%s" 2>&1',
            $this->swipl,
            str_replace('"','\\"', $objetivo),
            $this->archivoProlog
        );

        $resultado = shell_exec($comando);

        if ($resultado === null || trim($resultado) === ''){
            return 'Sin resultado';
        }

        return trim($resultado);
    }
}