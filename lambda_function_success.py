import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event object passed to the Lambda function
    context: The context object passed to the Lambda function
    
    Returns:
    dict: A response object with a success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'ok'
        })
    }
    
    return response


# Example usage (this would be handled by AWS Lambda infrastructure)
if __name__ == "__main__":
    # Simulate a test event
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))