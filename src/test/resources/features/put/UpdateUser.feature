Feature: Update GoRest user via PUT

  Background:
    * url 'https://gorest.co.in/public/v2/users'
    * header Authorization = 'Bearer <YOUR_TOKEN>'
    * header Content-Type = 'application/json'

  Scenario: Update user name and status
    # Remplace userId par l'ID de l'utilisateur à mettre à jour
    * def userId = 1234
    Given url 'https://gorest.co.in/public/v2/users/' + userId
    And request
    """
    {
      "name": "Zied Updated",
      "status": "inactive"
    }
    """
    When method put
    Then status 200
    And match response.name == 'Zied Updated'
    And match response.status == 'inactive'
    And print 'Updated user:', response
