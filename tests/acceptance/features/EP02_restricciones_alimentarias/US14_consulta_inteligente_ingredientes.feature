@acceptance @EP02 @US14
Feature: US14 - Consulta inteligente de ingredientes
  Como usuario con restricciones alimentarias, deseo consultar al asistente sobre un ingrediente para ganar confianza antes de ordenar.

  Business rule:
    El asistente responde si el ingrediente es compatible con las restricciones registradas por el usuario.

  @AT-US14-01 @happy_path
  Scenario: Consultar un ingrediente incompatible
    Given que el usuario U001 tiene registrada la restricción "Intolerancia a la lactosa"
    And que la base de conocimiento clasifica la leche en polvo como ingrediente con lactosa
    When el usuario consulta "Leche en polvo" al asistente
    Then el asistente debe indicar que el ingrediente no es compatible
    And debe explicar que la incompatibilidad se debe a la presencia de lactosa

  @AT-US14-02 @unknown_data
  Scenario: No declarar seguro un ingrediente desconocido
    Given que el ingrediente "Mezcla artesanal Z" no existe en la base de conocimiento
    When el usuario consulta "Mezcla artesanal Z"
    Then el asistente debe informar que no dispone de información suficiente
    And no debe clasificar el ingrediente como seguro
    And debe recomendar revisar la composición o consultar al vendedor
