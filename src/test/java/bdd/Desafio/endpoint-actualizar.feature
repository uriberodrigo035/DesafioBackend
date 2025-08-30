@featureActualizar
Feature: CRUD de serverest usuario

  Background: Configuracion inicial
    * url 'https://serverest.dev'
    * def requests = read ('classpath:requests/request-pet.json')

  Scenario Outline: Crear un usuario - POST
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].crear
    When method post
    Then assert responseStatus >= 200 && responseStatus <= 299
    * karate.set('idasignada', response._id)
    * if (caso == 2) karate.set('idasignada','falso')

    #PUT
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].actualizar
    When method put
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax

    Examples:
      |caso|
      |0|
      |1|
      |3|
