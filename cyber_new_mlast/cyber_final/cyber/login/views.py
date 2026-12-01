from django.shortcuts import render
from login.models import Login
# create your viwes here.
def login(request):
    if request.method=="POST":
        uname=request.POST.get("name")
        passw=request.POST.get("pass")
        obj=Login.objects.filter(username=uname,password=passw)

        tp=""
        for ob in obj:
            tp=ob.type
            uid=ob.u_id
            print(uid)
            if tp=="admin":
                request.session["u_id"]=uid
                return render(request,'temp/admin.html')
            elif tp=="user":
                request.session["u_id"]=uid
                return render(request,'temp/user.html')
        objlist="username or password....please try again....!"
        context={
            'msg':objlist,

        }
        return render(request,'login/login_bulling.html',context)
    return render(request,'login/login_bulling.html')