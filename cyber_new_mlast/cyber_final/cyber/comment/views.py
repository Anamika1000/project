from django.shortcuts import render
from comment.models import Comment
from post.models import Post
from cyberbulling.models import Cyberbulling
import datetime
import nltk
from nltk.corpus import stopwords
stop_words = list(stopwords.words('english'))
# Create your views here.
def view(request):
    obj=Post.objects.all()
    context={

        'ob':obj
    }
    return render(request,'comment/view pic.html',context)

from cyber import settings
import tensorflow as tf
import pandas as pd
# from tensorflow.keras.preprocessing.text import Tokenizer
from keras.preprocessing.text import Tokenizer
import re
# from tensorflow.keras.preprocessing.sequence import pad_sequences
from keras.preprocessing.sequence import  pad_sequences

def preprocess_text(text):
    text = text.lower()
    text = re.sub(r'\d+', '', text)
    text = re.sub(r'[^\w\s]', '', text)
    text = text.strip()
    return text
maxlen = 100
loaded_model = tf.keras.models.load_model(str(settings.BASE_DIR)+str(settings.STATIC_URL)+'cyber.h5')
# Verify that the model structure is the same
df = pd.read_excel(str(settings.BASE_DIR)+str(settings.STATIC_URL)+ 'cyber.xls')
texts = df['text'].astype(str).values
max_features = 5000  # Number of words to consider as features
tokenizer = Tokenizer(num_words=max_features)
texts = [preprocess_text(text) for text in texts]
tokenizer.fit_on_texts(texts)

def comment(request,idd):
    # list=['poda','patti','stupid','scoundrel','idiot','donkey','bitch','thendi','kazhthe','basted','ugli','panna','bloodyfool','bugger']
    # list=['exacerbate','badger','derogatory','frustrate','censor','prohibit','expand','libel','legislation','harsh','victim','bloodyfool','bugger','idiot','donkey']
    ss= request.session["u_id"]
    obk=Comment.objects.filter(p_id=idd)
    context={
        'kk':obk,
        'bul': "ok"
    }
    if request.method=='POST':
        a=request.POST.get('comm')
        sample_texts = [a]
        sample_texts = [preprocess_text(text) for text in sample_texts]
        sample_sequences = tokenizer.texts_to_sequences(sample_texts)
        sample_padded = pad_sequences(sample_sequences, maxlen=maxlen)
        predictions = loaded_model.predict(sample_padded)
        x = 0
        for i in sample_texts:
            if predictions[x][0] > 0.5:
                print('cyber')
                per=100
            else:
                per=0
                print('fair')
            x += 1
        # count=0
        # print(stop_words)
        # msg=a.split(' ')
        # l=0
        # print(msg)
        #
        # for m in msg:
        #     if m not in stop_words:
        #         l=l+1
        #         if m in list:
        #             count=count+1
        # per=(count/l)*100
        # print(per)
        # print(count)
        # print(l)
        if per>=50:
            obv=Cyberbulling()
            obv.comment=a
            obv.date=datetime.datetime.today()
            obv.time=datetime.datetime.now()
            obv.u_id=ss
            obv.save()
            context = {
                'kk': obk,
                'bul': "cyber"
            }
        else:
            ob=Comment()
            ob.comment=request.POST.get('comm')
            ob.p_id=idd
            ob.u_id=ss
            ob.status=int(per)
            ob.date=datetime.datetime.today()
            ob.time=datetime.datetime.now()
            ob.save()

    return render(request,'comment/comment2.html',context)

