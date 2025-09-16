@QAT-53607 @MP-385
@retry(2)
Feature: Ability to create correspondences

	@QAT-53812
	@smoke
	@regression
	Scenario: Correspondence is created when user calls service providing all required data
		When The service is called to create subscription
		Given User prepares request to send correspondence 'ValidCorrespondence' file
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		And Verify correspondence data

	@QAT-54132
	@regression
	@regressionrealenvironment
	Scenario Outline: Validation error is retrieved when user calls service to create correspondence with missing data
		When The service is called to create subscription	
		And User calls messaging service with missing attribute '<attribute>'
		Then Service response should not be successful
		And '<errorMessage>' for given attribute is returned
		
		Examples:
		  | attribute | errorMessage                 |
		  | To        | 'To' must not be empty.      |		  

	
	@QAT-54556
	@smoke
	@regression
	Scenario Outline: Correspondence with attachments is created when user calls service providing all required data
		When The service is called to create subscription
		And Upload attachment file size: <FileSizeInKb> and content type: <SupportedType>
		Then Status Queued should be received in the response
		And CorrespondenceId is retrieved from response
		And Verify correspondence data
		And New attachment is created successfully
		
		Examples:
		  | FileSizeInKb | SupportedType     |
		  | 50           | "text/plain"      |
		  | 50           | "application/pdf" |

	@QAT-55735
	@regression
	@regressionrealenvironment
	Scenario Outline: Correspondence with attachments is not created when user calls service providing unallowed attachment size
		When The service is called to create subscription
		And Upload large attachment file size: <FileSizeInMb>,type: '<SupportedType>' with correspondence
		Then Verify attachment unallowed size error message
				
		Examples:
		  | FileSizeInMb | SupportedType     |
		  | 21           | text/plain        |

	@QAT-55736
	@regression
	@regressionrealenvironment
	Scenario Outline: Correspondence with attachments is not created when user calls service providing unallowed attachment type
		When The service is called to create subscription
		And Upload attachment file size: <FileSizeInKb> and content type: <UnsupportedTypes>
		Then Service response status code should be 'BadRequest'
		And Detailed message is returned in response stating <ErrorMessage>
				
	Examples:
		| FileSizeInKb | UnsupportedTypes | ErrorMessage                                                                                         |
		| 50           | "text/html"      | "Provided content type text/html is not allowed. Allowed content types: application/pdf,text/plain,text/csv,application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet." |


	@QAT-54489
	@regression
	@regressionrealenvironment
	Scenario Outline:Correspondence is not created when user calls service providing invalid address
		When The service is called to create subscription
		Given User prepares request to send correspondence '<attribute>' file
		When User calls Correspondence service providing invalid request
		Then Service response should not be successful
		And '<errorMessage>' for given attribute is returned

		Examples:
		| attribute      | errorMessage                            |
		| InvalidAddress | 'Email' is not a valid email address.   |
