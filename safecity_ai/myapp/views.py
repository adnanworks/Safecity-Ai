
from datetime import date
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.hashers import make_password
from django.contrib.auth.models import User, Group
from django.core.files.storage import FileSystemStorage
from django.http import JsonResponse
from django.shortcuts import render, redirect


# Create your views here.
from myapp.models import *


def index(request):
    return render(request,'index1.html')


def logouts(request):
    logout(request)
    return redirect('/myapp/login_get/')

def login_get(request):
    return render(request,'login.html')


def login_post(request):
    if request.method == "POST":
        username = request.POST["username"]
        password = request.POST["password"]

        user = authenticate(request, username=username, password=password)
        if user is not None:
            if user.groups.filter(name="admin").exists():
                print("admin")
                login(request,user)
                return redirect('/myapp/admin_home/')
            elif user.groups.filter(name="authority").exists():
                s = Authority.objects.get(LOGIN_id=user.id)
                login(request, user)
                return redirect('/myapp/authority_home/')
        else:
            messages.error(request, "Invalid username or password")
            print("helloooo")
            return redirect('/myapp/login_get/')

@login_required(login_url='/myapp/login_get/')
def admin_home(request):
    return render(request,'admin/home.html')

@login_required(login_url='/myapp/login_get/')
def add_authority_get(request):
    return render(request,'admin/add_authority.html')

def add_authority_post(request):
    if request.method == 'POST':
        name = request.POST['name']
        email = request.POST['email']
        place = request.POST['place']
        department = request.POST['department']
        phone = request.POST['phone']

        if User.objects.filter(username=email).exists():
            messages.error(request, 'Email id already exists.')
            return redirect('/myapp/add_authority_get/')
        else:

            user = User.objects.create_user(username=email, password=phone, email=email)
            user.save()
            user.groups.add(Group.objects.get(name='authority'))

            s = Authority()
            s.name = name
            s.email = email
            s.place = place
            s.department = department
            s.phone = phone
            s.LOGIN = user
            s.save()
            messages.success(request, 'Registration successful for authority! can login now.')
            return redirect('/myapp/view_authority_get/')


@login_required(login_url='/myapp/login_get/')
def view_authority_get(request):
    s=Authority.objects.all()
    return render(request, 'admin/view_authority.html',{'data':s})

@login_required(login_url='/myapp/login_get/')
def edit_authority_get(request, id):
    i = Authority.objects.get(id=id)
    return render(request, 'admin/edit_authority.html', {'i': i})

def edit_authority_post(request):
    id = request.POST['id']
    name = request.POST['name']
    department = request.POST['department']
    email = request.POST['email']
    phone = request.POST['phone']
    place = request.POST['place']

    i = Authority.objects.get(id=id)
    i.name = name
    i.department = department
    i.email=email
    i.phone=phone
    i.place=place
    i.save()

    user = i.LOGIN
    user.email = email
    user.password = make_password(phone)
    user.username = email
    user.save()

    i.save()

    messages.success(request, "Authority updated successfully")
    return redirect('/myapp/view_authority_get/')

def delete_authority(request,id):
    i = Authority.objects.get(id=id)
    i.delete()
    user = i.LOGIN
    user.delete()
    messages.success(request, 'Deleted')
    return redirect('/myapp/view_authority_get/')

@login_required(login_url='/myapp/login_get/')
def add_bus_get(request):
    return render(request,'admin/add_bus.html')


def add_bus_post(request):
    bus_number = request.POST['bus_number']
    bus_name = request.POST['bus_name']
    bus_type = request.POST['type']
    fitness = request.POST['fitness']
    bus_model = request.POST['model']

    b = Bus()
    b.bus_number = bus_number
    b.bus_name = bus_name
    b.type = bus_type
    b.fitness = fitness
    b.bus_model = bus_model
    b.save()

    messages.success(request, 'Bus added successfully!')
    return redirect('/myapp/view_bus_get/')


@login_required(login_url='/myapp/login_get/')
def view_bus_get(request):
    s=Bus.objects.all()
    return render(request, 'admin/view_bus.html',{'data':s})

@login_required(login_url='/myapp/login_get/')
def edit_bus_get(request, id):
    i = Bus.objects.get(id=id)
    return render(request, 'admin/edit_bus.html', {'i': i})

