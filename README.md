# Sistema de Juego Medieval

Un juego de rol medieval modelado como base de conocimiento en Prolog, con una interfaz web en Laravel encima para poder consultarlo sin escribir una sola línea de código lógico.

La idea nació de un problema práctico: la base de conocimiento funcionaba bien, pero para probarla había que abrir la consola de SWI-Prolog y escribir las consultas a mano. Quien no supiera Prolog no podía usarla. Así que armé una capa web con formularios y menús desplegables que traduce lo que el usuario elige en una consulta real contra el archivo `.pl`.

Lo desarrollé solo, de punta a punta: la base de conocimiento, el puente entre PHP y Prolog, y la interfaz.

---

## Qué hace

Desde el navegador puedes:

- **Consultar personajes, misiones y equipamiento** — ver los datos cargados en la base de conocimiento
- **Evaluar si un personaje puede completar una misión** — el sistema revisa nivel, clase y equipo requerido, y responde si es viable junto con la experiencia que otorgaría
- **Evaluar un equipo completo** — comprueba si un grupo de personajes reúne entre todos lo necesario para una misión
- **Simular un combate** — enfrenta a dos personajes y determina el resultado según sus atributos y equipamiento

Todas las respuestas salen de reglas lógicas en Prolog, no de condicionales en PHP.

---

## Cómo está construido

En lugar de capas de objetos, este proyecto se entiende mejor como un flujo. La consulta viaja en una sola dirección y regresa con el resultado:

```
Vista (Blade + Bootstrap)
        ↓  el usuario elige personaje y misión
Controller (Laravel)
        ↓  arma los parámetros
PrologService
        ↓  ejecuta swipl vía shell_exec()
base_conocimiento.pl
        ↓  aplica las reglas y responde
        ← el resultado sube de vuelta y se pinta en pantalla
```

El corazón del proyecto es `PrologService`. Es la clase que construye el comando de consulta, lo lanza contra el intérprete de SWI-Prolog usando `shell_exec()`, captura la salida de texto y la limpia para que Laravel pueda mostrarla como una respuesta legible.

La base de conocimiento define los hechos —qué personajes existen, sus niveles, qué misiones hay, qué exige cada una— y las reglas que deducen lo demás: si alguien está capacitado para una misión, si un equipo cubre los requisitos entre todos, quién gana un enfrentamiento.

---

## Tecnologías

| Herramienta | Para qué |
|---|---|
| SWI-Prolog | Base de conocimiento, hechos y reglas de inferencia |
| Laravel 13 | Framework de la capa web |
| PHP 8.4 | Lenguaje del backend |
| Blade | Plantillas de las vistas |
| Bootstrap 5 | Estilos de la interfaz |
| `shell_exec()` | Puente entre PHP y el intérprete de Prolog |

---

## Cómo ejecutarlo

Necesitas **SWI-Prolog instalado y accesible desde la terminal** (comprueba con `swipl --version`), además de PHP 8.4 y Composer.

```bash
git clone <URL-DEL-REPOSITORIO>
cd sistema-juego-medieval
composer install
cp .env.example .env
php artisan key:generate
php artisan serve
```

Abre `http://localhost:8000` en el navegador.

> Importante: este proyecto no se puede desplegar en un hosting estático. Necesita un servidor con SWI-Prolog instalado, porque la aplicación invoca el intérprete en cada consulta.

---

## Reflexión

Este proyecto me obligó a cambiar de forma de pensar. Venía acostumbrado a programar diciendo *cómo* hacer las cosas paso a paso, y en Prolog uno describe *qué* es verdad y deja que el motor deduzca el resto. Las primeras reglas me salieron mal justamente por eso: intentaba escribir bucles donde bastaba con dejar que el backtracking hiciera el trabajo.

Lo más complicado fue conectar los dos mundos. PHP y Prolog no hablan el mismo idioma y no existe un conector oficial entre ellos, así que la comunicación termina siendo texto plano: armo un comando, lo ejecuto con `shell_exec()` y recibo de vuelta una cadena que hay que interpretar. Ahí aprendí a validar cada entrada antes de mandarla al comando y a manejar el caso en que Prolog no devuelve nada, que al principio rompía la vista sin explicación.

Al final me quedó claro que integrar dos paradigmas distintos no es cuestión de que ambos funcionen por separado, sino de diseñar bien la frontera entre los dos.

---

## Autor

**Eddy Lima** — Ingeniería en Sistemas, Universidad Espíritu Santo
[github.com/elima-hub](https://github.com/elima-hub) · [elima-hub.github.io](https://elima-hub.github.io/)
