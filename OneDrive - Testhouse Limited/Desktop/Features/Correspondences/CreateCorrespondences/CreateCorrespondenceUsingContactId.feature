@QAT-70326 @MP-4472
@retry(2)
Feature: Create Correspondence Using ContactId

@QAT-70327
@regressionlocal
Scenario Outline: QAT-70327 Correspondence is not created when user calls service without passing contactId or email in To line
	When The service is called to create subscription
	Given Generate subscription request
	Given User prepares request to send correspondence 'ValidCorrespondence_NoEmailContactId' file
	When User calls Correspondence service providing invalid request
	Then Service response status code should be 'BadRequest'
	And Two error message are returned in response stating <contactErrorMessage> and <emailErrorMessage>

Examples:
	| contactErrorMessage                                           | emailErrorMessage                                        |
	| "ContactId must be greater than 0 when Email is not provided" | "Email must be not empty when ContactId is not provided" |

@QAT-70328
@regressionlocal
Scenario: QAT-70328 Verify contact information data is synced with TitanDB
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription
	And User prepares correspondence request with contact id: <contactId>
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Verify if contact information is '<flag>' for contact Id <contactId>
	
Examples:
	| contactId | flag | lastSyncDate   |
	| 1118      | sync | now            |
	| 1119      | sync | null           |
	| 1120      | sync | before 10 days |
	| 8989      | sync | null           |

@QAT-70561
@regressionlocal
Scenario: QAT-70561 Correspondence is created when user calls service by passing invalid contactId in To line
	When The service is called to create subscription
	Given Recipient contact exists in database
	When User prepares correspondence request with contact id: <contactId>
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When The service is called to retrieve Correspondence status
	Then Correspondences statuses should be '<status>'
	And Correspondence details should be '<details>'
	
Examples:
	| contactId | status | details                       |
	| 242864145 | Failed | Contact information not found |
	| 1997      | Sent   | null                          |

@QAT-70679
@regressionlocal
Scenario: QAT-70679 Verify contact information data refresh frequency when last date sync is expired
	Given Delete contact information
	And Set contact information expiration time unit with '<timeUnit>' and value '<value>'
	And Recipient contact exists in Titan database
	And Set contact information: <contactId> last sync date '<timeUnit>' and value <deltaTime>
	And Save contact information in database
	When The service is called to create subscription
	And User prepares correspondence request with contact id: <contactId>
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Verify if contact information is '<flag>' for contact Id <contactId>
	
Examples:
	| timeUnit | value | deltaTime | contactId | flag |
	| Seconds  | 5     | 15        | 1111      | sync |
	| Minutes  | 10    | 20        | 1111      | sync |
	| Hours    | 1     | 2         | 1111      | sync |
	| Days     | 7     | 10        | 1111      | sync |
	| Weeks    | 2     | 14        | 1111      | sync |
	| Months   | 1     | 3         | 1111      | sync |

@QAT-70752
@regressionlocal
Scenario: QAT-70752 Verify contact information data refresh frequency when last date sync is not expired
	Given Delete contact information
	And Set contact information expiration time unit with '<timeUnit>' and value '<value>'
	And Recipient contact exists in Titan database
	And Set contact information: <contactId> last sync date '<timeUnit>' and value <deltaTime>
	And Save contact information in database
	When The service is called to create subscription
	And User prepares correspondence request with contact id: <contactId>
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When User call service to retrieve Correspondence data
	Then Verify if contact information is '<flag>' for contact Id <contactId>
	
	
Examples:
	| timeUnit | value | deltaTime | contactId | flag    |
	| Seconds  | 30    | 7         | 1112      | notSync |
	| Minutes  | 10    | 4         | 1113      | notSync |
	| Hours    | 2     | 1         | 1114      | notSync |
	| Days     | 7     | 5         | 1115      | notSync |
	| Weeks    | 2     | 9         | 1116      | notSync |
	| Months   | 2     | 1         | 1117      | notSync |