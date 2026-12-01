from django.shortcuts import render
from share.models import Share
from user.models import User
from friend.models import Request,Friend
from post.models import Post
# Create your views here.
def viewshare(request):
    ss=request.session["u_id"]
    obb=User.objects.get(u_id=ss)
    ob=Share.objects.filter(f_id=ss)
    # ob = Request.objects.filter(u_id=ss, status='approved')
    # f_ids = Request.objects.filter(u_id=ss, status='approved').values_list('f_id', flat=True)
    # friends = Friend.objects.filter(u_id__in=f_ids)
    context={
        'obj':ob,
        'name':obb.name
    }
    return render(request, 'share/view_share.html', context)
