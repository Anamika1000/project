from django.conf.urls import url
from comment import views



urlpatterns=[
    url('view1/',views.view),
    url('commt/(?P<idd>\w+)',views.comment)
]