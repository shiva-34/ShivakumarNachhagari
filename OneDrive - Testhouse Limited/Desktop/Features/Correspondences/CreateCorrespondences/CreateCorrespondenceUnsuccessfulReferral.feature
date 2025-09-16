@QAT-71765 @MP-5976
@retry(2)
Feature: Create Correspondence Unsuccessful Referral

@QAT-71766
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using UnsuccessfulReferral template with meeting details and language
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
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	And Correspondence should be branded correctly
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	
	| correspondence       | tenant | brand  | preferredLanguage | organizer | location       |
	| UnsuccessfulReferral | IWG    | Regus  | en-US             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | ar-SA             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | fr-FR             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | bg-BG             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | de-DE             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | zh-CN             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | el-GR             | TestUser  | Meeting Room99 |
	| UnsuccessfulReferral | IWG    | Regus  | ka-GE             | TestUser  | Meeting Room99 |


@QAT-71767
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using UnsuccessfulReferral template without meeting details and language
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	
	| correspondence       | tenant | brand | preferredLanguage |
	| UnsuccessfulReferral | IWG    | Regus | en-US             |


@QAT-71768
@regression
@regressionrealenvironment
Scenario: User creates correspondence using UnsuccessfulReferral template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence       | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | UnsuccessfulReferral | IWG    | Regus | en-US             | TestUser  | Meeting Room99 |
