@QAT-75998 @MP-9252
@retry(2)
Feature: Create Correspondence Profile Deletion Request


@QAT-75999
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ProfileDeletionRequest template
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
	| correspondence            | tenant | brand | preferredLanguage |
	|  ProfileDeletionRequest   | IWG    | IWG   | en-GB             |
	|  ProfileDeletionRequest   | IWG    | IWG   | es-ES             |
	|  ProfileDeletionRequest   | IWG    | IWG   | ar-SA             |
	|  ProfileDeletionRequest   | IWG    | IWG   | de-DE             |
	|  ProfileDeletionRequest   | IWG    | IWG   | fr-FR             |
	|  ProfileDeletionRequest   | IWG    | IWG   | bg-BG             |
	|  ProfileDeletionRequest   | IWG    | IWG   | zh-CN             |
	|  ProfileDeletionRequest   | IWG    | IWG   | ka-GE             |
	|  ProfileDeletionRequest   | IWG    | IWG   | el-GR             |
	|  ProfileDeletionRequest   | IWG    | IWG   | ar-AE             |

@QAT-76000
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ProfileDeletionRequest template with file attachment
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
	| MaxrequestsizeInKb | SupportedType | correspondence          | tenant | brand | preferredLanguage |
	| 50                 | text/plain    | ProfileDeletionRequest  | IWG    | IWG   | en-GB       	    |

@QAT-73389
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ProfileDeletionRequest template with meeting details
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
	| correspondence          | tenant | brand | preferredLanguage | organizer | location       |
	| ProfileDeletionRequest  | IWG    | IWG   | en-GB             | TestUser  | Meeting Room99 |


@QAT-76003
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ProfileDeletionRequest template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence            | brand  | preferredLanguage |
	| ProfileDeletionRequest    | IWG    | en-GB             |