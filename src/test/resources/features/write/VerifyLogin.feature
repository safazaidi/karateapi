
@login
Feature: Verify user login 


  Scenario: Login with invalid credentials
  Given url 'https://automationexercise.com/api/verifyLogin'
  * header Content-type = 'application/json'
  And request 
  """
  {
  "email": "invalideuser@example.com",
  "password": "wrongPassword123"
  }
  """
  
  When method post
  Then status 200
  And match response.message == 'User not found!'
  And print 'Response:", response
