@MP-2360 @QAT-59142
@retry(2)
Feature: Ability to create Meeting / Event Invitation Correspondence

	@QAT-59549
	@smoke
	@regression
	Scenario: User can successfully create a correspondence that contains a meeting invite
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		Then The service is called to retrieve Correspondence status 'Sent'
		When User call service to retrieve Correspondence data
		Then Service response should have meeting details data '<organizer>', '<location>'
	
		Examples: 
		| correspondence            | tenant | brand | language      | organizer      | location       |
		| MeetingInvite			    |  IWG	 | Regus | en-GB		 | Test User      | Meeting Room 1 |
	
	@QAT-64932
	@regression
	@regressionrealenvironment
	Scenario: User successfully receives meeting invite in the email if correspondence is created by providing meeting invite details in the request
		When The service is called to create subscription	
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		And The service is called to retrieve Correspondence status 'Sent'
		When Generate email created event
		And Get Expected Email Subject successfully
		And User receives correspondence
		When User call service to retrieve Correspondence data
		Then Service response should have meeting details data '<organizer>', '<location>'

		Examples: 
		| correspondence			 | tenant | brand | language      | organizer	   | location       |
		| PasswordResetNotification	 |  IWG	  | Regus | en-GB		  | Test User      | Meeting Room 1 |

	@QAT-59551
	@smoke
	@regression
	Scenario: User can create correspondence successfully without providing meeting details 
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<language>' language
		And User does not provide meeting details in the request
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		And Verify correspondence data

		Examples: 
		| correspondence			| tenant | brand | language      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB |

	@QAT-59552
	@regression
	@regressionrealenvironment
	Scenario: User can not create correspondence if submitted meeting invite details are missing Organizer field in the request
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'
		And Error message ''Organizer' must not be empty.' is returned in the response

		Examples: 
		| correspondence            | tenant | brand | language      | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB		 | Meeting Room1 |

	@QAT-59796
	@regression
	@regressionrealenvironment
	Scenario: User can not create correspondence if submitted meeting invite details are missing Location field in the request
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'		
		And Error message ''Location' must not be empty.' is returned in the response		

		Examples: 
		| correspondence			| tenant | brand | language      | organizer    |
		| PasswordResetNotification |  IWG	 | Regus | en-GB		 | User         |

	@QAT-59795
	@regression
	@regressionrealenvironment
	Scenario: User can not create correspondence if submitted meeting invite details are missing From Date field in the request
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides '<organizer>', '<location>' and toDateHoursOffset: 31 for meeting details field without providing From Date field
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'		
		And Error message ''From Date' must not be empty.' is returned in the response	

		Examples: 
		| correspondence            | tenant | brand | language      | organizer | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB		 | User      | Meeting Room1 |

	@QAT-59557
	@regression
	@regressionrealenvironment
	Scenario: User can not create correspondence if submitted meeting invite details are missing To Date field in the request
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<language>' language
		And User provides '<organizer>', '<location>' and fromDateHoursOffset: 30 for meeting details field without providing To Date field
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'		
		And Error message ''To Date' must not be empty.' is returned in the response
		
		Examples: 
		| correspondence            | tenant | brand | language      | organizer | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB		 | User      | Meeting Room1 |

	@QAT-59553
	@regression
	@regressionrealenvironment
	Scenario: Correspondence can be created if Meeting invite deatils are provided in a way that start date is equal to end date
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 30 and toDateHoursOffset: 31
		When Correspondence is created with status 'Created'
		Then Correspondence status should be 'Queued'
		And CorrespondenceId is retrieved from response
		Then The service is called to retrieve Correspondence status 'Sent'
		When User call service to retrieve Correspondence data
		Then Service response should have meeting details data '<organizer>', '<location>'

		Examples: 
		| correspondence            | tenant | brand | language      | organizer      | location       |
		| MeetingInvite             |  IWG	 | Regus | en-GB		 | Test User      | Meeting Room 1 |

	@QAT-59554
	@regression
	@regressionrealenvironment
	Scenario: Correspondence can not be created if user provides Meeting invite where end date is earlier than start date
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' for tenant '<tenant>', brand '<brand>' on '<language>' language
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 31 and toDateHoursOffset: 30
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'
		And Error message 'ToDate must be greater than FromDate' is returned in the response

		Examples: 
		| correspondence            | tenant | brand | language  | organizer     | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB     | User          | Meeting Room1 |

	@QAT-59555
	@regression
	@regressionrealenvironment
	Scenario: Correspondence can not be created if user provides Meeting invite where start date is earlier than current datetime
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: -10 and toDateHoursOffset: 30
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'
		And Error message ''From Date' must be greater than' is returned in the response

		Examples: 
		| correspondence            | tenant | brand | language      | organizer | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB         | User      | Meeting Room1 |
		
	@QAT-59556
	@regression
	@regressionrealenvironment
	Scenario: Correspondence can not be created if user provides Meeting invite where end date is earlier than current datetime
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<language>'
		And User provides meeting details: organizer: '<organizer>', location: '<location>', fromDateHoursOffset: 31 and toDateHoursOffset: 30
		When User calls Correspondence service providing invalid request
		Then Service response status code should be 'BadRequest'
		And Error message 'ToDate must be greater than FromDate' is returned in the response

		Examples:
		| correspondence            | tenant | brand | language | organizer | location      |
		| PasswordResetNotification |  IWG	 | Regus | en-GB    | M Awais   | Meeting Room1 |