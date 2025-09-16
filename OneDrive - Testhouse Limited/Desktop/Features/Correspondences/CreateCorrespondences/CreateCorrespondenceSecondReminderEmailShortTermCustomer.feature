@QAT-73317 @MP-5039
@retry(2)
Feature: Create Correspondence Second Reminder Email Short Term Customer

@QAT-73834
@regression
Scenario: User creates correspondence using SecondReminderEmailShortTermCustomer template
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
	And Correspondence should be branded correctly
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
	| correspondence                         | tenant | brand   | preferredLanguage |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | ar-SA             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | bg-BG             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | de-DE             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | el-GR             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | fr-FR             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | ka-GE             |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | zh-CN             |

@regressionrealenvironment	
Examples:
	| correspondence                         | tenant | brand   | preferredLanguage |
	|  SecondReminderEmailShortTermCustomer  | IWG    | Regus   | en-GB             |

@QAT-73835
@regression
@regressionrealenvironment
Scenario: User creates correspondence using SecondReminderEmailShortTermCustomer with file attachment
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
	| MaxrequestsizeInKb | SupportedType | correspondence						 | tenant | brand | preferredLanguage |
	| 50                 | text/plain    | SecondReminderEmailShortTermCustomer  | IWG    | Regus | en-GB       	  |

@QAT-73837
@regression
@regressionrealenvironment
Scenario: User creates correspondence using SecondReminderEmailShortTermCustomer template with meeting details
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
	| correspondence					    | tenant | brand  | preferredLanguage | organizer | location       |
	| SecondReminderEmailShortTermCustomer  | IWG    | Regus  | en-GB             | TestUser  | Meeting Room25 |