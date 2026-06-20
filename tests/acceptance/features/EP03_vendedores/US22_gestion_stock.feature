@acceptance @EP03 @US22
Feature: US22 - Gestión de stock
  Como vendedor de postres, deseo limitar el stock disponible para evitar vender productos agotados.

  Business rule:
    El sistema actualiza automáticamente la disponibilidad según el stock registrado.

  @AT-US22-01 @happy_path
  Scenario: Descontar stock después de una compra confirmada
    Given que el producto P102 tiene un stock de 2 unidades
    When un cliente confirma la compra de 2 unidades
    Then el stock del producto P102 debe quedar en 0
    And el producto debe mostrarse como "Agotado"
    And no debe aceptar nuevas compras

  @AT-US22-02 @validation
  Scenario: Rechazar una cantidad mayor al stock disponible
    Given que el producto P102 tiene un stock de 1 unidad
    When un cliente intenta comprar 2 unidades
    Then el sistema no debe confirmar la compra
    And debe mostrar "Stock insuficiente"
    And el stock debe mantenerse en 1
