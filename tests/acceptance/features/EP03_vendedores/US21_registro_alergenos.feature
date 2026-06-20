@acceptance @EP03 @US21
Feature: US21 - Registro de alérgenos en productos
  Como vendedor de postres, deseo registrar alérgenos en mis productos para informar automáticamente al cliente.

  Business rule:
    El sistema permite agregar y visualizar alérgenos asociados a cada producto.

  @AT-US21-01 @happy_path
  Scenario: Registrar alérgenos en un producto
    Given que el vendedor V001 inició sesión
    And que está editando el producto P101
    When selecciona los alérgenos "Leche" y "Huevo"
    And guarda el producto
    Then el sistema debe asociar ambos alérgenos al producto P101
    And los clientes deben visualizarlos en el detalle del producto

  @AT-US21-02 @validation
  Scenario: Evitar alérgenos duplicados
    Given que el producto P101 ya tiene registrado el alérgeno "Leche"
    When el vendedor intenta agregar nuevamente "Leche"
    Then el sistema debe conservar un solo registro del alérgeno
    And debe informar que el alérgeno ya estaba asociado
