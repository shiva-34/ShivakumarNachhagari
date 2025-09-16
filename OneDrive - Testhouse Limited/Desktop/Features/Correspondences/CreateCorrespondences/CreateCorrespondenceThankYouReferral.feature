@QAT-72017 @MP-6013 @MP-6014 @MP-6019
@retry(2)
Feature: Create Correspondence Thank You Referral

@QAT-72018
@regression
Scenario Outline: User creates correspondence using ThankYouReferral template with meeting details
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
	| correspondence   | tenant | brand     | preferredLanguage | organizer | location       |
	| ThankYouReferral | IWG    | Regus     | en-US             | TestUser  | Meeting Room99 |

@QAT-72019
@regression
@regressionrealenvironment
Scenario Outline: User creates correspondence using ThankYouReferral template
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
	| correspondence   | tenant | brand     | preferredLanguage |
	| ThankYouReferral | IWG    | Regus     | en-US             |
	| ThankYouReferral | IWG    | No18      | ar-SA             |
	| ThankYouReferral | IWG    | Signature | fr-FR             |
	| ThankYouReferral | IWG    | Spaces    | bg-BG             |
	| ThankYouReferral | IWG    | HQ        | de-DE             |
	| ThankYouReferral | IWG    | IWG       | zh-CN             |
	| ThankYouReferral | IWG    | Basepoint | el-GR             |
	| ThankYouReferral | IWG    | BizDojo   | ka-GE             |
	| ThankYouReferral | IWG    | HQ        | th-TH             |
	| ThankYouReferral | IWG    | HQ        | he-IL             |


@QAT-72020
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ThankYouReferral template with meeting details and file attachment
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
	
	| FileSizeInKb | SupportedType | correspondence   | tenant | brand | preferredLanguage | organizer | location       |
	| 50           | text/plain    | ThankYouReferral | IWG    | Regus | en-GB             | TestUser  | Meeting Room99 |

@QAT-72021
@efile
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ThankYouReferral template for the post send actions
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Then Post send action status should be 'Processed'
	And Verify that post processing action efile upload for correspondence has been 'Processed'
	
Examples:
	| correspondence   | brand     | preferredLanguage |
	| ThankYouReferral | Regus     | en-GB             |
	| ThankYouReferral | No18      | en-GB             |
	| ThankYouReferral | HQ        | en-GB             |
	| ThankYouReferral | Signature | en-GB             |
	| ThankYouReferral | Spaces    | en-GB             |
	| ThankYouReferral | IWG       | en-GB             |
	| ThankYouReferral | Bizdojo   | en-GB             |
	| ThankYouReferral | Basepoint | en-GB             |