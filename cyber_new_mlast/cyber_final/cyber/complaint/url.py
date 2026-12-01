from django.conf.urls import url
from complaint import views

urlpatterns = [
    url('complaint/', views.complaint),
    url('view_comp/',views.viewcomplaint),
    url('reply/(?P<idd>\w+)', views.reply),
    url('view_rep/',views.viewreply)

]