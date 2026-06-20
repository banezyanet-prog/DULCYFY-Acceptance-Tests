@acceptance @EP03 @US30
Feature: US30 - Gestión de reseñas
  Como vendedor de postres, deseo gestionar las reseñas de mis clientes para mejorar mi reputación y calidad.

  Business rule:
    El sistema permite visualizar, responder y analizar comentarios de los clientes sin modificar su contenido.

  @AT-US30-01 @happy_path
  Scenario: Responder una reseña
    Given que el producto P204 tiene una reseña publicada por un cliente
    And que el vendedor propietario inició sesión
    When el vendedor publica una respuesta
    Then el sistema debe mostrar la respuesta debajo de la reseña
    And debe identificarla como respuesta del vendedor

  @AT-US30-02 @integrity
  Scenario: Impedir que el vendedor edite una reseña del cliente
    Given que existe una reseña publicada por un cliente
    When el vendedor intenta modificar el texto original
    Then el sistema debe denegar la modificación
    And debe ofrecer únicamente las opciones de responder o reportar
