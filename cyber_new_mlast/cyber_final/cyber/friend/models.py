from django.db import models
from user.models import User
# Create your models here.
class Friend(models.Model):
    f_id = models.AutoField(primary_key=True)
    date_of_birth = models.DateField()
    name = models.CharField(max_length=25)
    password = models.CharField(max_length=10)
    gender = models.CharField(max_length=10)
    photos = models.CharField(max_length=200)
    address = models.CharField(max_length=50)
    email = models.CharField(max_length=20)
    phone_no = models.CharField(max_length=45)
    status = models.CharField(max_length=20)
    request = models.CharField(max_length=50)
    # u_id = models.IntegerField()
    u=models.ForeignKey(User,on_delete=models.CASCADE)

    class Meta:
        managed = False
        db_table = 'friend'


class Request(models.Model):
    request_id = models.AutoField(primary_key=True)
    f_id = models.IntegerField()
    # f = models.ForeignKey(Friend, on_delete=models.CASCADE)
    # u_id = models.IntegerField()
    u = models.ForeignKey(User, on_delete=models.CASCADE)
    status = models.CharField(max_length=45)

    class Meta:
        managed = False
        db_table = 'request'
