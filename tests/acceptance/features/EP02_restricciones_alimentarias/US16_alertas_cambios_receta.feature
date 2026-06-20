@acceptance @EP02 @US16
Feature: US16 - Alertas por cambios de receta
  Como usuario con restricciones alimentarias, deseo recibir una alerta si un postre seguro cambia su receta.

  Business rule:
    El sistema notifica al usuario cuando se modifican ingredientes de un producto guardado o recomendado.

  @AT-US16-01 @happy_path
  Scenario: Notificar un cambio de receta relevante
    Given que el usuario U001 guardó el producto P030 como favorito
    And que la receta original de P030 no contenía leche
    When el vendedor agrega leche a la receta de P030
    Then el sistema debe registrar el cambio de ingredientes
    And debe notificar al usuario U001
    And la notificación debe indicar que el producto puede dejar de ser compatible

  @AT-US16-02 @no_change
  Scenario: No duplicar alertas cuando la receta no cambió
    Given que el producto P030 no presenta cambios desde la última revisión
    When el sistema ejecuta la verificación de recetas
    Then no debe generar una nueva alerta para el usuario
