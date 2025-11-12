Feature: Product List API Tests

  Background:
    * url apiUrl
    * def expectedStatus = 200

  Scenario: Get All Products List
    Given path '/productsList'
    When method GET
    Then status 200
    And match response.responseCode == 200
    And match response.products != null
    And match response.products[0].id == '#number'
    And match response.products[0].name == '#string'
    And match response.products[0].price != null

  Scenario: Verify Product List Contains Multiple Products
    Given path '/productsList'
    When method GET
    Then status 200
    And match response.products == '#[]'
    And match each response.products contains { id: '#number', name: '#string', price: '#present' }

  Scenario: POST To All Products List - Method Not Supported
    Given path '/productsList'
    And request {}
    When method POST
    Then status 200
    And match response.responseCode == 405
    And match response.message == 'This request method is not supported.'

  Scenario: Search Product
    Given path '/searchProduct'
    And form field search_product = 'top'
    When method POST
    Then status 200
    And match response.responseCode == 200
    And match response.products != null
    And match response.products[0].name contains 'Top' || '#string'

  Scenario: Search Product Without Parameter
    Given path '/searchProduct'
    When method POST
    Then status 200
    And match response.responseCode == 400
    And match response.message == 'Bad request, search_product parameter is missing in POST request.'

  Scenario: Verify All Brands List
    Given path '/brandsList'
    When method GET
    Then status 200
    And match response.responseCode == 200
    And match response.brands != null
    And match response.brands[0].id == '#number'
    And match response.brands[0].brand == '#string'
