@QAT-73583 @MP-5182

@retry(2)
Feature: Create Correspondence Initial Invoice Membership

@QAT-73585
@regression
Scenario: QAT-73585 User creates correspondence using InitialInvoiceMembership template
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
	| correspondence            | tenant | brand | preferredLanguage |
	| InitialInvoiceMembership  | IWG    | Regus | ar-SA             |
	| InitialInvoiceMembership  | IWG    | Regus | fr-FR             |
	| InitialInvoiceMembership  | IWG    | Regus | bg-BG             |
	| InitialInvoiceMembership  | IWG    | Regus | de-DE             |
	| InitialInvoiceMembership  | IWG    | Regus | zh-CN             |
	| InitialInvoiceMembership  | IWG    | Regus | el-GR             |
	| InitialInvoiceMembership  | IWG    | Regus | ka-GE             |
@regressionrealenvironment
Examples:
	| correspondence            | tenant | brand     | preferredLanguage |
	| InitialInvoiceMembership  | IWG    | Regus     | en-GB             |

@QAT-73586
@regression
@regressionrealenvironment
Scenario: QAT-73586 User creates correspondence using InitialInvoiceMembership template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence            | tenant | brand | preferredLanguage |
	| 50           | text/plain    | InitialInvoiceMembership  | IWG    | Regus | en-GB             |

@QAT-73587
@regression
@regressionrealenvironment
Scenario: QAT-73587 User creates correspondence using InitialInvoiceMembership template with meeting details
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
	| correspondence            | tenant | brand | preferredLanguage | organizer | location       |
	| InitialInvoiceMembership  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
