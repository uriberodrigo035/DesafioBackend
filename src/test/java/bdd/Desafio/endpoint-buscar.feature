@featureBuscar
Feature: CRUD de serverest usuario

  Background: Configuracion inicial
    * url 'https://serverest.dev'
    * def requests = read ('classpath:requests/request-pet.json')

  Scenario Outline: Crear un usuario - POST
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].crear
    When method post
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * karate.set('idasignada', response._id)

    #GET-ID
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    When method get
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * print 'Este es el usuario:', response

    Examples:
      |caso|
      |0|
      |1|
      |2|
