@QAT-53595 @MP-384
@retry(2)
Feature: Ability to retrieve subscription
	
	@QAT-59113
	@smoke
	@regression
	Scenario: User can successfully retrieve subscription if it exists
		When The service is called to create subscription
		And Create subscription data
		And The Service is called to retrieve a Subscription by Id
		Then Service response status code should be 'OK'
		And User should receive subscription details in the response

	@QAT-59114
	@regression
	Scenario: User can not retrieve subscription if it does not exists
		Given Generate non existing subscription
		Then Service is called to retrieve nonexisting Subscription by Id
		And Service response status code should be 'NotFound'
		And Error message stating subscription is not found is returned