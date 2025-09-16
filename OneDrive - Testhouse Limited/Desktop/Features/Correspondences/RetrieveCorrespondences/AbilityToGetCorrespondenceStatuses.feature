@QAT-54293
@retry(2)
Feature: Implement Audit log and Auditing process

	@QAT-54294
	@regression
	@regressionrealenvironment
	Scenario: User can retrieve status change history with timestamps
		When The service is called to create subscription	
		Given User prepares request to send correspondence '<correspondence>' file
		When Correspondence is created with status 'Created'
		Then CorrespondenceId is retrieved from response
		When The service is called to retrieve Correspondence status
		Then Correspondences statuses should be 'Queued'
		Then The service is called to retrieve Correspondence status 'Sent'
		When The service is called to retrieve Correspondence status
		Then Service response status code should be 'OK'
		And Correspondence status change history should be returned along with the timestamps
		And Timestamps should be ordered by desc order

		Examples: 
		| correspondence           |
		| ValidCorrespondence      |

		
	@QAT-55088
	@regression
	@regressionrealenvironment
	Scenario: User can not retrieve status change history with timestamps by Correspondence reference if it does not exist
		When The service is called to create subscription
		Given User provides correspondence reference that does not exist
		When The service is called to retrieve Correspondence status
		Then Service response status code should be 'NotFound'
		And Error Message stating Correspondence reference does not exist is returned

		
	@QAT-55089
	@regression
	@regressionrealenvironment
	Scenario: User can not retrieve status change history with timestamps by Correspondence reference if in invalid format
		When The service is called to create subscription
		Given User provides Correspondence reference that is in '<invalidformat>'
		When The service is called to retrieve Correspondence status
		Then Service response status code should be 'BadRequest'
		And  '<errorMessage>' for given attribute is returned		

			Examples:
		  |           invalidformat                |              errorMessage                           |
		  | 00000000-0000-0000-0000-000000000000   | 'Id' must not be empty.					         |
		  | invalidCorrespondenceId                | "The value 'invalidCorrespondenceId' is not valid." |


	@QAT-56435
	@regressionlocal
	Scenario: User should retrieve empty response when there are no statuses
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' file
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		Then CorrespondenceId is retrieved from response
		Given There are no statuses for the existing correspondence
		When The service is called to retrieve Correspondence status
		Then Service response status code should be 'OK'
		And Correspondence status change history should be empty

		Examples: 
		| correspondence           |
		| CorrespondenceNoStatuses |