@QAT-70807 @MP-4627 @MP-10312
@retry(2)
Feature: Create Correspondence Payment Failure Notification

@QAT-70809
@regression
@regressionrealenvironment
Scenario: QAT-70809 User creates correspondence using PaymentFailureNotification template with meeting details and language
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
	
	| correspondence             | tenant | brand | preferredLanguage  | organizer | location       |
	| PaymentFailureNotification | IWG    | Regus | en-GB			   | TestUser  | Meeting Room99 |

@QAT-70810
@regression
@regressionrealenvironment
Scenario: QAT-70810 User creates correspondence using PaymentFailureNotification template without meeting details and language
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	
	| correspondence             | tenant | brand		         | preferredLanguage  |
	| PaymentFailureNotification | IWG    | IWG			         | ar-SA			  |
	| PaymentFailureNotification | IWG    | Regus		         | es-ES			  |
	| PaymentFailureNotification | IWG    | Basepoint		     | el-GR 			  |
	| PaymentFailureNotification | IWG    | BizDojo		         | nl-NL			  |
	| PaymentFailureNotification | IWG    | Central Working		 | de-DE			  |
	| PaymentFailureNotification | IWG    | Copernico		     | bg-BG			  |
	| PaymentFailureNotification | IWG    | HQ		             | fr-FR			  |
	| PaymentFailureNotification | IWG    | No18		         | en-GB			  |
	| PaymentFailureNotification | IWG    | Open Office		     | ka-GE			  |
	| PaymentFailureNotification | IWG    | Stop and Work		 | it-IT			  |
	| PaymentFailureNotification | IWG    | The Engine Room		 | he-IL			  |
	| PaymentFailureNotification | IWG    | Signature		     | ru-RU			  |
	| PaymentFailureNotification | IWG    | Spaces		         | pt-PT			  |
	| PaymentFailureNotification | IWG    | The Clubhouse		 | ja-JP			  |
	| PaymentFailureNotification | IWG    | The Office Operators | zh-CN			  |

@QAT-70811
@regression
@regressionrealenvironment
Scenario: QAT-70811 User creates correspondence using PaymentFailureNotification template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence             | tenant | brand | preferredLanguage    | organizer | location       |
	| 50           | text/plain    | PaymentFailureNotification | IWG    | Regus | en-GB		        | TestUser  | Meeting Room99 |

@QAT-81529
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using PaymentFailureNotification template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence             | brand | preferredLanguage |
	| PaymentFailureNotification | Regus | en-GB             |
