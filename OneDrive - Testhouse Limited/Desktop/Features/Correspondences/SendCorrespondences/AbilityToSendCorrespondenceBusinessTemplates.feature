@MP-706 @QAT-54521
@retry(2)
Feature: Ability to send correspondences within correct templates

	#Verify user receives expected email in case when Template exists, and template for provided Tenant, Brand and language exists
@QAT-59107
@regression
Scenario Outline: User receives correct correspondence when Template for provided tenant, brand and language exists
	When The service is called to create subscription
	Given User prepares to send correspondence '<correspondence>' on '<language>' language
	And User prepares tenant '<tenant>' brand '<brand>' language '<language>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Given Template for provided brand and language exists
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'with' calculated fields
	And Correspondence should be branded correctly

Examples:
	| correspondence            | tenant | brand | language |
	| PasswordResetNotification | IWG    | Regus | fr-FR    |
	| CardRejectedNotification  | IWG    | Regus | fr-FR    |
@smoke
Examples:
	| correspondence            | tenant | brand | language |
	| PasswordResetNotification | IWG    | Regus | en-GB    |
	| CardRejectedNotification  | IWG    | Regus | en-GB    |

	#Verify template fallback in case template for provided language does not exist 
	#User will receive default template for provided tenant and brand on English language in that case
@QAT-59108
@regression
@regressionrealenvironment
Scenario Outline: User receives correct correspondence when Template for provided language does not exist
	When The service is called to create subscription
	Given User prepares to send correspondence '<correspondence>' on '<languageOfReceivedCorrespondence>' language
	And User prepares tenant '<tenant>' brand '<brand>' language '<language>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Given Template for provided language does not exist
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<languageOfReceivedCorrespondence>' 'with' calculated fields
	And Correspondence should be branded correctly

Examples:
	| correspondence                             | tenant | brand | languageOfReceivedCorrespondence | language |
	| PasswordResetNotification                  | IWG    | Regus | en-GB                            | de-DE    |
	| CardRejectedNotification                   | IWG    | Regus | en-GB                            | de-DE    |

	

	#Verify template fallback in case template for provided brand does not exist 
	#User will receive default email for provided template on provided lang in that case
	#Scenario to verify that template fallback feature favors language instead of brand
@QAT-59109
@regression
Scenario: User receives correct correspondence when Template for provided brand does not exist
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares to send correspondence '<correspondence>' on '<language>' language
	And User prepares tenant '<tenant>' brand '<brand>' language '<language>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Given There is no existing template for provided correspondence brand
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'with' calculated fields
	And Correspondence should not be branded

Examples:
	| correspondence            | tenant | brand  | language |
	| PasswordResetNotification | IWG    | Raegus | fr-FR    |
	| CardRejectedNotification  | IWG    | Raegus | fr-FR    |
@regressionrealenvironment
Examples:
	| correspondence                             | tenant | brand  | language |
	| PasswordResetNotification                  | IWG    | Raegus | en-GB    |
	| CardRejectedNotification                   | IWG    | Raegus | en-GB    |


	#Verify template fallback in case template for provided tenant does not exist 
	#User will receive default email for provided template on provided lang in that case
	#Scenario to verify that template fallback feature favors language instead of tenant
@QAT-64930
@regression
Scenario: User receives correct correspondence when Template for provided tenant does not exist
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares to send correspondence '<correspondence>' on '<language>' language
	And User prepares tenant '<tenant>' brand '<brand>' language '<language>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Given There is no existing template for provided correspondence brand
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'with' calculated fields
	And Correspondence should not be branded

Examples:
	| correspondence            | tenant | brand | language |
	| PasswordResetNotification | IWWG   | Regus | fr-FR    |
	| CardRejectedNotification  | IWWG   | Regus | fr-FR    |
@regressionrealenvironment
Examples:
	| correspondence                             | tenant | brand | language |
	| PasswordResetNotification                  | IWWG   | Regus | en-GB    |
	| CardRejectedNotification                   | IWWG   | Regus | en-GB    |
		


	#Verify template fallback in case template for provided tenant and language does not exist 
	#User will receive default template on English language in that case
@QAT-64931
@regression
@regressionrealenvironment
Scenario: User receives correct correspondence when Template for provided tenant and language does not exist
	When The service is called to create subscription
	Given User prepares to send correspondence '<correspondence>' on '<languageOfReceivedCorrespondence>' language
	And User prepares tenant '<tenant>' brand '<brand>' language '<language>' for request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	Given Template for provided language does not exist
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<languageOfReceivedCorrespondence>' 'with' calculated fields
	And Correspondence should not be branded

