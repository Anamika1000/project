from django.db import models
from user.models import User
# Create your models here.
class Cyberbulling(models.Model):
    c_id = models.AutoField(primary_key=True)
    comment = models.CharField(max_length=1000)
    date = models.DateField()
    time = models.TimeField()
    # u_id = models.IntegerField()
    u = models.ForeignKey(User, on_delete=models.CASCADE)

    class Meta:
        # managed = False
        db_table = 'cyberbulling'

