<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión | Servicios</title>
    <link rel="apple-touch-icon" sizes="180x180" href="<?= base_url('assets/fav/apple-touch-icon.png') ?>">
    <link rel="icon" type="image/png" sizes="32x32" href="<?= base_url('assets/fav/favicon-32x32.png') ?>">
    <link rel="icon" type="image/png" sizes="16x16" href="<?= base_url('assets/fav/favicon-16x16.png') ?>">
    <link rel="manifest" href="<?= base_url('assets/fav/site.webmanifest.json') ?>">
    <link rel="mask-icon" href="<?= base_url('assets/fav/safari-pinned-tab.svg') ?>" color="#5bbad5">
    <link rel="shortcut icon" href="<?= base_url('assets/fav/favicon.ico') ?>">
    <meta name="msapplication-TileColor" content="#3498db">
    <meta name="msapplication-config" content="<?= base_url('assets/fav/browserconfig.xml') ?>">
    <meta name="theme-color" content="#ffffff">
    <link rel="stylesheet" href="<?= base_url('assets/fonts/google-sans/style.css') ?>">
    <link rel="stylesheet" href="<?= base_url('assets/plugins/fontawesome-free/css/all.min.css') ?>">
    <link rel="stylesheet" href="<?= base_url('assets/css/adminlte.min.css') ?>">
    <style>
        body.login-page {
            background: url('<?= base_url('assets/img/azul2.jpg') ?>') no-repeat center top fixed;
        }
        .login-box {
            width: 320px;
            margin: 0 auto;
        }
        .login-box .card,
        .login-box .login-card-body {
            border-radius: 8px;
        }
        .login-box h1 {
            font-weight: 600;
        }
    </style>
</head>
<body class="login-page">

<main class="login-box mt-4">
    <div class="card">
        <div class="card-body login-card-body text-center pb-2 elevation-3">
            <h1>Servicios</h1>
            <img src="<?= base_url('assets/img/gra.png') ?>" alt="Gobierno Regional de Arequipa">
            <h5 class="mt-2">Gestión Documentaria</h5>

            <form method="post" action="<?= site_url('login') ?>">
                <?= csrf_field() ?>
                <?php if (session()->getFlashdata('error')): ?>
                <div class="alert alert-danger mt-1" role="alert">
                    <b>ERROR</b> <?= esc(session()->getFlashdata('error')) ?>
                </div>
                <?php endif; ?>
                <div class="input-group mb-3 pt-2">
                    <input type="text" class="form-control form-control-sm" placeholder="Usuario" aria-label="Usuario"
                           name="username" autocomplete="username" autocapitalize="none" required autofocus>
                    <div class="input-group-append">
                        <div class="input-group-text"><span class="fas fa-user" aria-hidden="true"></span></div>
                    </div>
                </div>
                <div class="input-group mb-3">
                    <input type="password" class="form-control form-control-sm" placeholder="Contraseña" aria-label="Contraseña"
                           name="password" autocomplete="current-password" required>
                    <div class="input-group-append">
                        <div class="input-group-text"><span class="fas fa-lock" aria-hidden="true"></span></div>
                    </div>
                </div>
                <div class="py-2">
                    <button type="submit" class="btn btn-primary btn-sm btn-block">Ingresar</button>
                </div>
                <p class="py-2 mb-0"><small>Para soporte o para restablecer su contraseña comuníquese con su supervisor</small></p>
            </form>
        </div>
    </div>
</main>

</body>
</html>
