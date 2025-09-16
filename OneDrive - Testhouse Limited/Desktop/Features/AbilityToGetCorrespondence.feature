Feature: CCS - Create Endpoint for GetMessage

	@TEST_RTA-54290 @TESTSET_RTA-54285 @CCSService @ComponentTest
	Scenario: User can retrieve latest Correspondence status
		Given That a new service to retrieve a Correspondence status exists
		And There are existing correspondences in the database
		When The service is called to retrieve Correspondence status by providing Correspondence reference
		Then Service response status code should be '200'
		And Correspondence details (content) + latest correspondence status should be returned in the response
	@TEST_RTA-55061 @TESTSET_RTA-54285 @CCSService @ComponentTest
	Scenario: User can not retrieve latest Correspondence status by Correspondence reference if it does not exist
		Given That a new service to retrieve a Correspondence status exists
		And In the retrieve request user provides Correspondence reference that does not exist
		When The service is called to retrieve Correspondence status
		Then Service response status code should be '404'
		And Error Message stating Correspondence reference does not exist is returned
	@TEST_RTA-55067 @TESTSET_RTA-54285 @CCSService @ComponentTest
	Scenario: User can not retrieve latest Correspondence status by Correspondence reference if in invalid format
		Given That a new service to retrieve a Correspondence status exists
		And In the retrieve request user provides Correspondence reference that is in invalid format
		When The service is called to retrieve Correspondence status
		Then Service response status code should be '400'
		And Error Message stating Correspondence reference is not correctly formed is returned
