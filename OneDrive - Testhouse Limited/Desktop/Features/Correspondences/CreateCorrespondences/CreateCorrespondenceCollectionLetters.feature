@QAT-69412 @MP-5243
@retry(2)
Feature: Create Correspondence Collection Letters

@QAT-69458
@regression
Scenario Outline: QAT-69458 User creates correspondence using CollectionLetters templates
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription		
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<letterLevel>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence><letterLevel>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence | letterLevel | tenant | brand | preferredLanguage |
	| OverdueNotice  | 2           | IWG    | Regus | it-IT             |
	| OverdueNotice  | 3           | IWG    | Regus | it-IT             |
	| OverdueNotice  | 1           | IWG    | Regus | es-ES             |	
	| OverdueNotice  | 3           | IWG    | Regus | es-ES             |
	| OverdueNotice  | 1           | IWG    | Regus | de-DE             |
	| OverdueNotice  | 2           | IWG    | Regus | de-DE             |	
	| OverdueNotice  | 2           | IWG    | Regus | fr-FR             |
	| OverdueNotice  | 3           | IWG    | Regus | fr-FR             |
	| OverdueNotice  | 1           | IWG    | Regus | ar-AE             |	
	| OverdueNotice  | 3           | IWG    | Regus | ar-AE             |
	| OverdueNotice  | 1           | IWG    | Regus | bg-BG             |
	| OverdueNotice  | 2           | IWG    | Regus | bg-BG             |	
	| OverdueNotice  | 2           | IWG    | Regus | zh-CN             |
	| OverdueNotice  | 3           | IWG    | Regus | zh-CN             |
	| OverdueNotice  | 1           | IWG    | Regus | ka-GE             |	
	| OverdueNotice  | 3           | IWG    | Regus | ka-GE             |
	| OverdueNotice  | 1           | IWG    | Regus | el-GR             |
	| OverdueNotice  | 2           | IWG    | Regus | el-GR             |
@regressionrealenvironment
Examples:
	| correspondence | letterLevel | tenant | brand | preferredLanguage |
	| OverdueNotice  | 1           | IWG    | Regus | en-GB             |
	| OverdueNotice  | 2           | IWG    | Regus | en-GB             |
	| OverdueNotice  | 3           | IWG    | Regus | en-GB             |
	| OverdueNotice  | 1           | IWG    | Regus | it-IT             |
	| OverdueNotice  | 2           | IWG    | Regus | es-ES             |
	| OverdueNotice  | 3           | IWG    | Regus | de-DE             |
	| OverdueNotice  | 1           | IWG    | Regus | fr-FR             |
	| OverdueNotice  | 2           | IWG    | Regus | ar-AE             |
	| OverdueNotice  | 3           | IWG    | Regus | bg-BG             |
	| OverdueNotice  | 1           | IWG    | Regus | zh-CN             |
	| OverdueNotice  | 2           | IWG    | Regus | ka-GE             |
	| OverdueNotice  | 3           | IWG    | Regus | el-GR             |

@QAT-69460
@regression
Scenario: QAT-69460 User creates correspondence using OverdueNotice template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence | letterLevel | tenant | brand | preferredLanguage |
	| 50           | text/plain    | OverdueNotice  | 1           | IWG    | Regus | it-IT			 |
	| 50           | text/plain    | OverdueNotice  | 2           | IWG	 | Regus | it-IT			 |
	| 50           | text/plain    | OverdueNotice  | 3           | IWG	 | Regus | it-IT			 |
@regressionrealenvironment
Examples:
	| FileSizeInKb | SupportedType | correspondence | letterLevel | tenant | brand | preferredLanguage |
	| 50           | text/plain    | OverdueNotice  | 1           | IWG    | Regus | en-GB             |
	| 50           | text/plain    | OverdueNotice  | 2           | IWG    | Regus | en-GB			 |
	| 50           | text/plain    | OverdueNotice  | 3           | IWG    | Regus | en-GB             |

@QAT-69459
@regression
Scenario Outline: QAT-69459 User creates correspondence using OverdueNotice template with meeting details
		Given Recipient contact exists in database
		And Recipient contact exists in Titan database
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And User provides letter level '<letterLevel>' for request
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response successfully
		And Correspondence is saved to the database successfully
		Then The service is called to retrieve Correspondence status 'Sent'
		When Generate email created event
		And Get Expected Email Subject successfully
		And User receives correspondence
		Then Verify correspondence '<correspondence><letterLevel>' on language '<preferredLanguage>' 'with' calculated fields
		When User call service to retrieve Correspondence data
		Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
		And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence | letterLevel | tenant | brand | preferredLanguage | organizer | location       |
	| OverdueNotice  | 1		   | IWG    | Regus | it-IT             | TestUser  | Meeting Room99 |
	| OverdueNotice  | 2		   | IWG    | Regus | it-IT             | TestUser  | Meeting Room99 |
	| OverdueNotice  | 3		   | IWG    | Regus | it-IT             | TestUser  | Meeting Room99 |
@regressionrealenvironment
Examples:
	| correspondence | letterLevel | tenant | brand | preferredLanguage | organizer | location       |
	| OverdueNotice  | 1           | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
	| OverdueNotice  | 2		   | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
	| OverdueNotice  | 3		   | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-69636 @QAT-69634
@efile
@regression
@regressionrealenvironment
Scenario Outline: QAT-69636 User creates correspondence using OverdueNotice template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<letterLevel>' for request
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
		
	Examples:
	| correspondence | letterLevel | brand | preferredLanguage |
	| OverdueNotice  | 1           | Regus | en-GB             |
	| OverdueNotice  | 2           | Regus | en-GB             |
	| OverdueNotice  | 3           | Regus | en-GB             |
	| OverdueNotice  | 1           | Regus | it-IT             |
	| OverdueNotice  | 2           | Regus | it-IT             |
	| OverdueNotice  | 3           | Regus | it-IT             |


@QAT-72339
@efile
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using OverdueNotice template for the failed post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<letterLevel>' for request
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	And Post send action status should be 'Failed'
	And Verify that post processing action efile upload for correspondence has been 'Failed'
	And Response efile failure reason should match with the email additional data
	
	Examples:
	| correspondence | letterLevel | brand | preferredLanguage |
	| OverdueNotice  | 1           | Regus | fr-FR             |
