@acceptance @EP02 @US12
Feature: US12 - Configuración de restricciones alimentarias
  Como usuario con restricciones alimentarias, deseo configurar mi condición para que la aplicación bloquee opciones peligrosas.

  Business rule:
    El usuario puede registrar sus restricciones y el sistema oculta automáticamente los productos incompatibles.

  @AT-US12-01 @happy_path
  Scenario: Guardar una restricción y ocultar productos incompatibles
    Given que el usuario U001 inició sesión
    And que no tiene restricciones registradas
    And que el producto P001 contiene lactosa
    And que el producto P002 está registrado como libre de lactosa
    When el usuario selecciona "Intolerancia a la lactosa"
    And guarda su perfil alimentario
    Then el sistema debe registrar la restricción
    And debe ocultar el producto P001 de las opciones compatibles
    And debe mantener visible el producto P002

  @AT-US12-02 @persistence
  Scenario: Conservar las restricciones después de una nueva sesión
    Given que el usuario U001 tiene registrada la restricción "Intolerancia a la lactosa"
    When el usuario cierra sesión
    And vuelve a iniciar sesión
    Then el sistema debe recuperar la restricción registrada
    And debe continuar excluyendo los productos incompatibles
