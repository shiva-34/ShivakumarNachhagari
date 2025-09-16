@QAT-73297 @MP-5713 @MP-10343
@retry(2)
Feature: Create Correspondence Statement Balance Payment Confirmation

@QAT-73298
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using StatementBalancePaymentConfirmation template with meeting details and language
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
	| correspondence                      | tenant | brand | preferredLanguage | organizer | location       |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | en-GB             | TestUser  | Meeting Room99 |

@QAT-73299
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using StatementBalancePaymentConfirmation template without meeting details and language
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
	| correspondence                      | tenant | brand | preferredLanguage |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | en-GB             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | fr-FR             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | bg-BG             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | de-DE             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | el-GR             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | es-ES             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | it-IT             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | nl-NL             |
	| StatementBalancePaymentConfirmation | IWG    | IWG   | ja-JP             |

@QAT-73300
@regression
@regressionrealenvironment
Scenario: User creates correspondence using StatementBalancePaymentConfirmation template with meeting details and file attachment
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
	And Attachment reference should be the same
	
Examples:
	
	| FileSizeInKb | SupportedType | correspondence                      | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | StatementBalancePaymentConfirmation | IWG    | IWG   | en-GB             | TestUser  | Meeting Room99 |

@QAT-73301
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using StatementBalancePaymentConfirmation template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
Examples:
	| correspondence                      | brand | preferredLanguage |
	| StatementBalancePaymentConfirmation | IWG   | en-GB             |