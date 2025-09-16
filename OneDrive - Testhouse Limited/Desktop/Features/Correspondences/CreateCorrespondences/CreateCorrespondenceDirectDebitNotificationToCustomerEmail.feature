@QAT-73541 @MP-5171 @MP-10350

@retry(2)
Feature: Create Correspondence Direct Debit Notification To Customer Email

@QAT-73542
@regression
@regressionrealenvironment
Scenario: QAT-73542 User creates correspondence using DirectDebitNotificationToCustomerEmail template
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
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'

Examples:
	| correspondence                          | tenant | brand     | preferredLanguage |
	| DirectDebitNotificationToCustomerEmail  | IWG    | IWG       | en-GB             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | Basepoint | fr-FR             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | BizDojo   | bg-BG             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | Copernico | de-DE             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | HQ        | zh-CN             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | No18      | el-GR             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | Signature | ar-AE             |
	| DirectDebitNotificationToCustomerEmail  | IWG    | Spaces    | es-ES             |

@QAT-73543
@regression
@regressionrealenvironment
Scenario: QAT-73543 User creates correspondence using DirectDebitNotificationToCustomerEmail template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence                          | tenant | brand     | preferredLanguage |
	| 50           | text/plain    | DirectDebitNotificationToCustomerEmail  | IWG    | IWG       | en-GB             |

@QAT-73544
@regression
@regressionrealenvironment
Scenario: QAT-73544 User creates correspondence using DirectDebitNotificationToCustomerEmail template with meeting details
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
	| correspondence                          | tenant | brand     | preferredLanguage | organizer | location       |
	| DirectDebitNotificationToCustomerEmail  | IWG    | IWG       | en-GB             | TestUser  | Meeting Room99 |

@QAT-81885
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using DirectDebitNotificationToCustomerEmail template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides type '<type>' and brand '<brand>' for request
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence                         | brand | preferredLanguage |
	| DirectDebitNotificationToCustomerEmail | IWG   | en-GB             |
