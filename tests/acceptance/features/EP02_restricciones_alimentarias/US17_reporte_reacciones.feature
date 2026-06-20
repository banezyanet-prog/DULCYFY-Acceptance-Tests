@acceptance @EP02 @US17
Feature: US17 - Reporte de reacciones o malestares
  Como usuario con restricciones alimentarias, deseo reportar malestares para evitar futuras recomendaciones similares.

  Business rule:
    El usuario puede registrar incidentes y el sistema ajusta futuras recomendaciones.

  @AT-US17-01 @happy_path
  Scenario: Registrar un malestar y ajustar recomendaciones
    Given que el usuario U004 consumió el producto P040
    When registra un malestar asociado al ingrediente "Sorbitol"
    And envía el reporte
    Then el sistema debe guardar el incidente
    And debe excluir o advertir productos con sorbitol en futuras recomendaciones
    And debe mostrar una confirmación del registro

  @AT-US17-02 @validation
  Scenario: Rechazar un reporte sin datos mínimos
    Given que el usuario U004 abrió el formulario de reporte
    When intenta enviarlo sin seleccionar producto ni describir el malestar
    Then el sistema no debe guardar el reporte
    And debe indicar los campos obligatorios
