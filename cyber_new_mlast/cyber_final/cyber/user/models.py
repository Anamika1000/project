from django.db import models

# Create your models here.


class User(models.Model):
    u_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=25)
    password = models.CharField(max_length=50)
    gender = models.CharField(max_length=50)
    date_of_birth = models.DateField()
    images = models.CharField(max_length=200)
    address = models.CharField(max_length=200)
    email = models.CharField(max_length=20)
    status = models.CharField(max_length=50)
    phone_no = models.CharField(max_length=45)

    class Meta:
        managed = False
        db_table = 'user'
