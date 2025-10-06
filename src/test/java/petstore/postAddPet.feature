Feature: Ejecutar Endpoint para crear una mascota en la tienda online PETSTORE

  Background:
    * def bodyPet = read('classpath:helpers/BodyAddPet.json')
    * def responseTimeRange = { min: 10, max: 15000 }
    * def dataGenerator = Java.type('helpers.DataGenerator')
    * set bodyPet.id = dataGenerator.getRandomValue()
    * set bodyPet.category.id = dataGenerator.getRandomValue()
    * set bodyPet.tags[0].id = dataGenerator.getRandomValue()

  Scenario: peticion Post para crear una mascota en la tienda online PETSTORE
    Given url url
    And path '/v2/pet'
    And request bodyPet.category.name = 'pruebaJduran'
    And request bodyPet.tags[0].name = "JduranTest"
    And request bodyPet
    When method post
    Then status 200
    And assert responseTime >= responseTimeRange.min && responseTime <= responseTimeRange.max
    * def response_petId = response.id
    * print '---el ID es---',response_petId
    * karate.set('petId', response_petId)

    * print '******************** RESPONSE STATUS ********************'
    * print 'Status Code:', responseStatus

    * print '****************** DYNAMIC VARIABLES *******************'
    * print 'Pet ID:', bodyPet.id
    * print 'Category ID:', bodyPet.category.id
    * print 'Tag ID:', bodyPet.tags[0].id
    * print 'Category Name:', bodyPet.category.name
    * print 'Tag Name:', bodyPet.tags[0].name

    * print '******************** JSON RESPONSE *********************'
    * print response

    * print '******************** RESPONSE TIME *********************'
    * print 'Response Time (ms):', responseTime
    * print 'Min Expected (ms):', responseTimeRange.min
    * print 'Max Expected (ms):', responseTimeRange.max
    * print '********************************************************'