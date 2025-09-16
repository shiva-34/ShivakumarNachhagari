@MP-10585 @QAT-77082
@retry(2)
Feature: Create Correspondence Log In To Your Online Account

@QAT-81331
@regression
@regressionrealenvironment
Scenario: User creates correspondence using LogInToYourOnlineAccount template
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
	And Verify email links for template '<correspondence>', brand '<brand>' and template sub type ''
	When User call service to retrieve Correspondence data
	Then Service response should have '<correspondence>', '<tenant>', '<brand>', '<preferredLanguage>'
	
Examples:
| correspondence		           | tenant | brand                | preferredLanguage |
| LogInToYourOnlineAccount		   | IWG    | Regus				   | es-ES             |
| LogInToYourOnlineAccount		   | IWG    | Basepoint 		   | de-DE             |
| LogInToYourOnlineAccount		   | IWG    | BizDojo			   | fr-FR             |
| LogInToYourOnlineAccount		   | IWG    | Central Working	   | ar-SA             |
| LogInToYourOnlineAccount		   | IWG    | Copernico			   | bg-BG             |
| LogInToYourOnlineAccount		   | IWG    | HQ				   | zh-CN             |
| LogInToYourOnlineAccount		   | IWG    | No18				   | ka-GE             |
| LogInToYourOnlineAccount		   | IWG    | Open Office		   | el-GR             |
| LogInToYourOnlineAccount		   | IWG    | Stop and Work		   | he-IL             |
| LogInToYourOnlineAccount		   | IWG    | The Engine Room	   | pt-PT             |
| LogInToYourOnlineAccount		   | IWG    | Signature			   | tr-TR             |
| LogInToYourOnlineAccount		   | IWG    | Spaces			   | nl-NL             |
| LogInToYourOnlineAccount		   | IWG    | The Clubhouse		   | it-IT             |
| LogInToYourOnlineAccount		   | IWG    | The Office Operators | ja-JP             |
| LogInToYourOnlineAccount		   | IWG    | IWG				   | en-GB             |

