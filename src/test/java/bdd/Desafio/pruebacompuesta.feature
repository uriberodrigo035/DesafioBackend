@featureTest1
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


    #PUT
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].actualizar
    When method put
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax

    #GET-ID
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    When method get
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * print 'Este es el usuario:', response


    #DELETE
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    When method delete
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * match response.message == "Registro excluído com sucesso" || response.message == " Nenhum registro excluído"

    #GET
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    When method get
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * print 'listado de usuarios:', response

    Examples:
    |caso|
    |0|
    |1|
