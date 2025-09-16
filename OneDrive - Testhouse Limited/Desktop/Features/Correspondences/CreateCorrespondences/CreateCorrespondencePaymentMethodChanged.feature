@QAT-69034 @MP-4624
@retry(2)
Feature: Create Correspondence Payment Method Changed Notification To Customer

@QAT-69033
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using PaymentMethodChangedNotificationToCustomer template with meeting details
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
	| correspondence                             | tenant | brand | preferredLanguage | organizer | location       |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |	
	
@QAT-69035
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using PaymentMethodChangedNotificationToCustomer template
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
	| correspondence							 | tenant | brand                | preferredLanguage |
	| PaymentMethodChangedNotificationToCustomer | IWG    | IWG                  | de-DE             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Regus                | en-GB             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Basepoint 		     | es-ES             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | BizDojo			     | fr-FR             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Central Working	     | ar-AE             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Copernico		     | bg-BG             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | HQ				     | zh-CN             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | No18				 | hu-HU             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Open Office		     | el-GR             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Stop and Work		 | ru-RU             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | The Engine Room	     | pt-PT             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Signature			 | tr-TR             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | Spaces			     | nl-NL             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | The Clubhouse		 | it-IT             |
	| PaymentMethodChangedNotificationToCustomer | IWG    | The Office Operators | ja-JP             |

@QAT-69036
@regression
@regressionrealenvironment
Scenario: User creates correspondence using PaymentMethodChangedNotificationToCustomer template with meeting details and file attachment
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
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	And Attachment reference should be the same
	
	Examples:
	| FileSizeInKb | SupportedType | correspondence  							| tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | PaymentMethodChangedNotificationToCustomer | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-81779
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using PaymentMethodChangedNotificationToCustomer template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'

Examples:
	| correspondence                             | brand | preferredLanguage |
	| PaymentMethodChangedNotificationToCustomer | Regus | en-GB             |