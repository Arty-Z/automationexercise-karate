Feature: User Account API Tests

  Background:
    * url apiUrl
    * def randomEmail = function(){ return 'test' + java.lang.System.currentTimeMillis() + '@test.com' }
    * def randomName = function(){ return 'TestUser' + java.lang.System.currentTimeMillis() }

  Scenario: Create User Account
    * def email = randomEmail()
    * def name = randomName()
    Given path '/createAccount'
    And form field name = name
    And form field email = email
    And form field password = 'Test@123'
    And form field title = 'Mr'
    And form field birth_date = '15'
    And form field birth_month = '6'
    And form field birth_year = '1990'
    And form field firstname = 'John'
    And form field lastname = 'Doe'
    And form field company = 'Test Company'
    And form field address1 = '123 Test Street'
    And form field address2 = 'Apt 4'
    And form field country = 'United States'
    And form field zipcode = '12345'
    And form field state = 'California'
    And form field city = 'Los Angeles'
    And form field mobile_number = '1234567890'
    When method POST
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'

  Scenario: Create User Account with Existing Email
    Given path '/createAccount'
    And form field name = 'Test User'
    And form field email = 'existing@test.com'
    And form field password = 'Test@123'
    And form field title = 'Mr'
    And form field birth_date = '15'
    And form field birth_month = '6'
    And form field birth_year = '1990'
    And form field firstname = 'John'
    And form field lastname = 'Doe'
    And form field company = 'Test Company'
    And form field address1 = '123 Test Street'
    And form field country = 'United States'
    And form field zipcode = '12345'
    And form field state = 'California'
    And form field city = 'Los Angeles'
    And form field mobile_number = '1234567890'
    When method POST
    Then status 200
    And match response.responseCode == 400
    And match response.message == 'Email already exists!'

  Scenario: Verify Login with Valid Details
    Given path '/verifyLogin'
    And form field email = 'testuser@test.com'
    And form field password = 'Test@123'
    When method POST
    Then status 200
    And assert response.responseCode == 200 || response.responseCode == 404
    # Note: Response depends on whether user exists

  Scenario: Verify Login without Email Parameter
    Given path '/verifyLogin'
    And form field password = 'Test@123'
    When method POST
    Then status 200
    And match response.responseCode == 400
    And match response.message == 'Bad request, email or password parameter is missing in POST request.'

  Scenario: DELETE To Verify Login - Method Not Supported
    * configure readTimeout = 10000
    Given path '/verifyLogin'
    When method DELETE
    Then status 200
    And match response.responseCode == 405
    And match response.message == 'This request method is not supported.'

  Scenario: Delete User Account
    Given path '/deleteAccount'
    And form field email = 'testuser@test.com'
    And form field password = 'Test@123'
    When method DELETE
    Then status 200
    And assert response.responseCode == 200 || response.responseCode == 404
    # Note: Response depends on whether user exists

  Scenario: Update User Account
    Given path '/updateAccount'
    And form field name = 'Updated Name'
    And form field email = 'testuser@test.com'
    And form field password = 'Test@123'
    And form field title = 'Mr'
    And form field birth_date = '20'
    And form field birth_month = '8'
    And form field birth_year = '1995'
    And form field firstname = 'Jane'
    And form field lastname = 'Smith'
    And form field company = 'Updated Company'
    And form field address1 = '456 New Street'
    And form field country = 'Canada'
    And form field zipcode = '54321'
    And form field state = 'Ontario'
    And form field city = 'Toronto'
    And form field mobile_number = '0987654321'
    When method PUT
    Then status 200
    And assert response.responseCode == 200 || response.responseCode == 404

  Scenario: Get User Account Detail by Email
    Given path '/getUserDetailByEmail'
    And param email = 'testuser@test.com'
    When method GET
    Then status 200
    And assert response.responseCode == 200 || response.responseCode == 404
