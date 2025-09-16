@QAT-54285 @MP-5241
@retry(2)
Feature: Ability to retrieve correspondences

	@QAT-54290
	@smoke
	@regression
	Scenario: User can retrieve latest Correspondence status
		When The service is called to create subscription
		Given User prepares request to send correspondence 'ValidCorrespondence' file
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		Then CorrespondenceId is retrieved from response
		When The service is called to retrieve Correspondence By Id
		Then Service response status code should be 'OK'
		And The service is called to retrieve Correspondence status 'Sent'
	
	@QAT-55061
	@regression
	@regressionrealenvironment
	Scenario: User can not retrieve latest Correspondence status by Correspondence reference if it does not exist
		When The service is called to create subscription
		Given User provides correspondence reference that does not exist
		When The service is called to retrieve Correspondence By Id
		Then Service response status code should be 'NotFound'
		And Error Message stating Correspondence reference does not exist is returned

	@QAT-55067
	@regression
	@regressionrealenvironment
	Scenario: User can not retrieve latest Correspondence status by Correspondence reference if in invalid format
		When The service is called to create subscription	
		Given User provides Correspondence reference that is in '<invalidformat>'
		When The service is called to retrieve Correspondence By Id
		Then Service response status code should be 'BadRequest'
		And  '<errorMessage>' for given attribute is returned

			Examples:
		  |           invalidformat                |              errorMessage                           |
		  | 00000000-0000-0000-0000-000000000000   | Id cannot be empty or Guid.Empty                    |
		  | invalidCorrespondenceId                | "The value 'invalidCorrespondenceId' is not valid." |

	@QAT-66446
	@smoke
	@regression
	Scenario: User can retrieve only Correspondences related to the subscription id
		When The service is called to create subscription
		Given Create '2' Subscriptions
		And Get subscription id from collection
		And There are correspondences 'ValidCorrespondence' related to different subscription ids
		When The service is called to retrieve Correspondences
		Then Service response status code should be 'OK'
		And Only correspondence with requested subscription id should be returned in the response
