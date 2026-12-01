from django.http import HttpResponseRedirect
from django.shortcuts import render
from post.models import Post
from share.models import Share
from like.models import Like
from user.models import User
import datetime
import os
from django.core.files.storage import FileSystemStorage
# Create your views here.


def is_image_extension(extension):
    image_extensions = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.tiff', '.tif', '.webp']
    return extension.lower() in image_extensions


def is_video_extension(extension):
    video_extensions = ['.mp4', '.avi', '.mov', '.mkv', '.wmv', '.flv', '.webm', '.m4v']
    return extension.lower() in video_extensions


def post(request):
    ss= request.session["u_id"]
    if request.method=="POST":
        obj=Post()
        obj.u_id=ss
        myfile=request.FILES['img']
        ps=FileSystemStorage()
        filename=ps.save(myfile.name,myfile)
        print(filename)
        file_extension = os.path.splitext(myfile.name)[1]
        print(file_extension)
        if is_image_extension(file_extension):
            obj.type="image"
        elif is_video_extension(file_extension):
            obj.type="video"
        else:
            obj.type='invalid'
        obj.image=myfile.name
        obj.date=datetime.datetime.today()
        obj.time=datetime.datetime.now()
        obj.status='pending'
        obj.no_of_like=0
        obj.save()
    return render(request, 'post/image.html')

def viewimage(request):
    ss=request.session["u_id"]
    obb=User.objects.get(u_id=ss)
    ob=Post.objects.filter(u_id=ss)
    context={
        'kk':ob,
        'xx':obb
    }
    return render(request, 'post/search.html', context)






def like(request):
    ob=Post.objects.all()
    context={
        'obj':ob
    }
    return render(request, 'post/like.html', context)



def share(request):
    ob=Post.objects.all()
    context={
        'obj':ob
    }
    return render(request, 'post/share.html', context)
def liked(request,idd):
    ss=request.session["u_id"]
    ob=Post.objects.get(p_id=idd)
    ob.status="liked"
    ob.save()
    if Like.objects.filter(p_id=idd,u_id=ss).exists():
        pass
    else:
        obb=Like()
        obb.like=1
        obb.u_id=ss
        obb.date=datetime.datetime.today()
        obb.time=datetime.datetime.now()
        obb.p_id=idd
        obb.save()
        ob.no_of_like+=1
        ob.save()
    return HttpResponseRedirect('/post/view/')
def shared(request,idd):
    ss = request.session["u_id"]
    ob=Post.objects.get(p_id=request.session["ppid"])
    ob.share1="shared"
    ob.save()

    obj = Share()
    obj.p_id = request.session["ppid"]
    obj.f_id = idd
    obj.date = datetime.datetime.today()
    obj.time = datetime.datetime.now()
    obj.u_id = ss
    obj.save()

    return HttpResponseRedirect('/post/view/')




def view(request):
    ss = request.session["u_id"]
    ob=Post.objects.filter(u_id=ss)
    context={
        'obj':ob
    }
    return render(request, 'post/view.html', context)
def edit(request,idd):
    ob=Post.objects.get(p_id=idd)
    context={
        'obj':ob
    }
    if request.method=="POST":
        ob=Post.objects.get(p_id=idd)
        myfile = request.FILES['img']
        ps = FileSystemStorage()
        filename = ps.save(myfile.name, myfile)
        ob.image = myfile.name
        ob.date=datetime.datetime.today()
        ob.time=datetime.datetime.now()
        ob.save()
        return view(request)
    return render(request, 'post/edit.html', context)

def delete(request, idd):
    ob =Post.objects.get(p_id=idd)
    ob.delete()
    return view(request)


def viewallimage(request):
    obb=User.objects.all()
    ob=Post.objects.all()
    context={
        'kk':ob,
        'xx':obb
    }
    return render(request, 'post/view_allimg.html', context)

def likedall(request,idd):
    ss=request.session["u_id"]
    ob=Post.objects.get(p_id=idd)
    ob.status="liked"
    ob.save()
    if Like.objects.filter(p_id=idd,u_id=ss).exists():
        pass
    else:
        obb=Like()
        obb.like=1
        obb.u_id=ss
        obb.date=datetime.datetime.today()
        obb.time=datetime.datetime.now()
        obb.p_id=idd
        obb.save()
        ob.no_of_like+=1
        ob.save()
    return HttpResponseRedirect('/post/allimg/')





