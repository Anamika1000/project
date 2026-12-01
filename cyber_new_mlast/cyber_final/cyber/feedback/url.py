from django.conf.urls import url
from feedback import views

urlpatterns=[
    url('feed/', views.feedback),
    url('view_fd/', views.viewfeedback)


]