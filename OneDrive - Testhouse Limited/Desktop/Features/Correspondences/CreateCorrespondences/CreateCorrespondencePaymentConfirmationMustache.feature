@QAT-70330 @MP-10305
@retry(2)
Feature: Create Correspondence Payment Confirmation Template

@QAT-70332
@regression
Scenario: User creates correspondence using payment confirmation template with meeting details and language as english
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
	When User call service to retrieve Correspondence By Id
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence      | tenant | brand | preferredLanguage | organizer | location       |
	| PaymentConfirmation | IWG    | Regus | en-GB			   | TestUser  | Meeting Room99 |
	| PaymentConfirmation | IWG    | Regus | de-DE			   | TestUser  | Meeting Room99 |
	| PaymentConfirmation | IWG    | Regus | bg-BG             | TestUser  | Meeting Room99 |
	| PaymentConfirmation | IWG    | Regus | el-GR             | TestUser  | Meeting Room99 |
@regressionrealenvironment
Examples:
	| correspondence      | tenant | brand | preferredLanguage | organizer | location       |
	| PaymentConfirmation | IWG    | Regus | en-GB			   | TestUser  | Meeting Room99 |

@QAT-70331
@regression
@regressionrealenvironment
Scenario: User creates correspondence using payment confirmation template with meeting details and language as french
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
	When User call service to retrieve Correspondence By Id
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	
	| correspondence      | tenant | brand | preferredLanguage | organizer | location       |
	| PaymentConfirmation | IWG    | Regus | fr-FR             | TestUser  | Meeting Room99 |

@QAT-70329
@regression
@regressionrealenvironment
Scenario: User creates correspondence using payment confirmation template without meeting details and language as english
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence By Id
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	
	| correspondence      | tenant | brand | preferredLanguage |
	| PaymentConfirmation | IWG    | Regus | en-GB             |

@QAT-70333
@regression
Scenario: User creates correspondence using payment confirmation template without meeting details and language as french
	Given Recipient contact exists in database
	When The service is called to create subscription	
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence By Id
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	
	| correspondence      | tenant | brand | preferredLanguage |
	| PaymentConfirmation | IWG    | Regus | fr-FR             |

@QAT-70334
@regression
@regressionrealenvironment
Scenario: User creates correspondence using payment confirmation template with meeting details and file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <FileSizeInKb>
	And The attachment file content type is '<SupportedType>'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	And User add attachment reference to correspondence request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence By Id
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	And Attachment reference should be the same
	
Examples:
	
	| FileSizeInKb | SupportedType | correspondence      | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | PaymentConfirmation | IWG    | Regus |en-GB			    | TestUser  | Meeting Room99 |