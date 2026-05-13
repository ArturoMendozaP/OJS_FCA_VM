<?php
namespace APP\plugins\themes\emprendedores;
use PKP\plugins\ThemePlugin;

class EmprendedoresThemePlugin extends ThemePlugin {
    public function init() {
        // Heredamos de Bootstrap 3 para que el CSS de Claude funcione
        $this->setParent('bootstrap3'); 
        $this->addStyle('custom-css', 'css/custom.css');
        $this->addScript('custom-js', 'js/custom.js');
    }
    public function getDisplayName() {
        return 'Sistema Editorial Emprendedores UNAM';
    }
    public function getDescription() {
        return 'Tema personalizado basado en Bootstrap 3 - Diseño Figma';
    }
}
