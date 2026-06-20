@acceptance @EP03 @US27
Feature: US27 - Configuración de horario de atención
  Como vendedor de postres, deseo definir mis horas de atención para evitar pedidos fuera de tiempo.

  Business rule:
    El sistema restringe pedidos fuera del horario configurado.

  @AT-US27-01 @happy_path
  Scenario: Aceptar un pedido dentro del horario
    Given que el vendedor V001 atiende de 09:00 a 18:00
    And que la hora actual es 15:00
    When un cliente intenta confirmar un pedido
    Then el sistema debe permitir continuar con la compra

  @AT-US27-02 @business_rule
  Scenario: Bloquear un pedido fuera del horario
    Given que el vendedor V001 atiende de 09:00 a 18:00
    And que la hora actual es 20:00
    When un cliente intenta confirmar un pedido
    Then el sistema debe bloquear la confirmación
    And debe mostrar el horario de atención del vendedor
