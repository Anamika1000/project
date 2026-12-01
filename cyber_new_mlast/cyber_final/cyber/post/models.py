from django.db import models
from user.models import User
# Create your models here.
class Post(models.Model):
    p_id = models.AutoField(primary_key=True)
    image = models.CharField(max_length=1000)
    share1 = models.CharField(max_length=50)
    status = models.CharField(max_length=25)
    com = models.CharField(max_length=200)
    date = models.DateField()
    time = models.TimeField()
    # u_id = models.IntegerField()
    u = models.ForeignKey(User, on_delete=models.CASCADE)
    type = models.CharField(max_length=45)
    no_of_like = models.IntegerField()


    class Meta:
        managed = False
        db_table = 'post'
