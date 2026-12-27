from django.shortcuts import render

# Compteur de vues en mémoire (équivalent du @Component côté Spring)
class AppStats:
    def __init__(self):
        self.view_count = 0

    def increment(self):
        self.view_count += 1

# Instance unique, créée au chargement du module
counter = AppStats()

def index(request):
    # On utilise l'instance unique
    counter.increment()

    context = {
        'view_count': counter.view_count,
        'version': 'B (Django)'
    }
    return render(request, 'index.html', context)
