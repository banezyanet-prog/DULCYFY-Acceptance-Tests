@acceptance @EP02 @US18
Feature: US18 - Contacto directo con el vendedor
  Como usuario con restricciones alimentarias, deseo contactar al vendedor para resolver dudas sobre la manipulación del producto.

  Business rule:
    El sistema permite enviar consultas directas al vendedor desde la plataforma.

  @AT-US18-01 @happy_path
  Scenario: Enviar una consulta al vendedor
    Given que el usuario U005 inició sesión
    And que el producto P050 pertenece al vendedor V005
    When el usuario escribe "¿Utiliza utensilios separados para productos sin gluten?"
    And envía la consulta
    Then el sistema debe registrar el mensaje
    And debe asociarlo al usuario U005, al vendedor V005 y al producto P050
    And debe mostrar el estado "Enviado"

  @AT-US18-02 @validation
  Scenario: Impedir el envío de una consulta vacía
    Given que el usuario U005 abrió el formulario de contacto
    When intenta enviar el mensaje sin contenido
    Then el sistema no debe crear la consulta
    And debe mostrar "Escribe una consulta antes de enviar"
