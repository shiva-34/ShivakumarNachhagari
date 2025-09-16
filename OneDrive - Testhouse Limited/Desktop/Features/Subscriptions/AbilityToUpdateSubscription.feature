@QAT-59067 @MP-2359
@retry(2)
Feature: CCS - Implement Subscription suspension through CCS AP

    @QAT-59076
	@regressionlocal
	Scenario: Admin user can successfully suspend subscription
		Given That a service to handle subscriptions exist	
		And Generate subscription request
		When The service is called to create subscription
		And Create subscription data
		When User calls a service to get etag by subscription id
		When User calls a service to "suspend" subscription	
        Then Service response status code should be 'NoContent'
		And Subscription should be suspended successfully       
		
	@QAT-59084
	@regressionlocal
	Scenario: Admin user can successfully activate suspended subscription
		Given That a service to handle subscriptions exist	
		And Generate subscription request
		When The service is called to create subscription
		And Create subscription data
		When User calls a service to get etag by subscription id
		When User calls a service to "suspend" subscription	
		When User calls a service to get etag by subscription id
		When User calls a service to "enable" subscription
        Then Service response status code should be 'NoContent'	
		And Subscription should be activated successfully 

	@QAT-59077
	@regressionlocal
	Scenario: User can not suspend non existing Subscription
		Given Service is successfully running
        When User provides non existing subscription in the request
        When User calls a service to "suspend" subscription
        Then Service response status code should be 'NotFound'
		And Error message stating subscription is not found is returned

	@QAT-59079
	@regressionlocal
	Scenario: Non admin user can suspend subscription
		When The service is called to create subscription	
		And Create subscription data
		When User calls a service to get etag by subscription id
        When User calls a service to "suspend" subscription
        Then Service response status code should be 'NoContent'	
		
	@QAT-59097
	@regressionlocal
	Scenario: Non admin user can activate subscription
		When The service is called to create subscription	
		And Create subscription data
		When User calls a service to get etag by subscription id
        When User calls a service to "enable" subscription
        Then Service response status code should be 'NoContent'

	@QAT-59489
	@regressionlocal
	Scenario: User can create correspondence if linked subscription is suspended
		When The service is called to create subscription
		And Create subscription data
		When User calls a service to get etag by subscription id
        When User calls a service to "suspend" subscription
		Given User prepares request to send correspondence '<correspondence>' file
        When Correspondence is created with status 'Created'

	Examples: 
		| correspondence            |
		| ValidCorrespondence       |