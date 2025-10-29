from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A Django view that renders a template
    """
    # Context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django View!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view with different template
    """
    context = {
        'page_title': 'About Us',
        'content': 'This is the about page content.'
    }
    
    return render(request, 'about_template.html', context)