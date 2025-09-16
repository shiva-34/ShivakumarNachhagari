@QAT-70846
@retry(2)
Feature: Ability to retry sending correspondence

@QAT-70845
@regression
Scenario: User retry sending correspondences based on filter criteria
	Given Recipient contact exists in database
	And Recipient contact exists in Titan database
	When The service is called to create subscription
	Given The attachment file size is 50
	And The attachment file content type is 'text/plain'
	When The service is called to upload attachment file
	Then Service response status code should be 'Created'
	And Unique attachment reference is retrieved successfully
	Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
	And User provides meeting details: organizer: 'Test User', location: 'Meeting Room 99', fromDateHoursOffset: 30 and toDateHoursOffset: 31
	And User add attachment reference to correspondence request
	And Create '2' correspondences
	Given Get correspondence id from collection
	Then The service is called to retrieve Correspondence status 'Sent'
	Given User prepares to retry to send correspondence with filter parameter '<filterParameter>'
	When User retry sending correspondence with status 'OK'
	Then Verify retry status for correspondences
	When Generate email created event
	And Get Expected Email Subject successfully
	And User receives correspondence
Examples:	
	| filterParameter            | correspondence            | preferredLanguage |
	| latestCorrespondenceStatus | ReturnOfRetainerResponse  | en-GB             |

@regressionrealenvironment
Examples:	
	| filterParameter            | correspondence            | preferredLanguage |
	| preferredLanguage          | ReturnOfRetainerResponse  | en-GB             |
	| templateName               | ReturnOfRetainerResponse  | en-GB             |
	| tenantName                 | ReturnOfRetainerResponse  | en-GB             |
	| brandName                  | ReturnOfRetainerResponse  | en-GB             |
	| attachmentName             | ReturnOfRetainerResponse  | en-GB             |
	| meetingOrganizer           | ReturnOfRetainerResponse  | en-GB             |
	| meetingLocation            | ReturnOfRetainerResponse  | en-GB             |
	| all					     | ReturnOfRetainerResponse  | en-GB             |
