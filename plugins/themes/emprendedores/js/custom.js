/**
 * Sistema Editorial Emprendedores UNAM
 * JavaScript personalizado
 */

(function($) {
  'use strict';
  
  $(document).ready(function() {
    console.log('Tema Emprendedores UNAM cargado');
    
    // Smooth scroll para enlaces internos
    $('a[href^="#"]').on('click', function(e) {
      var target = $(this).attr('href');
      if (target.length > 1 && $(target).length) {
        e.preventDefault();
        $('html, body').animate({
          scrollTop: $(target).offset().top - 100
        }, 500);
      }
    });
    
    // Botones de PDF - tracking de descargas
    $('.btn-pdf').on('click', function() {
      console.log('PDF descargado');
    });
  });
  
})(jQuery);
