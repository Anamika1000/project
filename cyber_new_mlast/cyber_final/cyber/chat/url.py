from django.conf.urls import url
from chat import views

urlpatterns=[
    url('ve/',views.user),
    url('chat/(?P<idd>\w+)',views.adchat),



]