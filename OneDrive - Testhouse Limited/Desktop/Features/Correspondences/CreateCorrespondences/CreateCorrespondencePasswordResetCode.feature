@QAT-73589 @MP-4980
@retry(2)
Feature: Create Correspondence Password Reset Code

CNS - Implement Titan email template: Password Reset Code

@QAT-73591
@regression
Scenario Outline: User creates correspondence using PasswordResetCode template with language and without meeting details
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence    | tenant | brand | preferredLanguage |
	| PasswordResetCode | IWG    | Regus | de-DE	         |
	| PasswordResetCode | IWG    | Regus | es-ES	         |
	| PasswordResetCode | IWG    | Regus | fr-FR	         |
	| PasswordResetCode | IWG    | Regus | el-GR	         |
	| PasswordResetCode | IWG    | Regus | ar-SA	         |
	| PasswordResetCode | IWG    | Regus | bg-BG 	         |
	| PasswordResetCode | IWG    | Regus | zh-CN	         |
	| PasswordResetCode | IWG    | Regus | ka-GE	         |

@regressionrealenvironment		
Examples:
	| correspondence    | tenant | brand | preferredLanguage |
	| PasswordResetCode | IWG    | Regus | en-EN	         |

@QAT-73614
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using PasswordResetCode template with language and with meeting details
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence       | tenant | brand | preferredLanguage | organizer | location       |
	| PasswordResetCode	   | IWG    | Regus | de-DE				| TestUser  | Meeting Room14 | 

@QAT-73617
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using PasswordResetCode template with meeting details and with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <FileSizeInKb>
	And The attachment file content type is '<SupportedType>'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	And User add attachment reference to correspondence request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:	
	| FileSizeInKb | SupportedType | correspondence       | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | PasswordResetCode    | IWG    | Regus | fr-FR			   | TestUser  | Meeting Room15 |