from django.shortcuts import render
from friend.models import Friend
from user.models import User
from friend.models import Request


# Create your views here.
def fri(request):
    ss=request.session["u_id"]
    if request.method=="POST":
        ob=User()
        obj=Friend()
        obj.name=ob.name
        obj.password=ob.password
        obj.gender=ob.gender
        obj.date_of_birth=ob.date_of_birth
        obj.photos=ob.images
        obj.address=ob.address
        obj.email=ob.email
        obj.phone_no=ob.phone_no
        obj.status='pending'
        obj.request='pending'
        obj.u_id=ss
        obj.save()
    return render(request)

from django.db.models import Q
def frie(request):
    ss = request.session["u_id"]

    fids=[]
    frn=Request.objects.filter(status='approved',f_id=ss)
    for f in frn:
        fids.append(f.u_id)
    frn = Request.objects.filter(status='approved', u_id=ss)
    for f in frn:
        fids.append(f.f_id)

        

    # fids = list(Request.objects.filter(f_id=ss,status='approved').values_list('f_id', flat=True))
    ob=Friend.objects.filter(f_id__in=fids)
    context={
        'objval':ob
            }
    return render(request,'friend/view_friend.html',context)

def mangg(request):
    ss=request.session["u_id"]
    fids=list(Request.objects.filter(f_id=ss).values_list('u_id',flat=True))
    print("user ",ss)
    print(fids)
    ob=Friend.objects.filter(f_id__in=fids)
    context={
        'objval':ob
            }
    return render(request,'friend/manage.html',context)
def approve1(request,idd):
    ss = request.session["u_id"]
    ob=Friend.objects.get(f_id=idd)
    ob.status="approved"
    ob.save()

    obre=Request.objects.filter(u_id=idd,f_id=ss)
    if len(obre)>0:
        obre[0].status='approved'
        obre[0].save()


    return mangg(request)
def reject1(request,idd):
    ob=Friend.objects.get(f_id=idd)
    ob.status="rejected"
    ob.save()
    return mangg(request)
# def request(request,idd):
#     ss = request.session["u_id"]
#     ob=Friend.objects.get(f_id=idd)
#     ob.request="requested"
#     ob.save()
#
#
#
#     obj = Request()
#     obj.f_id = idd
#     obj.u_id = ss
#     obj.status = 'pending'
#     obj.save()
#
#
#     return sear(request)

from django.contrib import messages


def request(request, idd):
    ss = request.session["u_id"]
    ob = Friend.objects.get(f_id=idd)

    # Check if a request already exists
    if not Request.objects.filter(f_id=idd, u_id=ss).exists():
        ob.request = "requested"
        ob.save()

        obj = Request()
        obj.f_id = idd
        obj.u_id = ss
        obj.status = 'requested'
        obj.save()

        messages.success(request, "Friend request sent successfully.")
    else:
        messages.warning(request, "You have already sent a friend request to this user.")

    return sear(request)


def req(request):
    if request.method == 'POST':
        ss = request.POST.get('lop')
        ob = Friend.objects.filter(name__contains=ss)
        context = {
            'objval': ob
        }
        return render(request, 'friend/search friend.html', context)
    # else:
    # ob=Friend.objects.all()
    # context={
    #    'objval':ob
    #     }
    return render(request,'friend/search friend.html')

def sear(request):
    if request.method=='POST':
        ss=request.POST.get('lop')
        ob=Friend.objects.filter(name__contains=ss)
        context = {
            'objval': ob
        }
        return render(request, 'friend/search friend.html', context)
    # else:
        # ob=Friend.objects.all()
        # context={
        #    'objval':ob
        #     }
    return render(request,'friend/search friend.html')


def friendshare(request,idd):
    ss = request.session["u_id"]

    request.session["ppid"]=str(idd)
    # ob=Friend.objects.filter(u_id=ss)
    # ob = Friend.objects.filter(u_id=ss)
    f_ids = Request.objects.filter(u_id=ss, status='approved').values_list('f_id', flat=True)
    friends = Friend.objects.filter(u_id__in=f_ids)
    context={
        'objval':friends
            }
    return render(request,'friend/share_frnd.html',context)

#
# def request_table(request):
#     if request.method == 'POST':
#         obj = Request()
#         obj.f_id = 1
#         obj.u_id = 1
#         obj.request =
#         obj.status = 'pending'

