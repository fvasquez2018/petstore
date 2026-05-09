Feature: Find Pets
  Background:
    * url 'https://petstore.swagger.io'

  Scenario: Update Pet


    * call read('addPet.feature@add_successful_pet' )

    * def update_pet_request =
      """
      {
        "id" : #(pet_id),
        "name": "doggie mod",
        "status": "sold"
      }
      """
    Given path '/v2/pet'
    And request update_pet_request
    When method put
    Then status 200