def edit_bus_post(request):
    bus_id = request.POST['id']
    b = Bus.objects.get(id=bus_id)

    b.bus_number = request.POST['bus_number']
    b.bus_name = request.POST['bus_name']
    b.type = request.POST['type']
    b.fitness = request.POST['fitness']
    b.bus_model = request.POST['bus_model']

    b.save()
    messages.success(request, 'Bus details updated successfully')
    return redirect('/myapp/view_bus_get/')



def delete_bus(request,id):
    i = Bus.objects.get(id=id)
    i.delete()
    messages.success(request, 'Deleted')
    return redirect('/myapp/view_bus_get/')

@login_required(login_url='/myapp/login_get/')
def add_route_get(request,id):
    b=Bus.objects.get(id=id)
    return render(request,'admin/add_route.html',{'i':b})



def add_route_post(request):
    route_name = request.POST['route_name']
    start_point = request.POST['start_point']
    end_point = request.POST['end_point']
    id = request.POST['id']

    b = Route()
    b.route_name = route_name
    b.start_point = start_point
    b.end_point = end_point
    b.BUS_id = id
    b.save()

    messages.success(request, 'Route added successfully!')
    return redirect('/myapp/view_route_get/')

@login_required(login_url='/myapp/login_get/')
def view_route_get(request):
    b=Route.objects.all()
    return render(request,'admin/view_route.html',{'data':b})

@login_required(login_url='/myapp/login_get/')
def edit_route_get(request, id):
    i = Route.objects.get(id=id)
    return render(request, 'admin/edit_route_get.html', {'i': i})


def edit_route_post(request):
    rid = request.POST['id']
    route_name = request.POST['route_name']
    start_point = request.POST['start_point']
    end_point = request.POST['end_point']

    r = Route.objects.get(id=rid)
    r.route_name=route_name
    r.start_point=start_point
    r.end_point=end_point
    r.save()
    messages.success(request, 'Route details updated successfully')
    return redirect('/myapp/view_route_get/')

def delete_route(request,id):
    i = Route.objects.get(id=id)
    i.delete()
    messages.success(request, 'Deleted')
    return redirect('/myapp/view_route_get/')

def add_stop_get(request,id):
    b=Route.objects.get(id=id)
    return render(request,'admin/add_stop.html',{'i':b})


@login_required(login_url='/myapp/login_get/')
def add_stop_post(request):
    stop_name = request.POST['stop_name']
    latitude = request.POST['latitude']
    longitude = request.POST['longitude']
    id = request.POST['id']

    b = Stop()
    b.stop_name = stop_name
    b.latitude = latitude
    b.longitude = longitude
    b.ROUTE_id = id
    b.save()
    messages.success(request, 'Stop added successfully!')
    return redirect('/myapp/admin_view_stop/')


@login_required(login_url='/myapp/login_get/')
def admin_view_stop(request):
    b=Stop.objects.all()
    return render(request,'admin/view_stop.html',{'data':b})

@login_required(login_url='/myapp/login_get/')
def edit_stop_get(request, id):
    i = Stop.objects.get(id=id)
    return render(request, 'admin/edit_stop.html', {'i': i})

@login_required(login_url='/myapp/login_get/')
def edit_stop_post(request):
    id = request.POST['id']
    stop_name = request.POST['stop_name']
    latitude = request.POST['latitude']
    longitude = request.POST['longitude']

    r = Stop.objects.get(id=id)
    r.stop_name = stop_name
    r.latitude = latitude
    r.longitude = longitude
    r.save()
    messages.success(request, 'Stop details updated successfully')
    return redirect('/myapp/admin_view_stop/')

def delete_stop(request,id):
    i = Stop.objects.get(id=id)
    i.delete()
    messages.success(request, 'Deleted')
    return redirect('/myapp/admin_view_stop/')


@login_required(login_url='/myapp/login_get/')
def add_place_get(request):
    return render(request,'admin/add_place.html')

@login_required(login_url='/myapp/login_get/')
def add_place_post(request):
    name = request.POST['name']
    type = request.POST['type']
    details = request.POST['details']
    latitude = request.POST['latitude']
    longitude = request.POST['longitude']

    b = Place()
    b.name = name
    b.type = type
    b.details = details
    b.latitude = latitude
    b.longitude = longitude
    b.save()

    messages.success(request, 'Place added successfully!')
    return redirect('/myapp/add_place_get/')


