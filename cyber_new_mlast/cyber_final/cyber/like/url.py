from django.conf.urls import url
from like import views

urlpatterns=[
    url('like1/', views.like),
    url('lik(?P<idd>\w+)', views.liked),

]