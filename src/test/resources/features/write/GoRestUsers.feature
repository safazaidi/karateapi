Feature: Create user via GoRest API

  Background:
    # URL de base et header d’authentification
    * url 'https://gorest.co.in/public/v2/users'
    * header Authorization = 'Bearer <YOUR_TOKEN>'
    * header Content-Type = 'application/json'

  # -----------------------------
  # Positive Scenario - Create user successfully
  # -----------------------------
  Scenario: Create user successfully
    Given request
    """
    {
      "name": "Zied Hannachi",
      "gender": "male",
      "email": "zied.hannachi+test1@example.com",
      "status": "active"
    }
    """
    When method post
    Then status 201
    And match response ==
    """
    {
      id: '#number',
      name: '#string',
      email: '#string',
      gender: '#string',
      status: '#string'
    }
    """
    And print 'Created user:', response

  # -----------------------------
  # Negative Scenario - Duplicate Email
  # -----------------------------
  Scenario: Fail to create user with existing email
    Given request
    """
    {
      "name": "Zied Hannachi",
      "gender": "male",
      "email": "zied.hannachi+test1@example.com",
      "status": "active"
    }
    """
    When method post
    Then status 422
    And match response[0].field == 'email'
    And match response[0].message == 'has already been taken'
    And print 'Response:', response

  # -----------------------------
  # Negative Scenario - Missing Required Field
  # -----------------------------
  Scenario: Fail to create user without name
    Given request
    """
    {
      "gender": "male",
      "email": "zied.hannachi+test2@example.com",
      "status": "active"
    }
    """
    When method post
    Then status 422
    And match response[0].field == 'name'
    And match response[0].message == "can't be blank"
    And print 'Response:', response

  # -----------------------------
  # Negative Scenario - Invalid Gender
  # -----------------------------
  Scenario: Fail to create user with invalid gender
    Given request
    """
    {
      "name": "Zied Hannachi",
      "gender": "unknown",
      "email": "zied.hannachi+test3@example.com",
      "status": "active"
    }
    """
    When method post
    Then status 422
    And match response[0].field == 'gender'
    And match response[0].message == "can't be blank"
    And print 'Response:', response

