@acceptance @EP03 @US26
Feature: US26 - Gestión de datos de entrega
  Como vendedor de postres, deseo acceder a la dirección y contacto del cliente para coordinar la entrega.

  Business rule:
    El sistema muestra la información de entrega asociada a cada pedido únicamente al vendedor correspondiente.

  @AT-US26-01 @happy_path
  Scenario: Visualizar los datos de entrega de un pedido propio
    Given que el pedido O010 pertenece al vendedor V001
    And que el vendedor V001 inició sesión
    When abre el detalle del pedido O010
    Then el sistema debe mostrar la dirección y el teléfono asociados al pedido
    And no debe mostrar datos médicos del cliente

  @AT-US26-02 @authorization
  Scenario: Impedir acceso a pedidos de otro vendedor
    Given que el pedido O010 pertenece al vendedor V001
    And que el vendedor V002 inició sesión
    When el vendedor V002 intenta abrir el pedido O010
    Then el sistema debe denegar el acceso
    And no debe revelar la dirección ni el teléfono del cliente
