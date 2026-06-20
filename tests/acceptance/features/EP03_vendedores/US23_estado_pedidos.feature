@acceptance @EP03 @US23
Feature: US23 - Actualización del estado de pedidos
  Como vendedor de postres, deseo marcar órdenes como En preparación o Listo para informar al cliente.

  Business rule:
    El cliente recibe una notificación cuando cambia el estado de su pedido.

  @AT-US23-01 @happy_path
  Scenario: Actualizar el pedido a Listo
    Given que el pedido O001 está en estado "En preparación"
    When el vendedor cambia el estado a "Listo"
    Then el sistema debe guardar el nuevo estado
    And debe notificar al cliente del pedido O001
    And la notificación debe indicar "Tu pedido está listo"

  @AT-US23-02 @business_rule
  Scenario: Impedir una transición de estado inválida
    Given que el pedido O001 está en estado "Entregado"
    When el vendedor intenta cambiarlo a "En preparación"
    Then el sistema debe rechazar la transición
    And debe mantener el estado "Entregado"
