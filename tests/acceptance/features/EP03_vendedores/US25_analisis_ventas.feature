@acceptance @EP03 @US25
Feature: US25 - Análisis de ventas
  Como vendedor de postres, deseo ver analíticas de mis postres más vendidos para ajustar mi producción.

  Business rule:
    El sistema muestra reportes de ventas y productos con mayor demanda.

  @AT-US25-01 @happy_path
  Scenario: Mostrar productos más vendidos en un periodo
    Given que el vendedor V001 tiene ventas registradas en junio de 2026
    When selecciona el periodo del 1 al 30 de junio de 2026
    Then el sistema debe mostrar la cantidad vendida y el ingreso por producto
    And debe ordenar los productos de mayor a menor cantidad vendida
    And debe identificar el producto con mayor demanda

  @AT-US25-02 @empty_state
  Scenario: Mostrar estado vacío cuando no existen ventas
    Given que el vendedor V001 no tiene ventas en mayo de 2026
    When consulta ese periodo
    Then el sistema debe mostrar "No hay ventas registradas para el periodo seleccionado"
    And no debe mostrar valores inventados
