<?php

namespace App\Models;

use CodeIgniter\Model;

/**
 * Tabla users. Reune lo que en CI3 hacian Admin y Usuario_model.
 */
class UsuarioModel extends Model
{
    protected $table         = 'users';
    protected $returnType    = 'object';
    protected $allowedFields = ['password', 'estado_usuario'];
    protected $useTimestamps = true;

    /**
     * Devuelve el usuario activo si la clave es correcta, o null.
     *
     * La version CI3 guardaba las claves en MD5. Si la clave guardada sigue en
     * MD5 y coincide, se reemplaza por un hash password_hash() en ese momento,
     * asi cada usuario migra al iniciar sesion sin cambiar su clave.
     */
    public function verificarCredenciales(string $username, string $password): ?object
    {
        $user = $this->where('username', $username)->where('estado_usuario', 1)->first();
        if (! $user) {
            return null;
        }

        $guardada = (string) $user->password;
        if (preg_match('/^[a-f0-9]{32}$/i', $guardada)) {
            if (! hash_equals(strtolower($guardada), md5($password))) {
                return null;
            }
            $this->update($user->id, ['password' => password_hash($password, PASSWORD_DEFAULT)]);

            return $user;
        }

        if (! password_verify($password, $guardada)) {
            return null;
        }
        if (password_needs_rehash($guardada, PASSWORD_DEFAULT)) {
            $this->update($user->id, ['password' => password_hash($password, PASSWORD_DEFAULT)]);
        }

        return $user;
    }
}