Examples:
	| correspondence            | tenant | brand | languageOfReceivedCorrespondence | language |
	| PasswordResetNotification | IWWG   | Regus | en-GB                            | de-DE    |
	| CardRejectedNotification  | IWWG   | Regus | en-GB                            | de-DE    |


	#Verify case when we dont have template for provided template name
	#User should receive raw data without any template in this case
@QAT-59110
@regression
@regressionrealenvironment
Scenario Outline: User receives email with just raw data and without any template if template name provided in the request does not exist
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<language>' language
	And There is no existing template for provided template name
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	When User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'with' calculated fields

Examples:
	| correspondence | tenant | brand | language |
	| NoTemplate     | IWG    | Regus | en-GB    |
	| NoTemplate     | IWG    | Regus | fr-FR    |


@QAT-66029
@regression
@regressionrealenvironment
Scenario: User receives correct correspondence when Template has all Calculated fields
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'with' calculated fields

Examples:
	| correspondence                             | language |
	| PasswordResetNotification                  | en-GB    |
	| CardRejectedNotification                   | en-GB    |
	| NoTemplate                                 | en-GB    |

	#Verify case whenTemplate does not have all Calculated fields

@QAT-66030
@regression
Scenario: User does not receive correct correspondence when Template does not have all Calculated fields
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	And User removes Calculated fields for template '<correspondence>' from request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'without' calculated fields

Examples:
	| correspondence                             | language |
	| CardRejectedNotification                   | fr-FR    |
	| NoTemplate                                 | en-GB    |
	| MeetingRoomsOnlineActivation               | en-GB    |
	| PaymentConfirmation                        | en-GB    |
	| PaymentCardEmails                          | en-GB    |
	| MyRegusPasswordReset                       | en-GB    |
	| CollectionLetters                          | it-IT    |
	| TitanVirtualOfficeRenewal                  | en-GB    |
	| TitanVirtualOfficeRenewalPivotal           | en-GB    |
	| SampleTemplate                             | en-GB    |
	| MembershipWelcome                          | en-US    |
	| RenewalPriceRequest                        | fr-CA    |
	| UnsuccessfulReferral                       | en-US    |
	| ContractAPIEmail                           | en-GB    |
	| ContractAPIRenewalEmail                    | en-US    |
	| ContractAPIInternalMoveEmail               | en-GB    |
	| ThankYouReferral	                         | en-US    |
	| FilesNotLoadedToFTPNotification			 | en-GB    |
	| PaymentRequestAckErrorEmail				 | en-US    |
	| IntelligentNetworkRegistration			 | en-GB    |
	| InitialInvoiceLTOVO						 | en-GB    |
	| AdditionalRecurringServices				 | en-GB    |
	| PaymentCardExpirationReminderEmail		 | en-GB    |
	| ImmediateInvoice							 | it-IT    |
	| ManualCreditCompleteEmail					 | en-GB    |

@regressionrealenvironment
Examples:
	| correspondence            | language |
	| PasswordResetNotification | en-GB    |
	| InvitationEmail           | en-GB    |

@QAT-72915
@regression
Scenario: User does not receive correct correspondence when Template does not have all Calculated field
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	And User removes Calculated fields for template '<correspondence>' from request
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And Update the expected email subject
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<language>' 'without' calculated fields

Examples:
	| correspondence                             | language |
	| ReturnOfRetainerEmail			             | en-GB    |
	| ReturnOfPartialRetainerEmail	             | en-GB    |
	
@QAT-66933
@regression
@regressionrealenvironment
Scenario: User receives correct correspondence when Template does not have From sender information
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	And User update From section
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User call service to retrieve Correspondence data
	Then Correspondence has rendered dynamically From

Examples:
	| correspondence            | language |
	| PasswordResetNotification | en-GB    |
	| CardRejectedNotification  | fr-FR    |

@QAT-66934
@regression
@regressionrealenvironment
Scenario: User receives correct correspondence when Template does not have ReplyTo sender information
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' on language '<language>'
	And User update ReplyTo section
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	Then CorrespondenceId is retrieved from response successfully
	And The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Get Expected Email Subject successfully
	And User call service to retrieve Correspondence data
	Then Correspondence has rendered dynamically ReplyTo

Examples:
	| correspondence            | language |
	| PasswordResetNotification | en-GB    |
	| CardRejectedNotification  | fr-FR    |