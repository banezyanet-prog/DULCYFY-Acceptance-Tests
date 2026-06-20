@acceptance @EP03 @US29
Feature: US29 - Actualización masiva de precios
  Como vendedor de postres, deseo actualizar precios u ofertas de varios productos a la vez para ahorrar tiempo.

  Business rule:
    El sistema permite seleccionar múltiples productos y aplicar cambios simultáneamente.

  @AT-US29-01 @happy_path
  Scenario: Actualizar el precio de varios productos
    Given que el vendedor V001 seleccionó los productos P201, P202 y P203
    When aplica un incremento de 10 por ciento
    And confirma la operación
    Then el sistema debe actualizar los tres precios
    And debe mostrar un resumen de productos modificados

  @AT-US29-02 @atomicity
  Scenario: No aplicar una actualización con un precio inválido
    Given que el vendedor seleccionó tres productos
    When intenta establecer el precio en -5 soles
    Then el sistema debe rechazar la operación completa
    And ningún precio debe modificarse
    And debe mostrar "El precio debe ser mayor que cero"
