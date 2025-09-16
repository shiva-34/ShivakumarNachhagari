@QAT-73317 @MP-5038
@retry(2)
Feature: Create Correspondence Direct Debit Rejection Notification

@QAT-73387
@regression
Scenario: User creates correspondence using DirectDebitRejectionNotification template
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
	| correspondence                     | tenant | brand   | preferredLanguage |
	|  DirectDebitRejectionNotification  | IWG    | Regus   | es-ES             |
	|  DirectDebitRejectionNotification  | IWG    | Bizdojo | de-DE             |
	|  DirectDebitRejectionNotification  | IWG    | IWG     | fr-FR             |
	|  DirectDebitRejectionNotification  | IWG    | Regus   | ar-AE             |
	|  DirectDebitRejectionNotification  | IWG    | IWG     | bg-BG             |
	|  DirectDebitRejectionNotification  | IWG    | Regus   | zh-CN             |
	|  DirectDebitRejectionNotification  | IWG    | Regus   | el-GR             |
@regressionrealenvironment
Examples:
	| correspondence                     | tenant | brand   | preferredLanguage |
	|  DirectDebitRejectionNotification  | IWG    | Spaces  | en-GB             |

@QAT-73388
@regression
@regressionrealenvironment
Scenario: User creates correspondence using DirectDebitRejectionNotification with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <MaxrequestsizeInKb>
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
	| MaxrequestsizeInKb | SupportedType | correspondence                    | tenant | brand | preferredLanguage |
	| 50                 | text/plain    | DirectDebitRejectionNotification  | IWG    | Spaces | en-GB       	  |

@QAT-73389
@regression
@regressionrealenvironment
Scenario: User creates correspondence using DirectDebitRejectionNotification template with meeting details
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
	| correspondence                    | tenant | brand | preferredLanguage | organizer | location       |
	| DirectDebitRejectionNotification  | IWG    | Spaces | en-GB             | TestUser  | Meeting Room99 |