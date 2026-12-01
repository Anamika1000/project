from django.db import models
from post.models import Post
from user.models import User
# Create your models here.
class Comment(models.Model):
    cm_id = models.AutoField(primary_key=True)
    # u_id = models.IntegerField()
    u=models.ForeignKey(User,on_delete=models.CASCADE)
    p=models.ForeignKey(Post,to_field='p_id',on_delete=models.CASCADE)
    # p_id = models.IntegerField()
    comment= models.CharField(max_length=1000)
    date = models.DateField()
    time = models.TimeField()
    status = models.CharField(max_length=30)

    class Meta:
        # managed = False
        db_table = 'comment'

