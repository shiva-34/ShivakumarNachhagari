@QAT-73188 @MP-5878
@retry(2)
Feature: Create Correspondence VO Auto Increase Renewal Confirmation

@QAT-73189
@regression
Scenario Outline: User creates correspondence using VOAutoIncreaseRenewalConfirmation template with meeting details and language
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
	And Prepare expected email content date format for template '<correspondence>'
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	| correspondence                    | tenant | brand | preferredLanguage | organizer | location       |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | fr-FR             | TestUser  | Meeting Room99 |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | bg-BG             | TestUser  | Meeting Room99 |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | de-DE             | TestUser  | Meeting Room99 |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | zh-CN             | TestUser  | Meeting Room99 |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | el-GR             | TestUser  | Meeting Room99 |

@QAT-73190
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using VOAutoIncreaseRenewalConfirmation template without meeting details and language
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
	| correspondence                    | tenant | brand | preferredLanguage |
	| VOAutoIncreaseRenewalConfirmation | IWG    | Regus | en-GB             |


@QAT-73191
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalConfirmation template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence                    | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | VOAutoIncreaseRenewalConfirmation | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-73192
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using VOAutoIncreaseRenewalConfirmation template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
Examples:
	| correspondence                    | brand     | preferredLanguage |
	| VOAutoIncreaseRenewalConfirmation | Regus     | en-GB             |
