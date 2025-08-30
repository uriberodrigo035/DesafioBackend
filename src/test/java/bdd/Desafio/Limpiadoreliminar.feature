

Feature: Eliminar todos los correos de prueba

  Background: Configuracion inicial
    * url 'https://serverest.dev'

  Scenario: Eliminar todos los correos de prueba
    #DELETE
    Given path '/usuarios/' + id
    And header Content-Type = 'application/json'
    When method delete
    Then assert responseStatus >= 200 && responseStatus <= 299