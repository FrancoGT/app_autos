<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;

/**
 * Autorizacion a nivel de objeto para vehiculos (evita IDOR / BOLA).
 *
 * - users.acceso_total_vehiculos: 1 = puede consultar toda la flota activa.
 * - usuario_vehiculos: vehiculos asignados a usuarios sin acceso total.
 *
 * Los usuarios que ya existen reciben acceso total para no cambiar lo que
 * ven hoy; los usuarios nuevos empiezan sin acceso (valor por defecto 0).
 * Es idempotente: una base creada con esquema_db.sql ya trae estos cambios.
 */
class PermisosVehiculos extends Migration
{
    public function up()
    {
        if (! $this->db->fieldExists('acceso_total_vehiculos', 'users')) {
            $this->forge->addColumn('users', [
                'acceso_total_vehiculos' => [
                    'type'       => 'TINYINT',
                    'constraint' => 1,
                    'unsigned'   => true,
                    'null'       => false,
                    'default'    => 0,
                    'after'      => 'estado_usuario',
                ],
            ]);
            $this->db->table('users')->update(['acceso_total_vehiculos' => 1]);
        }

        if (! $this->db->tableExists('usuario_vehiculos')) {
            $this->forge->addField([
                'id'          => ['type' => 'BIGINT', 'unsigned' => true, 'auto_increment' => true],
                'user_id'     => ['type' => 'BIGINT', 'unsigned' => true],
                'vehiculo_id' => ['type' => 'BIGINT', 'unsigned' => true],
                'created_at'  => ['type' => 'TIMESTAMP', 'null' => true],
            ]);
            $this->forge->addPrimaryKey('id');
            $this->forge->addUniqueKey(['user_id', 'vehiculo_id'], 'usuario_vehiculos_unique');
            $this->forge->addKey('vehiculo_id');
            $this->forge->addForeignKey('user_id', 'users', 'id', '', 'CASCADE', 'usuario_vehiculos_user_id_foreign');
            $this->forge->addForeignKey('vehiculo_id', 'vehiculos', 'id', '', 'CASCADE', 'usuario_vehiculos_vehiculo_id_foreign');
            $this->forge->createTable('usuario_vehiculos', false, [
                'ENGINE'  => 'InnoDB',
                'CHARSET' => 'utf8mb4',
                'COLLATE' => 'utf8mb4_unicode_ci',
            ]);
        }
    }

    public function down()
    {
        $this->forge->dropTable('usuario_vehiculos', true);
        if ($this->db->fieldExists('acceso_total_vehiculos', 'users')) {
            $this->forge->dropColumn('users', 'acceso_total_vehiculos');
        }
    }
}
