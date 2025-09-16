@QAT-81415 @MP-9570
@retry(2)
Feature: Create Correspondence Verify Your Identity

@QAT-81416
@regression
Scenario Outline: User creates correspondence using VerifyYourIdentity template with meeting details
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
	| correspondence     | tenant | brand | preferredLanguage | organizer | location       |
	| VerifyYourIdentity | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-81417
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using VerifyYourIdentity template
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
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
	| correspondence     | tenant | brand                | preferredLanguage |
	| VerifyYourIdentity | IWG    | Regus                | en-GB             |
	| VerifyYourIdentity | IWG    | Basepoint            | en-GB             |
	| VerifyYourIdentity | IWG    | BizDojo              | fr-FR             |
	| VerifyYourIdentity | IWG    | Central Working      | en-GB             |
	| VerifyYourIdentity | IWG    | Copernico            | bg-BG             |
	| VerifyYourIdentity | IWG    | HQ                   | en-GB             |
	| VerifyYourIdentity | IWG    | IWG                  | en-GB             |
	| VerifyYourIdentity | IWG    | No18                 | ar-AE             |
	| VerifyYourIdentity | IWG    | Open Office          | en-GB             |
	| VerifyYourIdentity | IWG    | Signature            | zh-CN             |
	| VerifyYourIdentity | IWG    | Spaces               | el-GR             |
	| VerifyYourIdentity | IWG    | Stop And Work        | en-GB             |
	| VerifyYourIdentity | IWG    | The ClubHouse        | ka-GE             |
	| VerifyYourIdentity | IWG    | The Engine Room      | en-GB             |
	| VerifyYourIdentity | IWG    | The Office Operators | de-DE             |


@QAT-81418
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VerifyYourIdentity template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence     | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | VerifyYourIdentity | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |