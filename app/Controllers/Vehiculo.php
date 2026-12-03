<?php

namespace App\Controllers;

use App\Models\VehiculoModel;
use DateTime;

class Vehiculo extends BaseController
{
    /** Usuario autenticado. El filtro "auth" ya garantizo que existe y está activo. */
    private function usuarioId(): int
    {
        return (int) session()->get('user_id');
    }

    private function pagina(string $vista, string $titulo, array $data = []): string
    {
        return view('template/header', ['titulo' => $titulo])
            . view('template/sidebar1')
            . view($vista, $data)
            . view('template/footer');
    }

    /**
     * Fotos del vehiculo: public/assets/images/autos/{PLACA}_1.jpg, _2.jpg, ...
     * Si no hay ninguna se devuelve una lista vacia y la vista muestra "sin imagen".
     */
    private function fotos(string $placa): array
    {
        $placa = preg_replace('/[^A-Za-z0-9-]/', '', $placa);
        if ($placa === '') {
            return [];
        }

        $fotos = [];
        for ($i = 1; is_file(FCPATH . "assets/images/autos/{$placa}_{$i}.jpg"); $i++) {
            $fotos[] = base_url("assets/images/autos/{$placa}_{$i}.jpg");
        }

        return $fotos;
    }

    public function index()
    {
        return $this->pagina('vehiculo/info_vehiculos', 'Vehículos');
    }

    /** Datos del listado en el formato que espera DataTables. */
    public function ajaxList()
    {
        $lista = model(VehiculoModel::class)->listado($this->usuarioId());
        $data  = [];

        foreach ($lista as $item) {
            $accion = 'Ver detalles del vehículo ' . $item->placa;
            $data[] = [
                esc($item->nombre_tipo_vehiculo),
                esc($item->nombre_marca_vehiculo),
                esc($item->nombre_modelo_vehiculo),
                esc($item->placa),
                esc($item->anio),
                esc($item->nombre_estado_vehiculo),
                '<button type="button" class="btn btn-sm btn-success m-0" data-vehiculo="' . (int) $item->id . '" title="' . esc($accion, 'attr') . '" aria-label="' . esc($accion, 'attr') . '" aria-haspopup="dialog"><i class="fa fa-book" aria-hidden="true"></i></button>',
            ];
        }

        return $this->response->setJSON([
            'recordsTotal'    => count($lista),
            'recordsFiltered' => count($lista),
            'data'            => $data,
        ]);
    }

    /**
     * Detalle de un vehiculo para el modal del listado.
     * El ID llega por POST (con token CSRF), asi no queda en la URL, el historial,
     * los favoritos ni los logs de acceso. La proteccion real es la autorizacion
     * de VehiculoModel::detalleAutorizado(); ocultar el ID no reemplaza ese control.
     */
    public function detalle()
    {
        // Token CSRF nuevo (se regenera en cada POST) para la siguiente peticion de la pagina.
        $this->response->setHeader('X-CSRF-TOKEN', csrf_hash());

        $id      = filter_var($this->request->getPost('vehiculo'), FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $userId  = $this->usuarioId();
        $detalle = $id ? model(VehiculoModel::class)->detalleAutorizado($id, $userId) : null;

        if ($detalle === null) {
            // Misma respuesta para "no existe" y "no autorizado": no se revela qué IDs existen.
            log_message('warning', 'Acceso a vehiculo {vehiculo} denegado o inexistente para usuario {usuario} desde {ip}', [
                'vehiculo' => $id === false ? 'invalido' : $id,
                'usuario'  => $userId,
                'ip'       => $this->request->getIPAddress(),
            ]);

            return $this->response->setStatusCode(404)->setJSON(['error' => 'No se encontró el vehículo solicitado.']);
        }

        $vehiculo = $detalle['vehiculo'];
        $info     = [
            'placa'                    => $vehiculo->placa,
            'modelo'                   => $vehiculo->nombre_modelo_vehiculo,
            'anio'                     => $vehiculo->anio,
            'marca'                    => $vehiculo->nombre_marca_vehiculo,
            'soat'                     => 'No tiene SOAT',
            'cambio_aceite'            => 'No aplica',
            'tipo_combustible'         => 'No aplica',
            'cantidad_combustible_mes' => 'No aplica',
            'revisiones'               => $detalle['revisiones'],
            'mantenimientos'           => $detalle['mantenimientos'],
            'fotos'                    => $this->fotos($vehiculo->placa),
        ];

        $otros = $detalle['otros'];
        if ($otros) {
            $fecha                            = DateTime::createFromFormat('Y-m-d', (string) $otros->vencimiento_soat);
            $info['soat']                     = $otros->estado_soat . ($fecha ? ' (' . $fecha->format('d-m-Y') . ')' : '');
            $info['cambio_aceite']            = $otros->cambio_aceite;
            $info['tipo_combustible']         = $otros->tipo_combustible;
            $info['cantidad_combustible_mes'] = $otros->cantidad_combustible_mes;
        }

        return $this->response
            ->setHeader('Cache-Control', 'no-store, private')
            ->setBody(view('vehiculo/detalle_vehiculo', $info));
    }
}
