        <!-- page content -->
        <div class="right_col" role="main">
          <div class="">
            <div class="page-title">
              <div class="title_left"></div>
              <div class="title_right"></div>
            </div>

            <div class="clearfix"></div>

            <div class="row">
              <div class="col-md-12 col-sm-12">
                <section class="x_panel" aria-labelledby="titulo-vehiculos">
                  <div class="x_title">
                    <h2 id="titulo-vehiculos">Vehículos</h2>
                    <ul class="nav navbar-right panel_toolbox">
                      <li><a class="collapse-link" role="button" tabindex="0" aria-expanded="true" aria-controls="panel-vehiculos" aria-label="Contraer o expandir Vehículos"><i class="fa fa-chevron-up" aria-hidden="true"></i></a></li>
                    </ul>
                    <div class="clearfix"></div>
                  </div>
                  <div class="x_content" id="panel-vehiculos">
                    <div class="row">
                      <div class="col-sm-12">
                        <div class="card-box table-responsive">
                          <table id="vehiculos" class="table table-striped table-bordered" style="width:100%">
                            <thead>
                              <tr>
                                <th scope="col" style="width:50px">Tipo</th>
                                <th scope="col">Marca</th>
                                <th scope="col">Modelo</th>
                                <th scope="col" style="width:60px">Placa</th>
                                <th scope="col">Año</th>
                                <th scope="col">Estado</th>
                                <th scope="col"><span class="sr-only">Acciones</span></th>
                              </tr>
                            </thead>
                            <tbody></tbody>
                          </table>
                        </div>
                      </div>
                    </div>
                  </div>
                </section>
              </div>
            </div>
          </div>
        </div>
        <!-- /page content -->

        <!-- Modal de detalle: el contenido se pide por POST, el ID no aparece en la URL -->
        <div class="modal fade" id="modal-vehiculo" tabindex="-1" role="dialog" aria-labelledby="modal-vehiculo-titulo" aria-hidden="true">
          <div class="modal-dialog modal-xl modal-dialog-scrollable" role="document">
            <div class="modal-content">
              <div class="modal-header">
                <h5 class="modal-title" id="modal-vehiculo-titulo">Detalle Vehículo</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Cerrar">
                  <span aria-hidden="true">&times;</span>
                </button>
              </div>
              <div class="modal-body" id="modal-vehiculo-cuerpo" aria-live="polite"></div>
              <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
              </div>
            </div>
          </div>
        </div>

        <script>
          $(function () {
            var urlLogin = <?= json_encode(site_url('login')) ?>;
            var urlDetalle = <?= json_encode(site_url('vehiculo/detalle')) ?>;
            var csrfNombre = <?= json_encode(csrf_token()) ?>;
            var csrfHash = <?= json_encode(csrf_hash()) ?>;
            var $tabla = $('#vehiculos');
            var $modal = $('#modal-vehiculo');
            var $titulo = $('#modal-vehiculo-titulo');
            var $cuerpo = $('#modal-vehiculo-cuerpo');
            var $origen = null;
            var peticion = null;

            // El token CSRF cambia en cada POST: actualizarlo en la pagina (incluido el formulario de cierre de sesion).
            function actualizarCsrf(xhr) {
              var nuevo = xhr && xhr.getResponseHeader('X-CSRF-TOKEN');
              if (nuevo) {
                csrfHash = nuevo;
                $('input[name="' + csrfNombre + '"]').val(nuevo);
              }
            }

            function mensaje(texto, clase) {
              $cuerpo.empty().append($('<p class="text-center my-4" role="alert">').addClass(clase).text(texto));
            }

            $tabla.on('click', 'button[data-vehiculo]', function () {
              $origen = $(this);
              if (peticion) {
                peticion.abort();
              }
              $titulo.text('Detalle Vehículo');
              $cuerpo.html('<p class="text-center text-muted my-4"><i class="fa fa-spinner fa-spin" aria-hidden="true"></i> Cargando detalle...</p>');
              $modal.modal('show');

              var datos = { vehiculo: $origen.data('vehiculo') };
              datos[csrfNombre] = csrfHash;
              peticion = $.ajax({ url: urlDetalle, method: 'POST', data: datos, dataType: 'html' })
                .done(function (html, estado, xhr) {
                  actualizarCsrf(xhr);
                  $cuerpo.html(html);
                  var placa = $cuerpo.find('[data-placa]').data('placa');
                  if (placa) {
                    $titulo.text('Detalle Vehículo ' + placa);
                  }
                  window.VehiculosUI.iniciarCarruseles($cuerpo[0]);
                })
                .fail(function (xhr, estado) {
                  actualizarCsrf(xhr);
                  if (estado === 'abort') {
                    return;
                  }
                  if (xhr.status === 401) {
                    window.location.href = urlLogin;
                  } else if (xhr.status === 404) {
                    mensaje('No se encontró el vehículo o no tiene permiso para consultarlo.', 'text-muted');
                  } else if (xhr.status === 403) {
                    mensaje('La verificación de seguridad expiró. Recargue la página e inténtelo de nuevo.', 'text-danger');
                  } else {
                    mensaje('No se pudo cargar el detalle. Inténtelo de nuevo.', 'text-danger');
                  }
                })
                .always(function () {
                  peticion = null;
                });
            });

            // Al cerrar: cancelar la carga pendiente, vaciar el contenido y devolver el foco al boton que abrio el modal.
            $modal.on('hidden.bs.modal', function () {
              if (peticion) {
                peticion.abort();
              }
              $cuerpo.empty();
              if ($origen && document.body.contains($origen[0])) {
                $origen.trigger('focus');
              }
            });

            $tabla.DataTable({
              ajax: {
                url: <?= json_encode(site_url('vehiculo/ajax_list')) ?>,
                error: function (xhr) {
                  // Sesion vencida: ir al login en vez de mostrar un error tecnico.
                  if (xhr.status === 401) {
                    window.location.href = urlLogin;
                    return;
                  }
                  $tabla.find('tbody').html(
                    '<tr><td colspan="7" class="text-center text-danger" role="alert">' +
                    'No se pudo cargar la lista de vehículos. Recargue la página para intentarlo de nuevo.</td></tr>'
                  );
                }
              },
              responsive: true,
              autoWidth: false,
              // Al volver desde el detalle se conservan la pagina, la busqueda y el orden.
              stateSave: true,
              stateDuration: 60 * 60,
              columnDefs: [
                { targets: -1, orderable: false, searchable: false, className: 'text-center align-middle', width: '50px', responsivePriority: 1 },
                { targets: 3, responsivePriority: 2 }
              ],
              language: {
                processing: 'Procesando...',
                loadingRecords: 'Cargando vehículos...',
                emptyTable: 'No hay vehículos registrados',
                zeroRecords: 'No se encontraron vehículos que coincidan con la búsqueda',
                search: 'Buscar',
                searchPlaceholder: 'Placa, marca, modelo...',
                lengthMenu: 'Mostrando _MENU_ registros por página',
                info: 'Mostrando _START_ a _END_ de _TOTAL_ vehículos',
                infoEmpty: 'No se encuentran registros',
                infoFiltered: '(filtrado de _MAX_ en total)',
                paginate: {
                  first: 'Primero',
                  last: 'Último',
                  next: 'Siguiente',
                  previous: 'Anterior'
                },
                aria: {
                  sortAscending: ': Activar para ordenar la columna de manera ascendente',
                  sortDescending: ': Activar para ordenar la columna de manera descendente'
                }
              }
            });
          });
        </script>
