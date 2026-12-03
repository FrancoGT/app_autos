<?php

namespace App\Filters;

use App\Models\UsuarioModel;
use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

/**
 * Reemplaza a Usuario_model::sigue_logeado() de la version CI3:
 * exige una sesion abierta de un usuario que siga activo.
 */
class AuthFilter implements FilterInterface
{
    public function before(RequestInterface $request, $arguments = null)
    {
        $id   = session()->get('user_id');
        $user = $id ? model(UsuarioModel::class)->find($id) : null;

        if (! $user || (int) $user->estado_usuario !== 1) {
            session()->destroy();

            // Las llamadas AJAX (DataTables) reciben 401 para que la pagina
            // lleve al login en vez de recibir el HTML del login como si fueran datos.
            if ($request instanceof \CodeIgniter\HTTP\IncomingRequest && $request->isAJAX()) {
                return service('response')->setStatusCode(401)->setJSON(['error' => 'Sesión expirada']);
            }

            return redirect()->to('/login');
        }
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        $response->setHeader('Cache-Control', 'no-store, private');
    }
}
