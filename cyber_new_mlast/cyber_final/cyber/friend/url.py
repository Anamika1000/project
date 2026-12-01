from django.conf.urls import url
from friend import views



urlpatterns=[
    url('post/',views.fri),
    url('vieww/',views.frie),
    url('mange/',views.mangg),
    url('req1/', views.req),
    url('approve/(?P<idd>\w+)',views.approve1),
    url('reject/(?P<idd>\w+)',views.reject1),
    url('request/(?P<idd>\w+)',views.request),
    url('search/',views.sear),
    url('frnd/(?P<idd>\w+)', views.friendshare)
]