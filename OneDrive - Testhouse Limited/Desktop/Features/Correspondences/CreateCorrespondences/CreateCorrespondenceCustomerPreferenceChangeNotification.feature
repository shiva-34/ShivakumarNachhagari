@QAT-68868 @MP-4958
@retry(2)
Feature: Create Correspondence Customer Preference Change Notification

@QAT-68870
@regression
Scenario Outline: QAT-68870 User creates correspondence using CustomerPreferenceChangeNotification template with meeting details and language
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
	| correspondence                       | tenant | brand | preferredLanguage | organizer | location       | correspondenceTemp                     |
	| CustomerPreferenceChangeNotification | IWG    | Regus | fr-FR			    | TestUser  | Meeting Room99 | CustomerPreferenceChangeNotificationFR |
@regressionrealenvironment
Examples:	
	| correspondence                       | tenant | brand | preferredLanguage | organizer | location       | correspondenceTemp                     |
	| CustomerPreferenceChangeNotification | IWG    | Regus | en-GB			    | TestUser  | Meeting Room99 | CustomerPreferenceChangeNotification   |

@QAT-68871
@regression
Scenario Outline: QAT-68871 User creates correspondence using CustomerPreferenceChangeNotification template without meeting details and language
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
	| correspondence                       | tenant | brand | preferredLanguage |
	| CustomerPreferenceChangeNotification | IWG    | Regus | fr-FR             |
@regressionrealenvironment
Examples:
	| correspondence                       | tenant | brand | preferredLanguage |
	| CustomerPreferenceChangeNotification | IWG    | Regus | en-GB			    |


@QAT-68872
@regression
@regressionrealenvironment
Scenario: QAT-68872 User creates correspondence using CustomerPreferenceChangeNotification template with meeting details and file attachment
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
	| FileSizeInKb | SupportedType | correspondence                       | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | CustomerPreferenceChangeNotification | IWG    | Regus | en-GB			 | TestUser  | Meeting Room99 |

@QAT-69023
@regression
@regressionrealenvironment
Scenario: QAT-69023 User does not receive correct correspondence when Template does not have all Calculated fields
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	And User removes Calculated fields for template '<correspondence>' from request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'without' calculated fields

Examples:
	| correspondence                       | language |
	| CustomerPreferenceChangeNotification | en-GB    |