from django.conf.urls import url
from user import views

urlpatterns=[
    url('post/',views.usr),
    url('vwe/',views.view),
    url('manage/',views.manage),
    url('approve/(?P<idd>\w+)',views.approve,name="appr"),
    url('reject/(?P<idd>\w+)',views.reject,name="rejc")
]