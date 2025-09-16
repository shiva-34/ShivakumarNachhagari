@QAT-72053 @MP-5885

@retry(2)
Feature: Create Correspondence VO Auto Increase Renewal With Membership Confirmation

@QAT-72054
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalWithMembershipConfirmation template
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
	And Prepare expected email content date format for template '<correspondence>'
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'

	Examples:
	| correspondence                                   | tenant | brand | preferredLanguage |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | en-GB             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | fr-FR             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | bg-BG             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | de-DE             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | zh-CN             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | el-GR             |

@QAT-72055
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalWithMembershipConfirmation template with file attachment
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
	| FileSizeInKb | SupportedType | correspondence                                   | tenant | brand | preferredLanguage |
	| 50           | text/plain    | VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | en-GB             |

@QAT-72056
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalWithMembershipConfirmation template with meeting details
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
		And Prepare expected email content date format for template '<correspondence>'
		Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
		When User call service to retrieve Correspondence data
		Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
		And Service response should have meeting details data '<organizer>', '<location>'
	
	Examples:
	| correspondence                                   | tenant | brand | preferredLanguage | organizer | location       |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-72057
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalWithMembershipConfirmation template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
	Examples:
	| correspondence                                   | brand     | preferredLanguage |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | Regus     | en-GB             |