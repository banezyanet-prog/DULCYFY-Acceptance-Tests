@acceptance @EP02 @US13
Feature: US13 - Bloqueo de ingredientes
  Como usuario con restricciones alimentarias, deseo marcar ingredientes específicos para recibir alertas críticas.

  Business rule:
    El sistema permite seleccionar ingredientes restringidos y excluye los productos que los incluyan.

  @AT-US13-01 @happy_path
  Scenario: Bloquear un ingrediente específico
    Given que el usuario U002 inició sesión
    And que el producto P010 contiene "Maní"
    When el usuario agrega "Maní" a su lista de ingredientes bloqueados
    Then el sistema debe guardar el ingrediente bloqueado
    And debe excluir el producto P010 de los resultados compatibles
    And debe mostrar una alerta cuando el usuario abra el detalle del producto P010

  @AT-US13-02 @update
  Scenario: Quitar un ingrediente de la lista de bloqueo
    Given que el usuario U002 tiene bloqueado el ingrediente "Maní"
    When el usuario elimina "Maní" de su lista de ingredientes bloqueados
    Then el sistema debe actualizar el perfil
    And los productos con maní deben volver a evaluarse con las demás restricciones del usuario
