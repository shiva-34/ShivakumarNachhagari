@QAT-QAT-73064 @MP-6326
@retry(2)
Feature: Create Correspondence Files Loaded To FTP Notification

@QAT-73065
@regression
Scenario: User creates correspondence using FilesLoadedToFTPNotification template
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
	|  FilesLoadedToFTPNotification      | IWG    | Regus | en-GB             |
	|  FilesLoadedToFTPNotification      | IWG    | Regus | es-ES             |
	|  FilesLoadedToFTPNotification      | IWG    | Regus | de-DE             |
	|  FilesLoadedToFTPNotification      | IWG    | Regus | fr-FR             |
   #|  FilesLoadedToFTPNotification      | IWG    | Regus | ar-AE             |
   #|  FilesLoadedToFTPNotification      | IWG    | Regus | bg-BG             |
   #|  FilesLoadedToFTPNotification      | IWG    | Regus | zh-CN             |
   #|  FilesLoadedToFTPNotification      | IWG    | Regus | el-GR             |

@QAT-73066
@regression
Scenario: User creates correspondence using FilesLoadedToFTPNotification template with file attachment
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
	And User provides letter level '<letterLevel>' for request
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
	| FileSizeInKb | SupportedType | correspondence                 | letterLevel | tenant | brand | preferredLanguage |
	| 50           | text/plain    | FilesLoadedToFTPNotification   | 1           | IWG    | Regus | en-GB			   |


@QAT-73067
@regression
Scenario: User creates correspondence using FilesLoadedToFTPNotification template with meeting details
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
	| correspondence                | tenant | brand | preferredLanguage | organizer | location       |
	| FilesLoadedToFTPNotification  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
