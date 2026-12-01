from django.db import models

# Create your models here.

class Like(models.Model):
    lk_id = models.AutoField(primary_key=True)
    u_id = models.IntegerField()
    p_id = models.IntegerField()
    like = models.CharField(max_length=50)
    date = models.DateField()
    time = models.TimeField()

    class Meta:
        # managed = False
        db_table = 'like'

