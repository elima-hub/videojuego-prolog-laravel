<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sistema de Juego — Base de Conocimiento</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark text-light">

    <div class="container py-4">
        <div class="text-center mb-4">
            <h1 class="display-5 fw-bold">⚔️ Sistema de Juego</h1>
            <p class="text-secondary">Consultas a la base de conocimiento Prolog</p>
        </div>

        <div class="card bg-secondary text-light mb-4">
            <div class="card-header">
                <h5 class="mb-0">Información de la base de conocimiento</h5>
            </div>
            <div class="card-body d-flex flex-wrap gap-2">
                <a href="/personajes" class="btn btn-outline-light">Ver personajes</a>
                <a href="/misiones"   class="btn btn-outline-light">Ver misiones</a>
                <a href="/enemigos"   class="btn btn-outline-light">Ver enemigos</a>
                <a href="/armas"      class="btn btn-outline-light">Ver armas</a>
            </div>
        </div>

        <div class="row mb-4">
            <div class="col-md-6 mb-4 mb-md-0">
                <div class="card bg-secondary text-light h-100">
                    <div class="card-header">
                        <h5 class="mb-0">Ver inventario de un personaje</h5>
                    </div>
                    <div class="card-body">
                        <form method="POST" action="/inventario">
                            @csrf
                            <div class="mb-3">
                                <label class="form-label">Personaje</label>
                                <select name="personaje" class="form-select" required>
                                    <option value="Elara" @selected(old('personaje') == 'Elara')>Elara</option>
                                    <option value="Kael" @selected(old('personaje') == 'Kael')>Kael</option>
                                    <option value="Rin" @selected(old('personaje') == 'Rin')>Rin</option>
                                    <option value="Urbin" @selected(old('personaje') == 'Urbin')>Urbin</option>
                                    <option value="Doley" @selected(old('personaje') == 'Doley')>Doley</option>
                                    <option value="Telemaco" @selected(old('personaje') == 'Telemaco')>Telemaco</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Consultar inventario</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card bg-secondary text-light h-100">
                    <div class="card-header">
                        <h5 class="mb-0">¿Puede un personaje completar una misión?</h5>
                    </div>
                    <div class="card-body">
                        <form method="POST" action="/mision">
                            @csrf
                            <div class="mb-3">
                                <label class="form-label">Personaje</label>
                                <select name="personaje" class="form-select" required>
                                    <option value="Elara" @selected(old('personaje') == 'Elara')>Elara</option>
                                    <option value="Kael" @selected(old('personaje') == 'Kael')>Kael</option>
                                    <option value="Rin" @selected(old('personaje') == 'Rin')>Rin</option>
                                    <option value="Urbin" @selected(old('personaje') == 'Urbin')>Urbin</option>
                                    <option value="Doley" @selected(old('personaje') == 'Doley')>Doley</option>
                                    <option value="Telemaco" @selected(old('personaje') == 'Telemaco')>Telemaco</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Misión</label>
                                <select name="mision" class="form-select" required>
                                    <option value="m1" @selected(old('mision') == 'm1')>m1 - Bosque de Sombras</option>
                                    <option value="m2" @selected(old('mision') == 'm2')>m2 - Cueva del Dragón</option>
                                    <option value="m3" @selected(old('mision') == 'm3')>m3 - Torre Arcana</option>
                                    <option value="m4" @selected(old('mision') == 'm4')>m4 - Ruinas del Norte</option>
                                    <option value="m5" @selected(old('mision') == 'm5')>m5 - Cima del Coloso</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Consultar misión</button>
                        </form>
                    </div>
                </div>
            </div>

        </div>

        
        <div class="row mb-4">
            <div class="col-md-6 mb-4 mb-md-0">
                <div class="card bg-secondary text-light h-100">
                    <div class="card-header">
                        <h5 class="mb-0">¿Puede un equipo completar una misión?</h5>
                    </div>
                    <div class="card-body">
                        <form method="POST" action="/mision-equipo">
                            @csrf
                            <div class="mb-3">
                                <label class="form-label">Equipo (selecciona dos o más)</label>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Elara" id="eq1"
                                        @checked(in_array('Elara', old('personajes', [])))>
                                    <label class="form-check-label" for="eq1">Elara</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Kael" id="eq2"
                                        @checked(in_array('Kael', old('personajes', [])))>
                                    <label class="form-check-label" for="eq2">Kael</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Rin" id="eq3"
                                        @checked(in_array('Rin', old('personajes', [])))>
                                    <label class="form-check-label" for="eq3">Rin</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Urbin" id="eq4"
                                        @checked(in_array('Urbin', old('personajes', [])))>
                                    <label class="form-check-label" for="eq4">Urbin</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Doley" id="eq5"
                                        @checked(in_array('Doley', old('personajes', [])))>
                                    <label class="form-check-label" for="eq5">Doley</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Telemaco" id="eq6"
                                        @checked(in_array('Telemaco', old('personajes', [])))>
                                    <label class="form-check-label" for="eq6">Telemaco</label>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Misión</label>
                                <select name="mision" class="form-select" required>
                                    <option value="m1" @selected(old('mision') == 'm1')>m1 - Bosque de Sombras</option>
                                    <option value="m2" @selected(old('mision') == 'm2')>m2 - Cueva del Dragón</option>
                                    <option value="m3" @selected(old('mision') == 'm3')>m3 - Torre Arcana</option>
                                    <option value="m4" @selected(old('mision') == 'm4')>m4 - Ruinas del Norte</option>
                                    <option value="m5" @selected(old('mision') == 'm5')>m5 - Cima del Coloso</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Consultar misión en equipo</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card bg-secondary text-light h-100">
                    <div class="card-header">
                        <h5 class="mb-0">Atacar a un enemigo</h5>
                    </div>
                    <div class="card-body">
                        <form method="POST" action="/atacar">
                            @csrf
                            <div class="mb-3">
                                <label class="form-label">Personaje</label>
                                <select name="personaje" class="form-select" required>
                                    <option value="Elara" @selected(old('personaje') == 'Elara')>Elara</option>
                                    <option value="Kael" @selected(old('personaje') == 'Kael')>Kael</option>
                                    <option value="Rin" @selected(old('personaje') == 'Rin')>Rin</option>
                                    <option value="Urbin" @selected(old('personaje') == 'Urbin')>Urbin</option>
                                    <option value="Doley" @selected(old('personaje') == 'Doley')>Doley</option>
                                    <option value="Telemaco" @selected(old('personaje') == 'Telemaco')>Telemaco</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Enemigo</label>
                                <select name="enemigo" class="form-select" required>
                                    <option value="Pax" @selected(old('enemigo') == 'Pax')>Pax</option>
                                    <option value="Vitaly" @selected(old('enemigo') == 'Vitaly')>Vitaly</option>
                                    <option value="Ferfelus" @selected(old('enemigo') == 'Ferfelus')>Ferfelus</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-danger">Atacar</button>
                        </form>
                    </div>
                </div>
            </div>

        </div>

        <div class="card bg-secondary text-light mb-4">
            <div class="card-header">
                <h5 class="mb-0">Ataque en grupo a un enemigo</h5>
            </div>
            <div class="card-body">
                <form method="POST" action="/atacar-grupo">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label">Equipo (selecciona dos o más)</label>
                        <div class="row">
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Elara" id="ag1"
                                        @checked(in_array('Elara', old('personajes', [])))>
                                    <label class="form-check-label" for="ag1">Elara</label>
                                </div>
                            </div>
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Kael" id="ag2"
                                        @checked(in_array('Kael', old('personajes', [])))>
                                    <label class="form-check-label" for="ag2">Kael</label>
                                </div>
                            </div>
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Rin" id="ag3"
                                        @checked(in_array('Rin', old('personajes', [])))>
                                    <label class="form-check-label" for="ag3">Rin</label>
                                </div>
                            </div>
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Urbin" id="ag4"
                                        @checked(in_array('Urbin', old('personajes', [])))>
                                    <label class="form-check-label" for="ag4">Urbin</label>
                                </div>
                            </div>
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Doley" id="ag5"
                                        @checked(in_array('Doley', old('personajes', [])))>
                                    <label class="form-check-label" for="ag5">Doley</label>
                                </div>
                            </div>
                            <div class="col-6 col-md-2">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="personajes[]" value="Telemaco" id="ag6"
                                        @checked(in_array('Telemaco', old('personajes', [])))>
                                    <label class="form-check-label" for="ag6">Telemaco</label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Enemigo</label>
                        <select name="enemigo" class="form-select" style="max-width: 300px;" required>
                            <option value="Pax" @selected(old('enemigo') == 'Pax')>Pax</option>
                            <option value="Vitaly" @selected(old('enemigo') == 'Vitaly')>Vitaly</option>
                            <option value="Ferfelus" @selected(old('enemigo') == 'Ferfelus')>Ferfelus</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-danger">Atacar en grupo</button>
                </form>
            </div>
        </div>

        @if(isset($resultado))
        <div class="alert alert-info mb-4">
            <h5 class="alert-heading">Resultado</h5>
            <pre class="mb-0">{{ $resultado }}</pre>
        </div>
        @endif

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>