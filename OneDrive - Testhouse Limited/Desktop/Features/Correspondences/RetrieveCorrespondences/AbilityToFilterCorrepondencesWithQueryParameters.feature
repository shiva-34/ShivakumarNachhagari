@MP-1009 @MP-1619 @QAT-56621
@retry(2)
Feature: Ability to filter correspondences

	@QAT-56616
	@smoke
	@regression
	Scenario: User gets correctly filtered correspondences for provided array of correspondence Ids
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with list of correspondence ids
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '3'
		And All retrieved correspondence ids are present in filter

	Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |

	@QAT-56618
	@smoke
	@regression
	Scenario: User gets correctly filtered correspondences for provided email
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with email
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '3'
		And All retrieved correspondences have same email

	Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |


	@QAT-56619
	@smoke
	@regression
	Scenario: User gets correctly filtered correspondences for provided email and id
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with email and id
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '3'
		And All retrieved correspondences have same email

	Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |

	@QAT-56623
	@smoke
	@regression
	Scenario: User gets correct correspondence count for provided pagination parameters
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '10' correspondences
		When The service is called to filter Correspondences with '<pageSize>' and '<pageNumber>'
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '<count>'

		Examples: 
		| correspondence             | preferredLanguage | pageSize | pageNumber | count |
		| PasswordResetNotification  | en-GB             | 1	    | 1          | 1     |
		| PasswordResetNotification  | en-GB             | 1        | 10         | 1     |
		| PasswordResetNotification  | en-GB             | 10       | 1          | 10    |
		| PasswordResetNotification  | en-GB             | 10       | 2          | 0     |


	@QAT-56617
	@regression
	@regressionrealenvironment
	Scenario: User gets empty response for non-existing correspondence ids
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with list of non-existing ids
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '0'

	Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |

	@QAT-56622
	@regression
	@regressionrealenvironment
	Scenario: User gets bad request response for invalid correspondence ids
		When The service is called to create subscription	
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with list of invalid ids
		And Service to filter Correspondences is called
		Then Service response status code should be 'BadRequest'
		And Error 'is not valid' is returned for invalid id

	Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |

	@QAT-56620
	@smoke
	@regression
	Scenario: User gets empty response for non-existing email
		When The service is called to create subscription
		Given User prepares request to send correspondence '<correspondence>' on language '<preferredLanguage>'
		And Create '3' correspondences
		When The service is called to filter Correspondences with non-existing email
		And Service to filter Correspondences is called
		Then Service response status code should be 'OK'
		And List of retrieved correspondences should have count '0'

		Examples:
	| correspondence             | preferredLanguage |
	| PasswordResetNotification  | en-GB             |