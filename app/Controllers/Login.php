<?php

namespace App\Controllers;

use App\Models\UsuarioModel;

class Login extends BaseController
{
    public function index()
    {
        if (session()->get('user_id')) {
            return redirect()->to('/vehiculo');
        }

        return view('login/vista_login');
    }

    public function login()
    {
        $reglas = [
            'username' => ['label' => 'Usuario', 'rules' => 'required'],
            'password' => ['label' => 'Contraseña', 'rules' => 'required'],
        ];
        if (! $this->validate($reglas)) {
            return redirect()->to('/login')->with('error', 'Ingrese su usuario y contraseña.');
        }

        $user = model(UsuarioModel::class)->verificarCredenciales(
            trim((string) $this->request->getPost('username')),
            (string) $this->request->getPost('password'),
        );
        if (! $user) {
            return redirect()->to('/login')->with('error', 'Usuario y/o contraseña incorrectos o el usuario está inactivo.');
        }

        session()->regenerate(true);
        session()->set([
            'user_id'           => (int) $user->id,
            'user_name'         => $user->username,
            'nombres_apellidos' => $user->nombres_apellidos,
        ]);

        return redirect()->to('/vehiculo');
    }
}