@login_required(login_url='/myapp/login_get/')
def view_place_get(request):
    b=Place.objects.all()
    return render(request,'admin/view_place.html',{'data':b})

@login_required(login_url='/myapp/login_get/')
def edit_place_get(request, id):
    i = Place.objects.get(id=id)
    return render(request, 'admin/edit_place.html', {'i': i})

@login_required(login_url='/myapp/login_get/')
def edit_place_post(request):
    id = request.POST['id']
    name = request.POST['name']
    type = request.POST['type']
    details = request.POST['details']
    latitude = request.POST['latitude']
    longitude = request.POST['longitude']

    r = Place.objects.get(id=id)
    r.name = name
    r.type = type
    r.details = details
    r.latitude = latitude
    r.longitude = longitude
    r.save()
    messages.success(request, 'Place details updated successfully')
    return redirect('/myapp/view_place_get/')


def delete_place(request,id):
    i = Place.objects.get(id=id)
    i.delete()
    messages.success(request, 'Deleted')
    return redirect('/myapp/view_place_get/')

@login_required(login_url='/myapp/login_get/')
def changepwd_admin_get(request):
    return render(request,'admin/change_pwd.html')

@login_required(login_url='/myapp/login_get/')
def changepwd_admin_post(request):
    if request.method== 'POST':
        cpass=request.POST['cpass']
        npass = request.POST['npass']
        cmpass=request.POST['cmpass']

        user=request.user

        if not user.check_password(cpass):
            messages.error(request, 'Current password incorrect')
            return redirect('/myapp/changepwd_admin_get/')
        if npass != cmpass:
            messages.error(request, 'New password and confirm password do not match')
            return redirect('/myapp/changepwd_admin_get/')

        user.set_password(npass)
        user.save()
        messages.error(request, ' password changed')
        return redirect('/myapp/login_get/')


# =========================================================
# ====================Authority============================
# =========================================================


@login_required(login_url='/myapp/login_get/')
def authority_home(request):
    return render(request,'authority/home.html')


from django.shortcuts import render



@login_required(login_url='/myapp/login_get/')
def view_compl_get(request):
    sort_order = request.GET.get('sort')

    if sort_order == 'asc':
        data = Complaint.objects.all().order_by('risk_score')
    elif sort_order == 'desc':
        data = Complaint.objects.all().order_by('-risk_score')
    else:
        data = Complaint.objects.all()

    return render(request, 'authority/view_complaint.html', {'data': data})

@login_required(login_url='/myapp/login_get/')
def compl_reply_get(request,id):
    i = Complaint.objects.get(id=id)
    return render(request,'authority/coml_reply.html',{'data':i})

@login_required(login_url='/myapp/login_get/')
def compl_reply_post(request):
    id=request.POST['id']
    r=request.POST['reply']
    var=Complaint.objects.get(id=id)
    var.reply=r
    var.status='Replied'
    var.save()
    messages.success(request, 'replied')
    return redirect('/myapp/view_compl_get/')


@login_required(login_url='/myapp/login_get/')
def changepwd_authority_get(request):
    return render(request,'authority/change_pwd.html')

@login_required(login_url='/myapp/login_get/')
def changepwd_authority_post(request):
    if request.method== 'POST':
        cpass=request.POST['cpass']
        npass = request.POST['npass']
        cmpass=request.POST['cmpass']

        user=request.user

        if not user.check_password(cpass):
            messages.error(request, 'Current password incorrect')
            return redirect('/myapp/changepwd_authority_get/')
        if npass != cmpass:
            messages.error(request, 'New password and confirm password do not match')
            return redirect('/myapp/changepwd_authority_get/')

        user.set_password(npass)
        user.save()
        messages.error(request, ' password changed')
        return redirect('/myapp/login_get/')


# =========================================================
# ====================USER=================================
# =========================================================



def user_login(request):
    if request.method == "POST":
        uname = request.POST.get('Username')
        pwd = request.POST.get('Password')

        user = authenticate(request, username=uname, password=pwd)

        if user is not None:
            login(request, user)
            lid = user.id
            if user.groups.filter(name="users").exists():
                s= PublicUser.objects.get(LOGIN_id=lid)
                print(lid,'lid')
                print(s.id,'sid')
                return JsonResponse({
                    'status': 'ok',
                    'type': 'users',
                    'lid': str(lid),
                    'sid': str(s.id),
                    'message': 'Login successful'
                })
            else:
                return JsonResponse({
                    'status': 'failed',
                    'message': 'record not found'
                })

        else:
            return JsonResponse({
                'status': 'failed',
                'message': 'Invalid username or password'
            })
    else:
        return JsonResponse({
            'status': 'failed',
            'message': 'Only POST requests are allowed'
        })


