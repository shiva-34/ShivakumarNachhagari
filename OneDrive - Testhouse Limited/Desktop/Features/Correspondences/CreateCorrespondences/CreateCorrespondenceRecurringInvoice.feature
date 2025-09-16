@QAT-73778 @MP-5052

@retry(2)
Feature: Create Correspondence Recurring Invoice

@QAT-73779
@regression
Scenario: QAT-73779 User creates correspondence using RecurringInvoice template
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
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'

Examples:
	| correspondence    | tenant | brand     | preferredLanguage |
	| RecurringInvoice  | IWG    | Regus     | ar-SA             |
	| RecurringInvoice  | IWG    | Basepoint | fr-FR             |
	| RecurringInvoice  | IWG    | Regus     | bg-BG             |
	| RecurringInvoice  | IWG    | Regus     | de-DE             |
	| RecurringInvoice  | IWG    | Regus     | zh-CN             |
	| RecurringInvoice  | IWG    | Regus     | el-GR             |
	| RecurringInvoice  | IWG    | Regus     | ka-GE             |
@regressionrealenvironment
Examples:
	| correspondence    | tenant | brand     | preferredLanguage |
	| RecurringInvoice  | IWG    | Regus     | en-GB             |

@QAT-73780
@regression
@regressionrealenvironment
Scenario: QAT-73780 User creates correspondence using RecurringInvoice template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence    | tenant | brand | preferredLanguage |
	| 50           | text/plain    | RecurringInvoice  | IWG    | Regus | en-GB             |

@QAT-73781
@regression
@regressionrealenvironment
Scenario: QAT-73781 User creates correspondence using RecurringInvoice template with meeting details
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
		Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
		When User call service to retrieve Correspondence data
		Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
		And Service response should have meeting details data '<organizer>', '<location>'
	
	Examples:
	| correspondence    | tenant | brand | preferredLanguage | organizer | location       |
	| RecurringInvoice  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
