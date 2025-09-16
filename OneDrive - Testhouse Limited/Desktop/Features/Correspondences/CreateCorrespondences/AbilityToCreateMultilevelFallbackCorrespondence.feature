@MP-11668
@retry(2)
Feature: Ability to create Multilevel fallback correspondence
@QAT-85458
@regression
@regressionrealenvironment
Scenario: User creates correspondence and verifies Multilevel fallback correspondence
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription		
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	When Correspondence is created with status 'Created'
	Then Correspondence status should be 'Queued'
	And CorrespondenceId is retrieved from response successfully
	And Correspondence is saved to the database successfully
	Then The service is called to retrieve Correspondence status 'Sent'
	When Generate email created event
	And Verify email subject in language '<fallbackLanguage>'
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<fallbackLanguage>' 'with' calculated fields
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'	
	
Examples:
| correspondence    | tenant | brand | preferredLanguage | fallbackLanguage |
| CrmNoAnswerDayOne | IWG    | Regus | en-UT             | en-US            |