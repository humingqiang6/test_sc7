from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!'
    }
    return render(request, 'sample_template.html', context)

# Alternative view with basic response
def hello_view(request):
    return HttpResponse("Hello, Django!")