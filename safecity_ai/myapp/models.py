from django.db import models

# Create your models here.


from django.contrib.auth.models import User
from django.db import models




class Authority(models.Model):
    LOGIN = models.OneToOneField(User, on_delete=models.CASCADE)
    name = models.CharField(max_length=100)
    department = models.CharField(max_length=100)
    email = models.CharField(max_length=100)
    phone = models.CharField(max_length=100)
    place = models.CharField(max_length=100)


class PublicUser(models.Model):
    LOGIN = models.OneToOneField(User, on_delete=models.CASCADE)
    name = models.CharField(max_length=100)
    email = models.CharField(max_length=100)
    phone = models.CharField(max_length=100)
    place = models.CharField(max_length=100)
    photo = models.FileField()


class Complaint(models.Model):
    USER = models.ForeignKey(PublicUser, on_delete=models.CASCADE)
    title = models.CharField(max_length=100)
    description = models.CharField(max_length=300)
    location = models.CharField(max_length=100)
    crime_type = models.CharField(max_length=100, blank=True)
    risk_score = models.CharField(max_length=100, blank=True)
    status = models.CharField(max_length=100)
    date = models.CharField(max_length=100)
    reply = models.CharField(max_length=300)





class Bus(models.Model):
    bus_number = models.CharField(max_length=100)
    bus_name = models.CharField(max_length=100)
    type = models.CharField(max_length=100)
    fitness = models.CharField(max_length=100)
    bus_model = models.CharField(max_length=100)



class Route(models.Model):
    BUS = models.ForeignKey(Bus, on_delete=models.CASCADE)
    route_name = models.CharField(max_length=100)
    start_point = models.CharField(max_length=100)
    end_point = models.CharField(max_length=100)




class Stop(models.Model):
    ROUTE = models.ForeignKey(Route, on_delete=models.CASCADE)
    stop_name = models.CharField(max_length=100)
    latitude = models.CharField(max_length=100)
    longitude = models.CharField(max_length=100)



class Place(models.Model):
    name = models.CharField(max_length=100)
    type = models.CharField(max_length=100)
    details = models.CharField(max_length=100)
    latitude = models.CharField(max_length=100)
    longitude = models.CharField(max_length=100)
