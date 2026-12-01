from django.db.models import Q
from django.shortcuts import render
from user.models import User
from friend.models import Friend
from django.core.files.storage import FileSystemStorage
from friend.models import Friend
from login.models import Login
# Create your views here.
def usr(request):
    obk = ""
    if request.method == 'POST':
        a = request.POST.get('phone')
        b = request.POST.get('email')
        obv = User.objects.filter(Q(phone_no=a) & (Q(email=b) | Q(phone_no=a) | Q(email=b)))
        if len(obv) > 0:
            obk = "User exist"
        else:
            obj=User()
            obj.name=request.POST.get('name')
            obj.password=request.POST.get('psw')
            obj.gender=request.POST.get('btn')
            myfile=request.FILES['pho']
            fs=FileSystemStorage()
            filename=fs.save(myfile.name,myfile)
            obj.images=myfile.name
            obj.date_of_birth=request.POST.get('dob')
            obj.address=request.POST.get('address')
            obj.email=request.POST.get('email')
            obj.phone_no=request.POST.get('phone')
            obj.status='pending'
            obj.save()
            ob=Friend()
            ob.name=request.POST.get('name')
            ob.password=request.POST.get('psw')
            ob.gender=request.POST.get('btn')
            myfile=request.FILES['pho']
            fs=FileSystemStorage()
            filename=fs.save(myfile.name,myfile)
            ob.photos=myfile.name
            ob.date_of_birth=request.POST.get('dob')
            ob.address=request.POST.get('address')
            ob.email=request.POST.get('email')
            ob.phone_no=request.POST.get('phone')
            ob.status='pending'
            ob.u_id=obj.u_id
            ob.save()
            # obk = Login()
            # obk.username = ob.name
            # obk.password = ob.password
            # obk.type = "u"
            # obk.u_id= obj.u_id
            # obk.save()
            obk = "Succefully Registered"
    context = {
            'msg': obk
        }
    return render(request,'user/user_bulling.html', context)




def view(request):
    ob=User.objects.all()
    context={
        'obval':ob
    }
    return render(request,'user/view_user.html',context)
def manage(request):
    ob=User.objects.all()
    context={
        'obval':ob
    }
    return render(request,'user/manage.html',context)
def approve(request,idd):
    ob=User.objects.get(u_id=idd)
    ob.status="approved"
    ob.save()

    obk = Login()
    obk.username = ob.name
    obk.password = ob.password
    obk.type = "user"
    obk.u_id = ob.u_id
    obk.save()
    return manage(request)

def reject(request,idd):
    ob=User.objects.get(u_id=idd)
    ob.status="rejected"
    ob.save()
    ulog = Login.objects.filter(u_id=idd)
    if len(ulog)> 0:
        ulog[0].delete()
    return manage(request)
