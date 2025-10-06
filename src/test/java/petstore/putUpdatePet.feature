Feature: Actualizar el nombre y status de una mascota

  Scenario: Llamar al feature que listo una mascota por su id de mascota y luego actualizar su nombre y status
    * def responseTimeRange = { min: 10, max: 15000 }
    * def bodyPet = call read('classpath:petstore/getSearchIdPet.feature')
    * def bodyRequestPet = karate.toJson(bodyPet.response)
    * print 'response:----------', bodyRequestPet
    * bodyRequestPet.name = 'UpdateJduran'
    * bodyRequestPet.status = 'sold'
    Given url url
    And path '/v2/pet/'
    And request bodyRequestPet
    When method put
    Then status 200
    And assert responseTime >= responseTimeRange.min && responseTime <= responseTimeRange.max

    * print '---RESPONSE BODY COMPLETO---', response

    * def petDataId =  response.id
    * def petDataStatus = response.status
    * print '---el idPet es---',petDataId
    * print '---el statusPet es---',petDataStatus
    * karate.set('petDataId', petDataId)
    * karate.set('petDataStatus', petDataStatus)

    * print '******************** RESPONSE STATUS ********************'
    * print 'Status Code:', responseStatus
    * print '******************** RESPONSE TIME *********************'
    * print 'Response Time (ms):', responseTime
    * print 'Min Expected (ms):', responseTimeRange.min
    * print 'Max Expected (ms):', responseTimeRange.max
    * print '********************************************************'
