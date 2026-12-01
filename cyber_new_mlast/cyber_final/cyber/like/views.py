from django.shortcuts import render
from like.models import Like
from post.models import Post

# Create your views here.
def like(request):
    ob=Post.objects.all()
    context={
        'obj':ob
    }
    return render(request,'like/viewpic.html',context)
def liked(request,idd):
    ss=request.session["u_id"]
    if request.method=='POST':
        if Like.objects.filter(p_id=idd,u_id=ss).exists():
            pass
        else:
            ob=Like.objects.get(p_id=idd)
            ob.like=1
            ob.p_id=1
            ob.save()
    return like(request)