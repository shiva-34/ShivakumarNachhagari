@QAT-72884 @MP-5906 @MP-10371
@retry(2)
Feature: Create Correspondence Return Of Retainer Email

@QAT-72885
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using ReturnOfRetainerEmail template with meeting details and language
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
	And Update the expected email subject
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
		
Examples:
	
	| correspondence        | tenant | brand | preferredLanguage | organizer | location       |
	| ReturnOfRetainerEmail | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |


@QAT-72886
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using ReturnOfRetainerEmail template without meeting details and language
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription		
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And Update the expected email subject
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence        | tenant | brand | preferredLanguage |
	| ReturnOfRetainerEmail | IWG    | Regus | en-GB             |
	| ReturnOfRetainerEmail | IWG    | Regus | fr-FR             |
	| ReturnOfRetainerEmail | IWG    | Regus | bg-BG             |
	| ReturnOfRetainerEmail | IWG    | Regus | de-DE             |
	| ReturnOfRetainerEmail | IWG    | Regus | zh-CN             |
	| ReturnOfRetainerEmail | IWG    | Regus | el-GR             |
	| ReturnOfRetainerEmail | IWG    | Regus | es-ES             |
	| ReturnOfRetainerEmail | IWG    | Regus | ar-SA             |


@QAT-72887
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ReturnOfRetainerEmail template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence        | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | ReturnOfRetainerEmail | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-72888
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ReturnOfRetainerEmail template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'

Examples:
	| correspondence        | brand | preferredLanguage |
	| ReturnOfRetainerEmail | Regus | en-GB             |