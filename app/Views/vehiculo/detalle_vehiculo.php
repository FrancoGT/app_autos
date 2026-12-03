<?php
/**
 * Contenido del modal "Detalle Vehículo" (lo carga info_vehiculos.php por POST).
 * Los campos van en la columna izquierda y las fotos en la derecha (en movil, debajo).
 */
$campos = [
    'placa'                    => ['Placa', $placa],
    'modelo'                   => ['Modelo', $modelo],
    'anio'                     => ['Año', $anio],
    'marca'                    => ['Marca', $marca],
    'cargo'                    => ['Cargo', 'Servicios'],
    'soat'                     => ['SOAT', $soat],
    'cambio_aceite'            => ['Cambio de aceite', $cambio_aceite],
    'tipo_combustible'         => ['Tipo de combustible', $tipo_combustible],
    'cantidad_combustible_mes' => ['Cantidad de combustible al mes', $cantidad_combustible_mes],
];
$totalFotos = count($fotos);
?>
<div data-placa="<?= esc($placa, 'attr') ?>">
  <section class="x_panel" aria-labelledby="titulo-datos">
    <div class="x_title">
      <h2 id="titulo-datos">Datos Principales</h2>
      <div class="clearfix"></div>
    </div>
    <div class="x_content">
      <div class="row">

        <div class="col-md-4 col-sm-6">
          <?php foreach ($campos as $id => [$etiqueta, $valor]): ?>
          <h4 class="text-center" id="lbl-<?= $id ?>"><?= esc($etiqueta) ?></h4>
          <div class="form-group">
            <input type="text" class="form-control text-center" id="<?= $id ?>" readonly
                   aria-labelledby="lbl-<?= $id ?>"
                   value="<?= esc($valor, 'attr') ?>" title="<?= esc($valor, 'attr') ?>">
          </div>
          <?php endforeach; ?>
        </div>

        <div class="col-md-8 col-sm-6">
          <?php if ($totalFotos === 0): ?>
          <div class="slider">
            <div class="slides">
              <div>
                <img class="img_slide" src="<?= base_url('assets/images/noimage.png') ?>"
                     alt="El vehículo <?= esc($placa, 'attr') ?> no tiene fotos registradas" width="300" height="300">
              </div>
            </div>
          </div>
          <?php else: ?>
          <div class="slider" data-slider role="region" aria-roledescription="carrusel"
               aria-label="Fotos del vehículo <?= esc($placa, 'attr') ?>">
            <?php if ($totalFotos > 1): ?>
              <?php foreach ($fotos as $i => $foto): ?>
            <a href="#slide-<?= $i + 1 ?>" class="<?= $i === 0 ? 'active' : '' ?>"
               aria-label="Ver foto <?= $i + 1 ?> de <?= $totalFotos ?>"<?= $i === 0 ? ' aria-current="true"' : '' ?>><?= $i + 1 ?></a>
              <?php endforeach; ?>
            <?php endif; ?>
            <div class="slides" tabindex="0" aria-label="Use las flechas izquierda y derecha para cambiar de foto">
              <?php foreach ($fotos as $i => $foto): ?>
              <div id="slide-<?= $i + 1 ?>" role="group" aria-roledescription="foto" aria-label="<?= $i + 1 ?> de <?= $totalFotos ?>">
                <img class="img_slide" src="<?= esc($foto, 'attr') ?>" width="300" height="300"
                     alt="Foto <?= $i + 1 ?> de <?= $totalFotos ?> del vehículo <?= esc($placa, 'attr') ?>"
                     <?= $i > 0 ? 'loading="lazy"' : '' ?> decoding="async">
              </div>
              <?php endforeach; ?>
            </div>
          </div>
          <?php endif; ?>
        </div>

      </div>
    </div>
  </section>

  <section class="x_panel" aria-labelledby="titulo-revision">
    <div class="x_title">
      <h2 id="titulo-revision">Revisión Técnica</h2>
      <div class="clearfix"></div>
    </div>
    <div class="x_content">
      <div class="table-responsive">
        <table class="table table-striped table-bordered mb-0" style="width:100%">
          <thead>
            <tr>
              <th scope="col">Estado</th>
              <th scope="col">Fecha</th>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($revisiones as $item): ?>
            <tr>
              <td><?= esc($item->estado_revision) ?></td>
              <td><?= esc(date('d-m-Y', strtotime($item->fecha_revision))) ?></td>
            </tr>
            <?php endforeach; ?>
            <?php if (empty($revisiones)): ?>
            <tr><td colspan="2" class="text-center text-muted">No hay revisiones técnicas registradas.</td></tr>
            <?php endif; ?>
          </tbody>
        </table>
      </div>
    </div>
  </section>

  <section class="x_panel mb-0" aria-labelledby="titulo-mantenimiento">
    <div class="x_title">
      <h2 id="titulo-mantenimiento">Mantenimiento</h2>
      <div class="clearfix"></div>
    </div>
    <div class="x_content">
      <div class="table-responsive">
        <table class="table table-striped table-bordered mb-0" style="width:100%">
          <thead>
            <tr>
              <th scope="col">Tipo</th>
              <th scope="col">Periodo</th>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($mantenimientos as $item): ?>
            <tr>
              <td><?= esc($item->tipo_mantenimiento) ?></td>
              <td><?= esc($item->periodo) ?></td>
            </tr>
            <?php endforeach; ?>
            <?php if (empty($mantenimientos)): ?>
            <tr><td colspan="2" class="text-center text-muted">No hay mantenimientos registrados.</td></tr>
            <?php endif; ?>
          </tbody>
        </table>
      </div>
    </div>
  </section>
</div>
