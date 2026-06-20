@acceptance @Transversal_EP02_EP03 @HUNF04
Feature: HUNF04 - Accesibilidad y compatibilidad de interfaz
  Como usuario de DULCYFY, quiero utilizar las funciones esenciales desde móvil o escritorio y mediante teclado para completar mis tareas sin barreras.

  Business rule:
    Las vistas esenciales son responsivas, navegables por teclado y no presentan fallos críticos de accesibilidad.

  @AT-HUNF04-01 @responsive
  Scenario: Usar las vistas esenciales en móvil y escritorio
    Given que se prueban los tamaños de pantalla 360 por 800 y 1366 por 768
    When el usuario abre el catálogo, el detalle de producto y el formulario de restricciones
    Then no debe existir desplazamiento horizontal inesperado
    And los botones principales deben permanecer visibles y utilizables
    And el contenido no debe superponerse

  @AT-HUNF04-02 @accessibility
  Scenario: Completar el formulario usando teclado
    Given que el usuario navega únicamente con el teclado
    When completa y guarda el formulario de restricciones alimentarias
    Then todos los controles interactivos deben recibir foco visible
    And el orden del foco debe ser lógico
    And la auditoría automática no debe reportar violaciones críticas de accesibilidad
