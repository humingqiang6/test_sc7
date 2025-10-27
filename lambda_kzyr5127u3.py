def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The runtime information of the Lambda function
        
    Returns:
        dict: A response object with a success message
    """
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }


# Example usage for testing locally
if __name__ == "__main__":
    # Simulate event and context for local testing
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(result)