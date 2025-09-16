@QAT-73317 @MP-5051
@retry(2)
Feature: Create Correspondence Termination Confirmation Email

@QAT-73319
@regression
Scenario: User creates correspondence using TerminationConfirmationEmail template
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
	| correspondence                     | tenant | brand | preferredLanguage |
	|  TerminationConfirmationEmail      | IWG    | Regus | es-ES             |
	|  TerminationConfirmationEmail      | IWG    | Regus | de-DE             |
	|  TerminationConfirmationEmail      | IWG    | Regus | fr-FR             |
	|  TerminationConfirmationEmail      | IWG    | Regus | ar-AE             |
	|  TerminationConfirmationEmail      | IWG    | Regus | bg-BG             |
	|  TerminationConfirmationEmail      | IWG    | Regus | zh-CN             |
	|  TerminationConfirmationEmail      | IWG    | Regus | ka-GE             |
	|  TerminationConfirmationEmail      | IWG    | Regus | el-GR             |
@regressionrealenvironment
Examples:
	| correspondence                     | tenant | brand | preferredLanguage |
	|  TerminationConfirmationEmail      | IWG    | Regus | en-GB             |

@QAT-73320
@regression
@regressionrealenvironment
Scenario:User creates correspondence using TerminationConfirmationEmailtemplate with file attachment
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
	| 50                 | text/plain    | TerminationConfirmationEmail      | IWG    | Regus | en-GB       	  |

@QAT-73321
@regression
@regressionrealenvironment
Scenario: User creates correspondence using TerminationConfirmationEmail template with meeting details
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
	| TerminationConfirmationEmail      | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |