@QAT-73317 @MP-4623

@retry(2)
Feature: Create Correspondence Short Stay Confirmation

@QAT-73982
@regression
Scenario: User creates correspondence using ShortStayConfirmation template
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<baseSaleStatus>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And Update the expected email subject for correspondence '<correspondence><baseSaleStatus>' 'with' calculated fields
	And User receives correspondence
	Then Verify correspondence '<correspondence><baseSaleStatus>' on language '<preferredLanguage>' 'with' calculated fields
	And Correspondence should be branded correctly
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'

Examples:
	| correspondence        | tenant | brand | preferredLanguage | baseSaleStatus |
	| ShortStayConfirmation | IWG    | Regus | ar-SA             | CO             |
	| ShortStayConfirmation | IWG    | Regus | ar-SA             | PR             |
	| ShortStayConfirmation | IWG    | Regus | ar-SA             | CA             |
	| ShortStayConfirmation | IWG    | Regus | bg-BG             | CO             |
	| ShortStayConfirmation | IWG    | Regus | bg-BG             | PR             |
	| ShortStayConfirmation | IWG    | Regus | bg-BG             | CA             |
	| ShortStayConfirmation | IWG    | Regus | de-DE             | CO             |
	| ShortStayConfirmation | IWG    | Regus | de-DE             | PR             |
	| ShortStayConfirmation | IWG    | Regus | de-DE             | CA             |
	| ShortStayConfirmation | IWG    | Regus | el-GR             | CO             |
	| ShortStayConfirmation | IWG    | Regus | el-GR             | PR             |
	| ShortStayConfirmation | IWG    | Regus | el-GR             | CA             |
	| ShortStayConfirmation | IWG    | Regus | fr-FR             | CO             |
	| ShortStayConfirmation | IWG    | Regus | fr-FR             | PR             |
	| ShortStayConfirmation | IWG    | Regus | fr-FR             | CA             |
	| ShortStayConfirmation | IWG    | Regus | ka-GE             | CO             |
	| ShortStayConfirmation | IWG    | Regus | ka-GE             | PR             |
	| ShortStayConfirmation | IWG    | Regus | ka-GE             | CA             |
	| ShortStayConfirmation | IWG    | Regus | zh-CN             | CO             |
	| ShortStayConfirmation | IWG    | Regus | zh-CN             | PR             |
	| ShortStayConfirmation | IWG    | Regus | zh-CN             | CA             |

@regressionrealenvironment	
Examples:
	| correspondence        | tenant | brand | preferredLanguage | baseSaleStatus |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | CO             |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | PR             |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | CA             |

@QAT-73983
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ShortStayConfirmation with file attachment
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given Attachment file is selected for upload
	And The attachment file size is <MaxrequestsizeInKb>
	And The attachment file content type is '<SupportedType>'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<baseSaleStatus>' for request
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
	| MaxrequestsizeInKb | SupportedType | correspondence        | tenant | brand | preferredLanguage | baseSaleStatus |
	| 50                 | text/plain    | ShortStayConfirmation | IWG    | Regus | en-GB             | CO             |
	| 50                 | text/plain    | ShortStayConfirmation | IWG    | Regus | en-GB             | PR             |
	| 50                 | text/plain    | ShortStayConfirmation | IWG    | Regus | en-GB             | CA             |

@QAT-73984
@regression
@regressionrealenvironment
Scenario: User creates correspondence using ShortStayConfirmation template with meeting details
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides letter level '<baseSaleStatus>' for request
	And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And Update the expected email subject for correspondence '<correspondence><baseSaleStatus>' 'with' calculated fields
	And User receives correspondence
	Then Verify correspondence '<correspondence><baseSaleStatus>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	And Service response should have meeting details data '<organizer>', '<location>'
	
Examples:
	
	| correspondence        | tenant | brand | preferredLanguage | baseSaleStatus | organizer | location       |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | CO             | TestUser  | Meeting Room25 |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | PR             | TestUser  | Meeting Room25 |
	| ShortStayConfirmation | IWG    | Regus | en-GB             | CA             | TestUser  | Meeting Room25 |