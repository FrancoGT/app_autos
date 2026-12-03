/*
 * Mejoras de interaccion de las pantallas de vehiculos.
 *
 * 1. Carrusel de fotos: los botones 1..N eran anclas (#slide-N). Al pulsarlas el
 *    navegador desplazaba toda la pagina hasta la foto (el "salto brusco") y
 *    llenaba el historial, de modo que "Atras" recorria fotos. Ahora solo se
 *    desplaza el carrusel, con suavidad, y el boton de la foto visible queda marcado.
 *    Sin JavaScript las anclas siguen funcionando como antes.
 * 2. Paneles colapsables (.collapse-link): se pueden usar con teclado y anuncian
 *    si estan abiertos o cerrados.
 */
(function () {
    'use strict';

    var reducirMovimiento = window.matchMedia &&
        window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    function iniciarCarrusel(slider) {
        var pista = slider.querySelector('.slides');
        var fotos = pista ? pista.children : [];
        var botones = slider.querySelectorAll(':scope > a[href^="#slide-"]');
        if (!pista || fotos.length < 2 || slider.dataset.listo) {
            return;
        }
        slider.dataset.listo = '1';

        function paso() {
            return fotos[1].offsetLeft - fotos[0].offsetLeft;
        }

        function ir(indice) {
            indice = Math.max(0, Math.min(fotos.length - 1, indice));
            destino = indice;
            marcar(indice); // respuesta inmediata, sin esperar a que termine la animacion
            pista.scrollTo({ left: indice * paso(), behavior: reducirMovimiento ? 'auto' : 'smooth' });
        }

        var destino = null;

        function actual() {
            if (destino !== null) {
                return destino;
            }
            // paso() es 0 mientras el carrusel esta oculto (modal aun cerrado).
            return paso() > 0 ? Math.round(pista.scrollLeft / paso()) : 0;
        }

        function marcar(indice) {
            if (indice === undefined) {
                indice = actual();
            }
            for (var i = 0; i < botones.length; i++) {
                var activo = i === indice;
                botones[i].classList.toggle('active', activo);
                if (activo) {
                    botones[i].setAttribute('aria-current', 'true');
                } else {
                    botones[i].removeAttribute('aria-current');
                }
            }
        }

        for (var i = 0; i < botones.length; i++) {
            botones[i].addEventListener('click', (function (indice) {
                return function (e) {
                    e.preventDefault();
                    ir(indice);
                };
            })(i));
        }

        // Flechas del teclado cuando el foco esta en el carrusel o en sus botones.
        slider.addEventListener('keydown', function (e) {
            if (e.key === 'ArrowRight' || e.key === 'ArrowLeft') {
                e.preventDefault();
                ir(actual() + (e.key === 'ArrowRight' ? 1 : -1));
            }
        });

        // Mantener marcado el boton de la foto visible (tambien al deslizar con el dedo).
        var pendiente = false;
        pista.addEventListener('scroll', function () {
            if (!pendiente) {
                pendiente = true;
                window.requestAnimationFrame(function () {
                    pendiente = false;
                    // Llego al destino pedido o el usuario esta deslizando: usar la posicion real.
                    if (destino === null || Math.abs(pista.scrollLeft - destino * paso()) < 2) {
                        destino = null;
                    }
                    if (destino === null) {
                        marcar();
                    }
                });
            }
        }, { passive: true });

        // Si el usuario desliza a mano, manda la posicion real y no el ultimo destino pedido.
        ['pointerdown', 'touchstart', 'wheel'].forEach(function (evento) {
            pista.addEventListener(evento, function () { destino = null; }, { passive: true });
        });
        pista.addEventListener('scrollend', function () {
            destino = null;
            marcar();
        });

        marcar();
    }

    function iniciarPaneles() {
        var enlaces = document.querySelectorAll('.collapse-link');
        for (var i = 0; i < enlaces.length; i++) {
            enlaces[i].addEventListener('keydown', function (e) {
                if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    this.click();
                }
            });
            enlaces[i].addEventListener('click', function () {
                var abierto = this.getAttribute('aria-expanded') !== 'false';
                this.setAttribute('aria-expanded', abierto ? 'false' : 'true');
            });
        }
    }

    function iniciarCarruseles(raiz) {
        var sliders = (raiz || document).querySelectorAll('[data-slider]');
        for (var i = 0; i < sliders.length; i++) {
            iniciarCarrusel(sliders[i]);
        }
    }

    // Para contenido cargado despues (p. ej. el modal de detalle).
    window.VehiculosUI = { iniciarCarruseles: iniciarCarruseles };

    document.addEventListener('DOMContentLoaded', function () {
        iniciarCarruseles(document);
        iniciarPaneles();
    });
})();
