from django.db import models
from user.models import User
from post.models import Post
# Create your models here.

class Share(models.Model):
    sh_id = models.AutoField(primary_key=True)
    # u_id = models.IntegerField()
    u = models.ForeignKey(User, on_delete=models.CASCADE)
    # p_id = models.IntegerField()
    p = models.ForeignKey(Post, on_delete=models.CASCADE)
    date = models.DateField()
    time = models.TimeField()
    f_id=models.IntegerField()

    class Meta:
        # managed = False
        db_table = 'share'

