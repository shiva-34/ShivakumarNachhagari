@QAT-71348 @MP-5954 @MP-5961

@retry(2)
Feature: Create Correspondence Email Address Removed

@QAT-71349 @QAT-71355
@regression
Scenario: QAT-71349 User creates correspondence using EmailAddressRemoved template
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
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'

Examples:
	| correspondence       | tenant | brand     | preferredLanguage |
	| EmailAddressRemoved  | IWG    | Spaces    | ar-SA             |
	| EmailAddressRemoved  | IWG    | Basepoint | fr-FR             |
	| EmailAddressRemoved  | IWG    | BizDojo   | bg-BG             |
	| EmailAddressRemoved  | IWG    | HQ        | de-DE             |
	| EmailAddressRemoved  | IWG    | IWG       | zh-CN             |
	| EmailAddressRemoved  | IWG    | BizDojo   | el-GR             |
	| EmailAddressRemoved  | IWG    | Regus     | ka-GE             |
@regressionrealenvironment
Examples:
	| correspondence       | tenant | brand     | preferredLanguage |
	| EmailAddressRemoved  | IWG    | Regus     | en-GB             |

@QAT-71350
@regression
@regressionrealenvironment
Scenario: QAT-71350 User creates correspondence using EmailAddressRemoved template with file attachment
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
	| 50           | text/plain    | EmailAddressRemoved  | IWG    | Regus | en-GB             |

@QAT-71351
@regression
@regressionrealenvironment
Scenario: QAT-71351 User creates correspondence using EmailAddressRemoved template with meeting details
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
	| EmailAddressRemoved  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@MP-5969 @MP-6158 @QAT-71375
@efile
@regression
Scenario: QAT-71375 User creates correspondence using EmailAddressRemoved template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence       | brand     | preferredLanguage |
	| EmailAddressRemoved  | Spaces    | ar-SA             |
	| EmailAddressRemoved  | Basepoint | fr-FR             |
	| EmailAddressRemoved  | BizDojo   | bg-BG             |
	| EmailAddressRemoved  | HQ        | de-DE             |
	| EmailAddressRemoved  | IWG       | zh-CN             |
	@regressionrealenvironment
	Examples:
	| correspondence       | brand     | preferredLanguage |
	| EmailAddressRemoved  | Regus     | en-GB             |
