@QAT-54390
@retry(2)
Feature: Ability to configure subscriber notifications in case of failures

	@QAT-54488
	@regressionlocal
	Scenario: Email notification about template miss is received by subscriber when user calls service with attribute that is not found
		When The service is called to create subscription	
		Given The notifications are 'enabled'
		And User prepares request to send correspondence '<attribute>' file
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		And The service is called to retrieve Correspondence status 'Sent'
		Then Subscriber to the service should receive email notification about template miss '<template>'

Examples:
	| attribute                | template                  |
	| NonExisting_LanguageId   | PasswordResetNotification |
	| NonExisting_Brand        | PasswordResetNotification |
	| NonExisting_TemplateName | NoTemplate                |


	@QAT-56411
	@regressionlocal
	Scenario Outline: Email notification about template miss is not received by subscriber when subscriber notifications are turned off
		When The service is called to create subscription	
		Given The notifications are 'disabled'
		And User prepares request to send correspondence '<attribute>' file
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		Then CorrespondenceId is retrieved from response
		And The service is called to retrieve Correspondence status 'Sent'
		When Generate email created event
	    And Get Expected Email Subject successfully
		And User receives correspondence
		Then Verify correspondence '<template>' on language '<language>' 'with' calculated fields
		And Subscriber to the service should not receive email notification about template miss
				
Examples:
	| attribute                  | template                  | language |
	| NonExisting_LanguageIdTemp | PasswordResetNotification | en-GB    |
	| NonExisting_BrandTemp      | PasswordResetNotification | en-GB    |
	| NonExisting_TemplateName   | NoTemplate                | en-GB    |
