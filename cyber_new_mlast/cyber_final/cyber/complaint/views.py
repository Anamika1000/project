from django.shortcuts import render
from complaint.models import Complaint
import datetime
# Create your views here.


def complaint(request):
    ss = request.session["u_id"]
    if request.method=="POST":
        obj=Complaint()
        obj.user_id=ss
        obj.complaint=request.POST.get('comp')
        obj.reply="Pending"
        obj.date=datetime.datetime.today()
        obj.time=datetime.datetime.now()
        obj.save()
    return render(request,'complaint/compliant.html')


def viewcomplaint(request):
    obj=Complaint.objects.all()
    context={
        'x':obj
    }
    return render(request, 'complaint/view_complaint.html', context)

def reply(request,idd):
    if request.method=="POST":
        obj=Complaint.objects.get(complaint_id=idd)
        obj.reply=request.POST.get('reply')
        obj.save()
        return viewcomplaint(request)
    return render(request,'complaint/reply.html')

def viewreply(request):
    ss = request.session["u_id"]
    obj=Complaint.objects.filter(user_id=ss)
    context={
        'z':obj
    }
    return render(request,'complaint/view_reply.html',context)