def user_register(request):
    name = request.POST['name']
    email = request.POST['email']
    place = request.POST['place']
    phone = request.POST['phone']
    photo = request.FILES['photo']
    password = request.POST['password']
    cpassword = request.POST['cpassword']

    fs = FileSystemStorage()
    path = fs.save(photo.name, photo)

    if password==cpassword:
        if User.objects.filter(username=email).exists():
            return JsonResponse({'status': 'failed',
                'message': 'Email ID already exists.'})
        user = User.objects.create_user(username=email, password=password, email=email,first_name=name)
        user.groups.add(Group.objects.get(name='users'))
        user.save()

        u=PublicUser()
        u.name=name
        u.email=email
        u.place=place
        u.photo=path
        u.phone=phone
        u.LOGIN_id=user.id
        u.save()
        return JsonResponse({'status': 'ok',
            'message': 'Account registered successfully.'})
    else:
        return JsonResponse({'status': 'failed',
            'message': 'Passwords do not match.'})


def user_viewprofile(request):
    lid = request.POST['lid']
    print(lid,'login_id================')
    profile = PublicUser.objects.get(LOGIN_id=lid)
    print(profile,'-----------------')
    return JsonResponse({'status': 'ok',
                         'name': str(profile.name),
                         'email': str(profile.email),
                         'place': str(profile.place),
                         'photo': str(profile.photo),
                         'phone':str(profile.phone),})


def user_profileviewforedit(request):
    lid = request.POST['lid']
    print(lid,'-------------------id')
    i = PublicUser.objects.get(LOGIN_id=lid)
    print(i.photo.url, 'photo')
    print(i.place, 'p')
    return JsonResponse({
                          'status': 'ok',

                         'name': str(i.name),
                         'place': str(i.place),
                         'email':str(i.email),
                         'phone':str(i.phone),
                         'photo':str(i.photo.url),
                         })



def user_editprofile(request):
    lid = request.POST['lid']
    name = request.POST['name']
    place = request.POST['place']
    phone = request.POST['phone']
    email = request.POST['email']

    print(name,'=================name')

    i = PublicUser.objects.get(LOGIN_id=lid)
    if 'photo' in request.FILES:
        photo = request.FILES['photo']
        fs = FileSystemStorage()
        paths = fs.save(photo.name, photo)
        i.photo = paths
        i.save()
    user=i.LOGIN
    user.email=email
    user.save()
    i.name=name
    i.place=place
    i.phone = phone
    i.email=email
    user = i.LOGIN
    user.email = email
    user.username = email
    user.save()
    i.save()

    return JsonResponse({'status': 'ok',
                         'message': 'Profile edited successfully.'})

def user_viewbus(request):
    n = Bus.objects.all()
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'busnumber': i.bus_number,
            'busname': i.bus_name,
            'type': i.type,
            'fitness': i.fitness,
            'busmodel': i.bus_model,

        })

    print(data)

    return JsonResponse({'status': 'ok','data': data})


def user_viewroute(request):
    bus_id = request.POST.get('bus_id')

    routes = Route.objects.filter(BUS_id=bus_id)

    data = []
    for i in routes:
        data.append({
            'id': i.id,
            'busnumber': i.BUS.bus_number,
            'route': i.route_name,
            'start': i.start_point,
            'end': i.end_point,
        })
    print(data)
    return JsonResponse({'status': 'ok', 'data': data})


def user_viewstop(request):
    route_id = request.POST.get('route_id')
    s = Stop.objects.filter(ROUTE_id=route_id)
    data = []
    for i in s:
        data.append({
            'id': i.id,
            'busnumber': i.ROUTE.BUS.bus_number,
            'stop': i.stop_name,
            'latitude': i.latitude,
            'longitude': i.longitude,
        })
    print(data)
    return JsonResponse({'status': 'ok', 'data': data})



