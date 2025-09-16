@QAT-69817
@retry(2)
Feature: Create Correspondence Return of Retainer Response

@QAT-69818
@regression
Scenario Outline: User creates correspondence using ReturnOfRetainerResponse template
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
	| correspondence            | tenant | brand | preferredLanguage |
	| ReturnOfRetainerResponse  | IWG    | Regus | es-ES             |
	| ReturnOfRetainerResponse  | IWG    | Regus | de-DE             |
	| ReturnOfRetainerResponse  | IWG    | Regus | fr-FR             |
	| ReturnOfRetainerResponse  | IWG    | Regus | ar-AE             |
	| ReturnOfRetainerResponse  | IWG    | Regus | bg-BG             |
	| ReturnOfRetainerResponse  | IWG    | Regus | zh-CN             |
	| ReturnOfRetainerResponse  | IWG    | Regus | ka-GE             |
	| ReturnOfRetainerResponse  | IWG    | Regus | el-GR             |
@regressionrealenvironment
Examples:
	| correspondence            | tenant | brand | preferredLanguage |
	| ReturnOfRetainerResponse  | IWG    | Regus | en-GB             |

@QAT-69819
@regression
Scenario: User creates correspondence using ReturnOfRetainerResponse template with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <FileSizeInKb>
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
	| FileSizeInKb | SupportedType | correspondence            | tenant | brand | preferredLanguage |
	| 50           | text/plain    | ReturnOfRetainerResponse  | IWG    | Regus | es-ES			  |
@regressionrealenvironment
Examples:
	| FileSizeInKb | SupportedType | correspondence            | tenant | brand | preferredLanguage |
	| 50           | text/plain    | ReturnOfRetainerResponse  | IWG    | Regus | en-GB             |

@QAT-69820
@regression
Scenario Outline: User creates correspondence using ReturnOfRetainerResponse template with meeting details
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
	| correspondence            | tenant | brand | preferredLanguage | organizer | location       |
	| ReturnOfRetainerResponse  | IWG    | Regus | es-ES             | TestUser  | Meeting Room99 |
@regressionrealenvironment
Examples:
	| correspondence            | tenant | brand | preferredLanguage | organizer | location       |
	| ReturnOfRetainerResponse  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-70039
@efile
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using ReturnOfRetainerResponse template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence            | brand | preferredLanguage |
	| ReturnOfRetainerResponse  | Regus | en-GB             |
	| ReturnOfRetainerResponse  | Regus | es-ES             |

@reportKey
Scenario Outline: User creates correspondence using ReportKeyContacts template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence            | brand | preferredLanguage |
	| ReportKeyContacts         | Regus | en-US             |

