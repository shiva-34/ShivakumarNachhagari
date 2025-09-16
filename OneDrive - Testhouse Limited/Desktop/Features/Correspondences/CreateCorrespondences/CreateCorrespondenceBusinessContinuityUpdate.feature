@QAT-74430 @MP-8451
@retry(2)
Feature: Create Correspondence Business Continuity Update

@QAT-74443
@regression
@regressionrealenvironment
Scenario: User creates correspondence using BusinessContinuityUpdate template
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription		
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides type '<type>' and brand '<brand>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Update the expected email subject for Business Continuity Update type: '<type>'
	And Get Expected Email Subject successfully
	And User receives correspondence
	And Prepare brand content for brand '<brand>', template sub type '<type>' and preferredLanguage '<preferredLanguage>'
	And Prepare expected email content date format for template '<type>'
	Then Verify correspondence '<type>' on language '<preferredLanguage>' 'with' calculated fields
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type '<type>'
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence           | type                   | tenant | brand                | preferredLanguage |
	| BusinessContinuityUpdate | OptIn                  | IWG    | IWG                  | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | IWG                  | fr-FR             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | IWG                  | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | IWG                  | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Regus                | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Regus                | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Regus                | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Basepoint            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Basepoint            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Basepoint            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Basepoint            | ar-SA             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | BizDojo              | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | BizDojo              | ja-JP             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | BizDojo              | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | BizDojo              | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Central Working      | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Central Working      | bg-BG             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Central Working      | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Central Working      | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Copernico            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Copernico            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Copernico            | zh-CN             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Copernico            | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | HQ                   | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | HQ                   | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | HQ                   | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | HQ                   | el-GR             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | No18                 | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | No18                 | ka-GE             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | No18                 | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | No18                 | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Open Office          | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Open Office          | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Open Office          | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Stop and Work        | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Stop and Work        | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Stop and Work        | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Stop and Work        | de-DE             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | The Engine Room      | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | The Engine Room      | ar-SA             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Engine Room      | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | The Engine Room      | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Signature            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Signature            | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Signature            | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Spaces               | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Spaces               | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Spaces               | zh-CN             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | The Clubhouse        | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | The Clubhouse        | el-GR             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Clubhouse        | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | The Clubhouse        | en-GB             |
	| BusinessContinuityUpdate | OptIn                  | IWG    | The Office Operators | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Office Operators | en-GB             |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | The Office Operators | en-GB             |

@QAT-74431
@regression
@regressionrealenvironment
Scenario: User creates correspondence using BusinessContinuityUpdate template with meeting details
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides type '<type>' and brand '<brand>' for request
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Update the expected email subject for Business Continuity Update type: '<type>'
	And Get Expected Email Subject successfully
	And User receives correspondence
	And Prepare brand content for brand '<brand>', template sub type '<type>' and preferredLanguage '<preferredLanguage>'
	And Prepare expected email content date format for template '<type>'
	Then Verify correspondence '<type>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'

Examples:
	| correspondence           | type                   | tenant | brand                | preferredLanguage | organizer | location       |
	| BusinessContinuityUpdate | OptIn                  | IWG    | IWG                  | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Regus                | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Basepoint            | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | OptIn                  | IWG    | BizDojo              | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Central Working      | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Copernico            | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | OptIn                  | IWG    | HQ                   | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | No18                 | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Open Office          | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Stop and Work        | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Engine Room      | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Signature            | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | OptIn                  | IWG    | Spaces               | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Clubhouse        | en-GB             | TestUser  | Meeting Room99 |
	| BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | The Office Operators | en-GB             | TestUser  | Meeting Room99 |

@QAT-74444
@regression
@regressionrealenvironment
Scenario: User creates correspondence using BusinessContinuityUpdate template with file attachment
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <FileSizeInKb>
	And The attachment file content type is '<SupportedType>'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides type '<type>' and brand '<brand>' for request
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
	| FileSizeInKb | SupportedType | correspondence		      | type			       | tenant | brand                | preferredLanguage |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | IWG                  | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Regus                | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | OptIn				   | IWG    | Basepoint            | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | BizDojo  			   | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfService   | IWG    | Central Working      | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | OptIn				   | IWG    | Copernico            | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | HQ	     		   | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfService   | IWG    | No18                 | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | OptIn				   | IWG    | Open Office          | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Stop and Work		   | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Engine Room      | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | OptIn				   | IWG    | Signature            | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfAgreement | IWG    | Spaces   			   | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | ReminderEndOfService   | IWG    | The Clubhouse        | en-GB             |
	| 50           | text/plain    | BusinessContinuityUpdate | OptIn				   | IWG    | The Office Operators | en-GB             |

@QAT-76673
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using BusinessContinuityUpdate template for the post send actions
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
	| correspondence           | type  | brand | preferredLanguage |
	| BusinessContinuityUpdate | OptIn | Regus | en-GB             |