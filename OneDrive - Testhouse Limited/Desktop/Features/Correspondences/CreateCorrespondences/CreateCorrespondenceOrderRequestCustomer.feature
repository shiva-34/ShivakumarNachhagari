 @MP-10677 @QAT-81688
 Feature: Create Correspondence Order Request Customer


@QAT-81689
@regression
@regressionrealenvironment
Scenario: User creates correspondence using OrderRequestCustomer template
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
	And Get Expected Email Subject successfully
	And User receives correspondence
	Then Verify correspondence '<correspondence>' on language '<preferredLanguage>' 'with' calculated fields
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
| correspondence		 | tenant | brand    | preferredLanguage |
| OrderRequestCustomer   | IWG    | Regus	 | en-US             |
