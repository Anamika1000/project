from django.conf.urls import url
from post import views




urlpatterns=[
    url('pst/',views.post),
    url('view/',views.viewimage),
    url('allimg/',views.viewallimage),
    url('shr/',views.share),
    url('viw/',views.view),
    url('edt/(?P<idd>\w+)',views.edit,name="ed1"),
    url('like1/(?P<idd>\w+)',views.liked,name="lk"),
    url('share1/(?P<idd>\w+)',views.shared,name="shr1"),
    url('delete/(?P<idd>\w+)', views.delete),
    url('likeall/(?P<idd>\w+)', views.likedall, name="l2"),

]
