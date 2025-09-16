@QAT-71061 @MP-5996
@retry(2)
Feature: Create Correspondence Membership Welcome

@QAT-71062
@regression
@regressionrealenvironment
Scenario: User creates correspondence using MembershipWelcome template with meeting details and language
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
	| correspondence    | tenant | brand | preferredLanguage | organizer | location       | fromDate                 | toDate                   |
	| MembershipWelcome | IWG    | IWG   | en-US             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | IWG   | ar-SA             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | IWG   | fr-FR             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | IWG   | bg-BG             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | IWG   | de-DE             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | IWG   | zh-CN             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | Regus | el-GR             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | Regus | ka-GE             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | Regus | tr-TR             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | Regus | it-IT             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
	| MembershipWelcome | IWG    | Regus | fi-FI             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |

@QAT-71064
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using MembershipWelcome template without meeting details and language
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
	
	| correspondence    | tenant | brand | preferredLanguage |
	| MembershipWelcome | IWG    | IWG   | en-US             |

@QAT-71065
@regression
@regressionrealenvironment
Scenario: User creates correspondence using MembershipWelcome template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence    | tenant | brand | preferredLanguage | organizer | location       | fromDate                 | toDate                   |
	| 50           | text/plain    | MembershipWelcome | IWG    | IWG   | en-US             | TestUser  | Meeting Room99 | 2024-03-20T12:00:00.000Z | 2024-03-21T14:15:00.000Z |
