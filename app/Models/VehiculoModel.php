<?php

namespace App\Models;

use CodeIgniter\Database\BaseBuilder;
use CodeIgniter\Model;

/**
 * Vehiculos con autorizacion a nivel de objeto (OWASP API1:2023 BOLA / IDOR).
 *
 * Toda lectura pasa por visiblesPara(): un usuario solo obtiene vehiculos
 * activos (status = 1) y, si no tiene acceso total a la flota, solo los que
 * tiene asignados en usuario_vehiculos. El listado y el detalle usan la misma
 * regla, asi que cambiar el ID en la URL no da acceso a nada que el usuario
 * no pueda ver ya en su listado.
 */
class VehiculoModel extends Model
{
    protected $table      = 'vehiculos';
    protected $returnType = 'object';

    /**
     * Consulta base de los vehiculos que el usuario puede ver, con los nombres
     * de tipo, marca, modelo y estado. Los permisos se leen de la base en cada
     * peticion, por lo que retirar un acceso surte efecto de inmediato.
     */
    private function visiblesPara(int $userId): BaseBuilder
    {
        $builder = $this->db->table('vehiculos AS v')
            ->select('v.id, tv.nombre_tipo_vehiculo, mv.nombre_marca_vehiculo, modv.nombre_modelo_vehiculo, v.placa, v.anio, ev.nombre_estado_vehiculo')
            ->join('tipo_vehiculos AS tv', 'v.tipo_id = tv.id')
            ->join('marca_vehiculos AS mv', 'v.marca_id = mv.id')
            ->join('modelo_vehiculos AS modv', 'v.modelo_id = modv.id')
            ->join('estado_vehiculos AS ev', 'v.estado_id = ev.id')
            ->where('v.status', 1);

        $usuario = $this->db->table('users')
            ->select('acceso_total_vehiculos')
            ->where('id', $userId)
            ->where('estado_usuario', 1)
            ->get()->getRow();

        if (! $usuario) {
            // Usuario inexistente o inactivo: ningun vehiculo.
            return $builder->where('1 = 0', null, false);
        }

        if ((int) $usuario->acceso_total_vehiculos !== 1) {
            $builder->join('usuario_vehiculos AS uv', 'uv.vehiculo_id = v.id')
                ->where('uv.user_id', $userId);
        }

        return $builder;
    }

    /** Vehiculos visibles para el usuario (listado de DataTables). */
    public function listado(int $userId): array
    {
        return $this->visiblesPara($userId)->orderBy('v.id')->get()->getResult();
    }

    /**
     * Detalle completo de un vehiculo, solo si el usuario puede verlo.
     * Devuelve null tanto si no existe como si no esta autorizado, para no
     * revelar que IDs existen.
     *
     * @return array{vehiculo: object, otros: ?object, revisiones: list<object>, mantenimientos: list<object>}|null
     */
    public function detalleAutorizado(int $vehiculoId, int $userId): ?array
    {
        $vehiculo = $this->visiblesPara($userId)->where('v.id', $vehiculoId)->get()->getRow();
        if (! $vehiculo) {
            return null;
        }

        $id = (int) $vehiculo->id;

        return [
            'vehiculo'       => $vehiculo,
            'otros'          => $this->otrosDetalles($id),
            'revisiones'     => $this->revisionesTecnicas($id),
            'mantenimientos' => $this->mantenimientos($id),
        ];
    }

    // Los datos relacionados son privados: solo se leen despues de autorizar el vehiculo.

    /** SOAT, aceite y combustible (tabla otros_detalles). */
    private function otrosDetalles(int $id): ?object
    {
        return $this->db->table('otros_detalles')->where('vehiculo_id', $id)->orderBy('id', 'DESC')->get()->getRow();
    }

    private function revisionesTecnicas(int $id): array
    {
        return $this->db->table('revision_tecnica_detalles AS rtd')
            ->select('rt.estado_revision, rtd.fecha_revision')
            ->join('revision_tecnicas AS rt', 'rtd.revision_tecnica_id = rt.id')
            ->where('rtd.vehiculo_id', $id)
            ->orderBy('rtd.fecha_revision', 'DESC')
            ->get()->getResult();
    }

    private function mantenimientos(int $id): array
    {
        return $this->db->table('mantenimiento_detalles AS md')
            ->select('m.tipo_mantenimiento, md.periodo')
            ->join('mantenimientos AS m', 'md.mantenimiento_id = m.id')
            ->where('md.vehiculo_id', $id)
            ->orderBy('md.id')
            ->get()->getResult();
    }
}
