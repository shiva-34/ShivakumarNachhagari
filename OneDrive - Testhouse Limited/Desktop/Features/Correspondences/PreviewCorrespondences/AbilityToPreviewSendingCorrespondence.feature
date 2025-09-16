@QAT-72360 @MP-5553
@retry(2)
Feature: Ability to previews correspondence before sending

@QAT-72731
@regression
Scenario: User previews correspondence before sending
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	When Correspondence preview is created with status 'Created'
	Then Verify correspondence preview '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields

Examples:
	| correspondence                             | tenant | brand | preferredLanguage |
	| ThankYouReferral                           | IWG    | Regus | en-GB             |
	| AccountReinstatmentEmail                   | IWG    | Regus | en-US             |
	| BookingMovedToAccomodateOSAEmail           | IWG    | Regus | en-GB             |
	| ContractAPIEmail				          	 | IWG    | Regus | en-GB             |
	| ContractAPIInternalMoveEmail               | IWG    | Regus | en-GB             |
	| CustomerPreferenceChangeNotification       | IWG    | Regus | fr-FR			  |
	| InvitationEmail                            | IWG    | Regus | ar-SA             |
	| InvoiceBoletoDetailUpdateEmail             | IWG    | Regus | en-GB             |
	| MeetingRoomsOnlineActivation               | IWG    | Regus | nl-NL			  |
	| MembershipWelcome                          | IWG    | IWG   | en-US             |
	| MyRegusPasswordReset                       | IWG    | Regus | fr-FR		      |
	| PaymentCardEmails                          | IWG    | Regus | fr-FR    	      |
	| PaymentConfirmation                        | IWG    | Regus | en-GB			  |
	| PaymentMethodChangedNotificationToCustomer | IWG    | IWG | de-DE             |
	| RenewalPriceRequest                        | IWG    | Regus | en-GB			  |
	| ReturnOfRetainerResponse                   | IWG    | Regus | ar-AE             |
	| SampleTemplate                             | IWG    | Regus | ka-GE             |
	| TitanVirtualOfficeRenewal                  | IWG    | Regus | fr-FR             |
	| TitanVirtualOfficeRenewalPivotal           | IWG    | Regus | tr-TR             |
	| UnsuccessfulReferral                       | IWG    | Regus | en-US             |

@QAT-72732
@regression
Scenario: User previews correspondence before sending without calculated fields
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	When Correspondence preview is created with status 'Created'
	Then Verify correspondence preview '<correspondence>' on language '<preferredLanguage>' 'without' calculated fields
	
Examples:
	| correspondence                                   | tenant | brand | preferredLanguage |
	| EmailAddressRemoved                              | IWG    | Regus | en-GB             |
	| VOAutoIncreaseRenewalWithMembershipConfirmation  | IWG    | Regus | fr-FR             |
	| ContractAPIInvoiceEmail                          | IWG    | Regus | en-GB             |
	| ContractApiPaymentEmail                          | IWG    | Regus | en-US             |
	| EInvoiceIndiaGSTStatusUpdatedEmail               | IWG    | Regus | en-US             |
	| EmailAddressRemoved                              | IWG    | IWG   | zh-CN             |
	| InvalidGSTEmail                                  | IWG    | Regus | en-GB             |
	| InvoiceBoletoEmail                               | IWG    | Regus | pt-BR				|
	| MTMIncreasePricingConfirmationEmail              | IWG    | Regus | bg-BG             |
	| PaymentLegalFolio                                | IWG    | Regus | es-MX			    |
	| WelcomeNewMyRegusUser                            | IWG    | Regus | fr-FR			    |

@QAT-72733
@regression
Scenario: User previews correspondence before sending for OverdueNotice email template
	Given Recipient contact exists in database
	When The service is called to create subscription
	Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<preferredLanguage>' language
	And User provides letter level '<letterLevel>' for request
	When Correspondence preview is created with status 'Created'
	Then Verify correspondence preview '<correspondence><letterLevel>' on language '<preferredLanguage>' 'with' calculated fields
	
Examples:
	| correspondence | letterLevel | tenant | brand | preferredLanguage |
	| OverdueNotice  | 1           | IWG    | Regus | it-IT             |