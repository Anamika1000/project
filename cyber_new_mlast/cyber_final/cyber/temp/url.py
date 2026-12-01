from django.conf.urls import url
from temp import views


urlpatterns=[
    url('admn/',views.admin),
    url('indx/',views.index),
    url('usr/',views.user),
    url('about/', views.about)
]