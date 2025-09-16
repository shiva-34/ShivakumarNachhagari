@QAT-53595 @MP-384
@retry(2)
Feature: Ability to create subscription
	
	@QAT-59111
	@smoke
	@regression
	Scenario: Subscription is successfully created when user provides all required data
		And Generate subscription request
		When The service is called to create Subscription with invalid request
		And Create subscription data
		Then Service response status code should be 'Created'
		When The service is called to retrieve subscription by id
		Then User should receive subscription details in the response	

	@QAT-59112
	@regression
	@regressionrealenvironment
	Scenario: Subscription is not created when user calls service with missing required data
		Given There is a missing attribute '<attribute>' in the create Subscription request
		When The service is called to create Subscription with invalid request
		Then Service response status code should be 'BadRequest'
		And Error message '<errorMessage>' is returned in the response

		Examples:
		| attribute    | errorMessage                       |
		| Name         | 'Name' must not be empty.          |
		| PrimaryEmail | 'Primary Email' must not be empty. |
