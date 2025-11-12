# Automation Exercise - Karate API Testing Framework

A comprehensive API testing framework for [https://automationexercise.com/](https://automationexercise.com/) using Karate DSL.

## Prerequisites

- Java JDK 11 or higher
- Maven 3.6+
- IDE (IntelliJ IDEA, Eclipse, or VS Code)

## Project Structure

```
automationexercise-karate/
├── src/
│   └── test/
│       ├── java/
│       │   ├── karate-config.js          # Global configuration
│       │   └── com/
│       │       └── automationexercise/
│       │           ├── TestRunner.java   # JUnit5 test runner
│       │           ├── users.feature     # User account API tests
│       │           └── products.feature  # Product API tests
│       └── resources/
├── pom.xml                                # Maven dependencies
└── README.md
```

## Features

### User Account Tests (`users.feature`)
- ✅ Create User Account
- ✅ Create User Account with Existing Email
- ✅ Verify Login with Valid Details
- ✅ Verify Login without Email Parameter
- ✅ DELETE To Verify Login (Method Not Supported)
- ✅ Delete User Account
- ✅ Update User Account
- ✅ Get User Account Detail by Email

### Product Tests (`products.feature`)
- ✅ Get All Products List
- ✅ Verify Product List Contains Multiple Products
- ✅ POST To All Products List (Method Not Supported)
- ✅ Search Product
- ✅ Search Product Without Parameter
- ✅ Verify All Brands List

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd automationexercise-karate
```

2. Install dependencies:
```bash
mvn clean install -DskipTests
```

## Running Tests

### Run all tests
```bash
mvn test
```

### Run specific test suite
```bash
# Run only user tests
mvn test -Dtest=TestRunner#testUsers

# Run only product tests
mvn test -Dtest=TestRunner#testProducts
```

### Run tests with different environments
```bash
mvn test -Dkarate.env=qa
mvn test -Dkarate.env=prod
```

### Run tests and generate reports
```bash
mvn test
```
Reports will be generated in `target/karate-reports/`

## Configuration

### Base URL Configuration
The base URL is configured in `karate-config.js`:
- **baseUrl**: `https://automationexercise.com`
- **apiUrl**: `https://automationexercise.com/api`

### Timeouts
- Connection Timeout: 5000ms
- Read Timeout: 5000ms

## Test Reports

After running tests, you can find the reports at:
- HTML Report: `target/karate-reports/karate-summary.html`
- JSON Report: `target/karate-reports/karate-summary.json`

Open the HTML report in a browser for detailed test results with request/response details.

## Writing New Tests

1. Create a new `.feature` file in `src/test/java/com/automationexercise/`
2. Use Karate DSL syntax to write your scenarios
3. Add the feature to `TestRunner.java` if you want a dedicated test method

Example:
```gherkin
Feature: Sample API Test

  Background:
    * url apiUrl

  Scenario: Test API Endpoint
    Given path '/endpoint'
    When method GET
    Then status 200
    And match response.responseCode == 200
```

## Key Features of the Framework

- **Karate DSL**: Easy-to-read BDD-style test syntax
- **Built-in Assertions**: Powerful JSON/XML matching capabilities
- **Data-Driven Testing**: Support for examples and data tables
- **Parallel Execution**: Run tests in parallel for faster execution
- **Rich Reports**: HTML reports with request/response details
- **Environment Management**: Multiple environment support (dev, qa, prod)

## Common Karate Matchers

- `match response.field == 'value'` - Exact match
- `match response.field == '#string'` - Type check
- `match response.field == '#number'` - Number type
- `match response.field == '#present'` - Field exists
- `match response.field == '#null'` - Field is null
- `match response.array == '#[5]'` - Array with 5 elements
- `match each response.array contains { id: '#number' }` - Each element contains

## Troubleshooting

### Tests fail with connection timeout
- Increase timeout values in `karate-config.js`
- Check network connectivity

### Tests fail with 404 errors
- Verify the API endpoint URLs in feature files
- Check if the API is accessible

## Contributing

1. Create a new branch for your feature
2. Write tests following the existing pattern
3. Ensure all tests pass
4. Submit a pull request

## License

This project is for educational and testing purposes.
