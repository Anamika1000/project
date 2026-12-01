from django.shortcuts import render
from user.models import User
from chat.models import Chat
from friend.models import Friend

import datetime
from django.db.models import Q
# Create your views here.
from login.models import Login


def user(request):
    ss = request.session["u_id"]

    fids = []
    frn = Request.objects.filter(status='approved', f_id=ss)
    for f in frn:
        fids.append(f.u_id)
    frn = Request.objects.filter(status='approved', u_id=ss)
    for f in frn:
        fids.append(f.f_id)

    # fids = list(Request.objects.filter(u_id=ss).values_list('f_id', flat=True))
    ob= User.objects.filter(u_id__in=fids)
    context={
        'u':ob
    }
    return render(request,'chat/view user.html',context)

from friend.models import Request
def adchat(request,idd):
    ss=request.session["u_id"]
    obj = User.objects.get(u_id=idd)
    ob = Chat.objects.filter((Q(sender_id=idd) & Q(rec_id=ss)) | (Q(sender_id=ss) & Q(rec_id=idd)))
    context = {
        'kk': ob,
        'uu': obj,
        'aa':idd,
        'mm':ss,
    }
    print(ss),
    print(idd)
    if request.method == 'POST':
        obk = Chat()
        obk.message = request.POST.get('mssg')
        obk.rec_id=idd
        obk.sender_id=ss
        obk.date = datetime.date.today()
        obk.time = datetime.datetime.now()
        obk.rectype="ruser"
        obk.sendertype="suser"
        obk.save()
    return render(request, 'chat/chatuser1.html',context)
