Feature: Find Pets
  Background:
    * url 'https://petstore.swagger.io'

  Scenario: Find Pet

    * call read('addPet.feature@add_successful_pet' )
    Given path '/v2/pet', pet_id
    When method get
    Then status 200
    And match response.id == pet_id