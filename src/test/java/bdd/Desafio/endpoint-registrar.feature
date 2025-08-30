@featureRegistrar
Feature: CRUD de serverest usuario

  Background: Configuracion inicial
    * url 'https://serverest.dev'
    * def requests = read ('classpath:requests/request-pet.json')

  @test1
  Scenario Outline: Crear un usuario - POST
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].crear
    When method post
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    Examples:
      |caso|
      |0|
      |1|
      |2|