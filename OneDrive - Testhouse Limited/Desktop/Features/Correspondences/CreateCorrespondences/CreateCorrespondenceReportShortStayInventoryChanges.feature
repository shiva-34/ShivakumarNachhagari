@QAT-74381 @MP-8667
@retry(2)
Feature: Create Correspondence Report Short-Stay Inventory Changes

CNS - New email template: "Report Short-stay Inventory Changes"

@QAT-74385
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ReportShortStayInventoryChanges template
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
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence					| tenant | brand   | preferredLanguage |
	|  ReportShortStayInventoryChanges	| IWG    | Regus   | en-GB			   |

@QAT-74386
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ReportShortStayInventoryChanges template - with meeting details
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
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence					| tenant | brand   | preferredLanguage | organizer | location       |
	| ReportShortStayInventoryChanges   | IWG    | Regus   | en-GB             | TestUser  | Meeting Room 12|

	
@QAT-74387
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ReportShortStayInventoryChanges template - with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <MaxrequestsizeInMb>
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
	| MaxrequestsizeInMb | SupportedType													| correspondence					| tenant | brand | preferredLanguage |
	| 1					 | application/vnd.ms-excel											| ReportShortStayInventoryChanges	| IWG    | Regus | en-GB       	     |
	| 1					 | application/vnd.openxmlformats-officedocument.spreadsheetml.sheet| ReportShortStayInventoryChanges	| IWG    | Regus | en-GB       	     |
