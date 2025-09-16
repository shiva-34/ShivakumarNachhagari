@QAT-71451 @MP-6319

@retry(2)
Feature: Create Correspondence EInvoice India GST Status Updated Email

@QAT-71452
@regression
@regressionrealenvironment
Scenario: User creates correspondence using EInvoiceIndiaGSTStatusUpdatedEmail template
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
	| correspondence                     | tenant | brand | preferredLanguage | Status    |
	| EInvoiceIndiaGSTStatusUpdatedEmail | IWG    | Regus | en-US             | Suspended |
	| EInvoiceIndiaGSTStatusUpdatedEmail | IWG    | Regus | es-US             | Cancelled |

@QAT-71453
@regression
@regressionrealenvironment
Scenario: User creates correspondence using EInvoiceIndiaGSTStatusUpdatedEmail template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence                      | tenant | brand | preferredLanguage |
	| 50           | text/plain    | EInvoiceIndiaGSTStatusUpdatedEmail  | IWG    | Regus | en-US             |

@QAT-71454
@regression
@regressionrealenvironment
Scenario: User creates correspondence using EInvoiceIndiaGSTStatusUpdatedEmail template with meeting details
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
	| correspondence                      | tenant | brand | preferredLanguage | organizer | location       |
	| EInvoiceIndiaGSTStatusUpdatedEmail  | IWG    | Regus | en-US             | TestUser  | Meeting Room99 |

@MP-6319 @QAT-71455
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using EInvoiceIndiaGSTStatusUpdatedEmail template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'

	Examples:
	| correspondence                      | brand     | preferredLanguage |
	| EInvoiceIndiaGSTStatusUpdatedEmail  | Regus     | en-US             |