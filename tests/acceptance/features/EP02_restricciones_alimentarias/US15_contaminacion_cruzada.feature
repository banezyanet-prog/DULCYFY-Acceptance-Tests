@acceptance @EP02 @US15
Feature: US15 - Información sobre contaminación cruzada
  Como usuario con restricciones alimentarias, deseo saber si el taller maneja harinas para evitar riesgos de contaminación cruzada.

  Business rule:
    El sistema muestra la información de riesgo de contaminación cruzada proporcionada por el vendedor.

  @AT-US15-01 @happy_path
  Scenario: Mostrar riesgo de contaminación cruzada informado por el vendedor
    Given que el vendedor V001 declaró que su taller manipula harina de trigo
    And que el usuario U003 tiene registrada la condición "Celiaquía"
    When el usuario abre el producto P020 del vendedor V001
    Then el sistema debe mostrar una advertencia de posible contaminación cruzada
    And debe indicar que el taller manipula harina de trigo

  @AT-US15-02 @missing_information
  Scenario: Advertir cuando el vendedor no proporcionó información
    Given que el vendedor V002 no registró información sobre contaminación cruzada
    When el usuario abre un producto del vendedor V002
    Then el sistema debe mostrar "Información de contaminación cruzada no proporcionada"
    And no debe presentar el producto como libre de riesgo
