@featureListar
Feature: CRUD de serverest usuario

  Background: Configuracion inicial
    * url 'https://serverest.dev'
    * def requests = read ('classpath:requests/request-pet.json')

  @test5
  Scenario: Consulta de listado usuario - GET
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    * print 'listado de usuarios:', response

