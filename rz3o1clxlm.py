from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with additional logic
def another_view(request):
    """
    Another example of a Django view with more complex logic
    """
    # Some processing logic could go here
    data = {
        'page_title': 'Welcome',
        'message': 'Hello from Django!',
        'features': [
            {'name': 'Fast', 'description': 'Built for performance'},
            {'name': 'Secure', 'description': 'Security best practices'},
            {'name': 'Scalable', 'description': 'Grows with your needs'}
        ]
    }
    
    return render(request, 'another_template.html', data)