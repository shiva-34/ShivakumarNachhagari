@QAT-73985 @MP-7663

@retry(2)
Feature: Create Correspondence Direct Debit Registration Failed

@QAT-73986
@regression
Scenario: QAT-73986 User creates correspondence using DirectDebitRegistrationFailed template
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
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

Examples:
	| correspondence                 | tenant | brand     | preferredLanguage |
	| DirectDebitRegistrationFailed  | IWG    | Spaces    | ar-SA             |
	| DirectDebitRegistrationFailed  | IWG    | Basepoint | fr-FR             |
	| DirectDebitRegistrationFailed  | IWG    | BizDojo   | bg-BG             |
	| DirectDebitRegistrationFailed  | IWG    | HQ        | de-DE             |
	| DirectDebitRegistrationFailed  | IWG    | IWG       | zh-CN             |
	| DirectDebitRegistrationFailed  | IWG    | BizDojo   | el-GR             |
	| DirectDebitRegistrationFailed  | IWG    | Regus     | ka-GE             |
@regressionrealenvironment
Examples:
	| correspondence                 | tenant | brand     | preferredLanguage |
	| DirectDebitRegistrationFailed  | IWG    | Regus     | en-US             |

@QAT-73987
@regression
@regressionrealenvironment
Scenario: QAT-73987 User creates correspondence using DirectDebitRegistrationFailed template with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <FileSizeInKb>
	And The attachment file content type is '<SupportedType>'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User add attachment reference to correspondence request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Attachment reference should be the same
	
	Examples:
	| FileSizeInKb | SupportedType | correspondence                 | tenant | brand | preferredLanguage |
	| 50           | text/plain    | DirectDebitRegistrationFailed  | IWG    | Regus | en-US             |

@QAT-73988
@regression
@regressionrealenvironment
Scenario: QAT-73988 User creates correspondence using DirectDebitRegistrationFailed template with meeting details
		Given Recipient contact exists in database
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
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
	| correspondence                 | tenant | brand | preferredLanguage | organizer | location       |
	| DirectDebitRegistrationFailed  | IWG    | Regus | en-US             | TestUser  | Meeting Room99 |

@QAT-73989
@efile
@regression
Scenario: QAT-73989 User creates correspondence using DirectDebitRegistrationFailed template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence                 | brand     | preferredLanguage |
	| DirectDebitRegistrationFailed  | Spaces    | ar-SA             |
	| DirectDebitRegistrationFailed  | Basepoint | fr-FR             |
	| DirectDebitRegistrationFailed  | BizDojo   | bg-BG             |
	| DirectDebitRegistrationFailed  | HQ        | de-DE             |
	| DirectDebitRegistrationFailed  | IWG       | zh-CN             |
	@regressionrealenvironment
	Examples:
	| correspondence                 | brand     | preferredLanguage |
	| DirectDebitRegistrationFailed  | Regus     | en-US             |
