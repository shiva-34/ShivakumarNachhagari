@QAT-70324
@retry(2)
Feature: Ability to Upload Attachments

	@QAT-54549
	@smoke
	@regression
	Scenario Outline: QAT-54549 User can upload attachment file when user calls service with allowed size and content type
		When The service is called to create subscription	
		Given Attachment file is selected for upload
		And The attachment file size is <FileSizeInMb>
		And The attachment file content type is '<SupportedType>'
		When The service is called to upload attachment file
		Then Service response status code should be 'Created'
		And Unique attachment reference is retrieved

		Examples:
		| FileSizeInMb | SupportedType														|
		| 5            | text/plain															|
		| 5            | application/pdf													|
		| 5            | text/csv															|
		| 1            | application/vnd.ms-excel											|
		| 1            | application/vnd.openxmlformats-officedocument.spreadsheetml.sheet	|

	
	@QAT-55704
	@regression
	@regressionrealenvironment
	Scenario Outline: QAT-55704 User can not upload attachment file when user calls service with unallowed content type
		When The service is called to create subscription
		Given Attachment file is selected for upload
		And The attachment file size is <FileSizeInKb>
		And The attachment file content type is '<UnsupportedType>'
		When The service is called to upload attachment files
		Then Service response status code should be 'BadRequest'
		And Detailed message is returned in response stating <ErrorMessage>

	Examples:
		| FileSizeInKb | UnsupportedType | ErrorMessage																																																|
		| 50           | text/html       | "Provided content type text/html is not allowed. Allowed content types: application/pdf,text/plain,text/csv,application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet." |

	
	@QAT-55716
	@regression
	@regressionrealenvironment
	Scenario Outline: QAT-55716 User can not upload multiple attachment files when user calls service with unallowed content type
		When The service is called to create subscription
		Given Attachment file is selected for upload
		And The attachment file size is <FileSizeInKb>
		And The attachment file content type is '<UnsupportedTypes>'
		When The service is called to upload attachment file
		Then Service response status code should be 'BadRequest'
		And Detailed message is returned in response stating <ErrorMessage>

	Examples:
		| FileSizeInKb | UnsupportedTypes       | ErrorMessage																																															   |
		| 50           | text/html, text/html   | "Provided content type text/html is not allowed. Allowed content types: application/pdf,text/plain,text/csv,application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet." |


	@QAT-55705
	@regression
	@regressionrealenvironment
	Scenario Outline: QAT-55705 User can not upload attachment file when user calls service with unallowed size
		When The service is called to create subscription	
		Given Attachment file is selected for upload
		And The attachment file size is <FileSizeInMb>
		And The attachment file content type is '<SupportedType>'
		When The service is called to upload unallowed attachment size file
		Then Verify attachment unallowed size error message

	Examples:
		| FileSizeInMb  | SupportedType |
		| 21            | text/plain    |


	@QAT-55706
	@regression
	@regressionrealenvironment
	Scenario Outline: QAT-55706 User can upload multiple attachment files when user calls service with allowed size
		When The service is called to create subscription
		Given Multiple attachment files are selected for upload
		And The attachment files size is <FileSizeInKb>
		And The attachment files content type is '<SupportedTypes>'
		When The service is called to upload attachment file
		Then Service response status code should be 'Created'
		And Unique attachment references are retrieved

	Examples:
		| FileSizeInKb | SupportedTypes                |
		| 25           | text/plain, application/pdf   |


	@QAT-55715
	@regression
	@regressionrealenvironment
	Scenario Outline: QAT-55715 User can not upload multiple attachment files when user calls service with unallowed size
		When The service is called to create subscription
		Given Multiple attachment files are selected for upload
		And The attachment files size is <UnallowedSizeInMb>
		And The attachment file content type is '<SupportedTypes>'
		When The service is called to upload unallowed attachment size file
		Then Verify attachment unallowed size error message

	Examples:
		| UnallowedSizeInMb  | SupportedTypes           |
		| 11				 | text/plain, text/plain   |