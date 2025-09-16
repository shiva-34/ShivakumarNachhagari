@QAT-73464 @MP-5179

@retry(2)
Feature: Create Correspondence Immediate Credit Note

@QAT-73465
@regression
Scenario: User creates correspondence using ImmediateCreditNote template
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
	| correspondence       | tenant | brand | preferredLanguage |
	| ImmediateCreditNote  | IWG    | Regus | ar-SA             |
	| ImmediateCreditNote  | IWG    | Regus | fr-FR             |
	| ImmediateCreditNote  | IWG    | Regus | bg-BG             |
	| ImmediateCreditNote  | IWG    | Regus | de-DE             |
	| ImmediateCreditNote  | IWG    | Regus | zh-CN             |
	| ImmediateCreditNote  | IWG    | Regus | el-GR             |
	| ImmediateCreditNote  | IWG    | Regus | ka-GE             |
@regressionrealenvironment
Examples:
	| correspondence	   | tenant | brand | preferredLanguage |
	| ImmediateCreditNote  | IWG    | Regus | en-GB             |

@QAT-73466
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ImmediateCreditNote template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence       | tenant | brand | preferredLanguage |
	| 50           | text/plain    | ImmediateCreditNote  | IWG    | Regus | en-GB             |

@QAT-73467
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ImmediateCreditNote template with meeting details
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
	| correspondence       | tenant | brand | preferredLanguage | organizer | location       |
	| ImmediateCreditNote  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |


