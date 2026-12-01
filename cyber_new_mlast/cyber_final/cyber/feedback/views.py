from django.shortcuts import render
from feedback.models import Feedback
import datetime
# Create your views here.

def feedback(request):
    ss = request.session["u_id"]
    if request.method=="POST":
        obj=Feedback()
        obj.feedback=request.POST.get('feed')
        obj.date=datetime.datetime.today()
        obj.time=datetime.datetime.now()
        obj.user_id=ss
        obj.save()
    return render(request,'feedback/feedback.html')

def viewfeedback(request):
    obj = Feedback.objects.all()
    context = {
        'z': obj
    }
    return render(request,'feedback/view_feedbck.html',context)
