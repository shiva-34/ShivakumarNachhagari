@QAT-72058 @MP-5920

@retry(2)
Feature: Create Correspondence MTM Increase Pricing Confirmation Email

@QAT-72059
@regression
@regressionrealenvironment
Scenario: QAT-72059 User creates correspondence using MTMIncreasePricingConfirmationEmail template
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
	| correspondence                       | tenant | brand | preferredLanguage |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | fr-FR             |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | pt-BR             |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | bg-BG             |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | de-DE             |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | zh-CN             |

@QAT-72060
@regression
@regressionrealenvironment
Scenario: QAT-72060 User creates correspondence using MTMIncreasePricingConfirmationEmail template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence                       | tenant | brand | preferredLanguage |
	| 50           | text/plain    | MTMIncreasePricingConfirmationEmail  | IWG    | Regus | fr-FR             |

@QAT-72061
@regression
@regressionrealenvironment
Scenario: QAT-72061 User creates correspondence using MTMIncreasePricingConfirmationEmail template with meeting details
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence                       | tenant | brand | preferredLanguage | organizer | location       |
	| MTMIncreasePricingConfirmationEmail  | IWG    | Regus | fr-FR             | TestUser  | Meeting Room99 |