def user_viewplace(request):
    s = Place.objects.all()
    data = []
    for i in s:
        data.append({
            'id': i.id,
            'name': i.name,
            'type': i.type,
            'details': i.details,
            'latitude': i.latitude,
            'longitude': i.longitude,
        })
    print(data)
    return JsonResponse({'status': 'ok', 'data': data})


def user_changepassword(request):

    oldpassword = request.POST['oldpassword']
    newpassword = request.POST['newpassword']
    confirmpassword = request.POST['confirmpassword']
    lid = request.POST['lid']
    print(request.POST,'=============')

    user = User.objects.get(id=lid)
    if user.check_password(oldpassword):
        if newpassword == confirmpassword:
            user.set_password(newpassword)
            user.save()
            return JsonResponse({'status': 'ok', 'message': 'Password changed successfully'})
        else:
            return JsonResponse({'status': 'error', 'message': 'Passwords do not match'})
    else:
        return JsonResponse({'status': 'error', 'message': 'Old password incorrect'})



# ===============================================================================================
# ===============================================================================================
# ===============================================================================================





from django.http import JsonResponse
import json
from datetime import date
from .models import Complaint, PublicUser


import os
import joblib

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ML_DIR = os.path.join(BASE_DIR, 'ml')
MODEL_DIR = os.path.join(ML_DIR, 'models')

crime_model = joblib.load(os.path.join(MODEL_DIR, 'crime_type_model.pkl'))
risk_model = joblib.load(os.path.join(MODEL_DIR, 'risk_model.pkl'))


def predict_crime_and_risk(text):
    """
    Hybrid ML + rule-based risk scoring
    """
    # ML predictions
    crime_type = crime_model.predict([text])[0]
    risk_score = float(risk_model.predict([text])[0])

    text_upper = text.upper()

    if any(w in text_upper for w in ['MURDER', 'KILL', 'HOMICIDE', 'SHOOT', 'MASSACRE', 'HOMICIDAL']):
        risk_score = 1.0
    elif any(w in text_upper for w in ['RAPE', 'ASSAULT', 'STABBING', 'BATTERY', 'SEXUAL ABUSE']):
        risk_score = 0.9
    elif any(w in text_upper for w in ['KNIFE', 'GUN', 'WEAPON', 'FIREARM', 'EXPLOSION']):
        risk_score = 0.85
    elif any(w in text_upper for w in ['THEFT', 'ROBBERY', 'SNATCHING', 'BURGLARY', 'PICKPOCKET']):
        risk_score = 0.6
    elif any(w in text_upper for w in ['HARASSMENT', 'INTIMIDATION', 'BULLYING']):
        risk_score = 0.5
    elif any(w in text_upper for w in ['VANDALISM', 'TRASH', 'LITTERING', 'NOISE']):
        risk_score = 0.4
    else:
        # keep ML result but clamp
        risk_score = max(0.3, min(risk_score, 0.8))

    return crime_type, round(risk_score, 2)


def send_complaint(request):
    print("🔥 SEND COMPLAINT VIEW HIT 🔥")

    if request.method != "POST":
        return JsonResponse(
            {'status': 'error', 'message': 'POST method required'},
            status=405
        )

    try:
        data = json.loads(request.body)
        print("📥 DATA:", data)
    except json.JSONDecodeError:
        return JsonResponse(
            {'status': 'error', 'message': 'Invalid JSON'},
            status=400
        )

    lid = data.get('lid')
    if not lid:
        return JsonResponse(
            {'status': 'error', 'message': 'Missing user id'},
            status=400
        )


    try:
        user = PublicUser.objects.get(LOGIN_id=int(lid))
    except PublicUser.DoesNotExist:
        return JsonResponse(
            {'status': 'error', 'message': 'Invalid user'},
            status=400
        )

    title = data.get('title', '')
    description = data.get('description', '')
    location = data.get('location', '')

    combined_text = f"{title} {description} at {location}"


    crime_type, risk_score = predict_crime_and_risk(combined_text)


    complaint = Complaint.objects.create(
        USER=user,
        title=title,
        description=description,
        location=location,
        crime_type=crime_type,
        risk_score=str(risk_score),
        status='pending',
        date=str(date.today()),
        reply='pending'
    )

    print("✅ SAVED:", crime_type, risk_score)

    return JsonResponse({
        'status': 'ok',
        'crime_type': crime_type,
        'risk_score': risk_score
    })













