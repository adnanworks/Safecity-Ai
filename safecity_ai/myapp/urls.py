"""safecity_ai URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.urls import path

from myapp import views


urlpatterns = [
    path('',views.index),
    path('logouts/',views.logouts),

    path('login_get/',views.login_get),
    path('login_post/',views.login_post),
    path('admin_home/',views.admin_home),
    path('add_authority_get/',views.add_authority_get),
    path('add_authority_post/',views.add_authority_post),
    path('view_authority_get/',views.view_authority_get),
    path('edit_authority_get/<id>',views.edit_authority_get),
    path('edit_authority_post/',views.edit_authority_post),
    path('delete_authority/<id>',views.delete_authority),

    path('add_bus_get/',views.add_bus_get),
    path('add_bus_post/',views.add_bus_post),
    path('view_bus_get/',views.view_bus_get),
    path('edit_bus_get/<id>',views.edit_bus_get),
    path('edit_bus_post/',views.edit_bus_post),
    path('delete_bus/<id>',views.delete_bus),

    path('add_route_get/<id>',views.add_route_get),
    path('add_route_post/',views.add_route_post),
    path('view_route_get/',views.view_route_get),
    path('edit_route_get/<id>',views.edit_route_get),
    path('edit_route_post/',views.edit_route_post),
    path('delete_route/<id>',views.delete_route),

    path('add_stop_get/<id>',views.add_stop_get),
    path('add_stop_post/',views.add_stop_post),
    path('admin_view_stop/',views.admin_view_stop),
    path('edit_stop_get/<id>',views.edit_stop_get),
    path('edit_stop_post/',views.edit_stop_post),
    path('delete_stop/<id>',views.delete_stop),

    path('add_place_get/',views.add_place_get),
    path('add_place_post/',views.add_place_post),
    path('view_place_get/',views.view_place_get),
    path('edit_place_get/<id>',views.edit_place_get),
    path('edit_place_post/',views.edit_place_post),
    path('delete_place/<id>',views.delete_place),

    path('changepwd_admin_get/',views.changepwd_admin_get),
    path('changepwd_admin_post/',views.changepwd_admin_post),


    # ========================================================

    path('authority_home/',views.authority_home),
    path('view_compl_get/',views.view_compl_get),
    path('compl_reply_get/<id>',views.compl_reply_get),
    path('compl_reply_post/',views.compl_reply_post),
    path('changepwd_authority_get/',views.changepwd_authority_get),
    path('changepwd_authority_post/',views.changepwd_authority_post),

    # ========================================================

    path('user_register/',views.user_register),
    path('user_login/',views.user_login),
    path('user_viewprofile/',views.user_viewprofile),
    path('user_profileviewforedit/',views.user_profileviewforedit),
    path('user_editprofile/',views.user_editprofile),
    path('user_viewbus/',views.user_viewbus),
    path('user_viewroute/',views.user_viewroute),
    path('user_viewstop/',views.user_viewstop),
    path('send_complaint/',views.send_complaint),
    # path('user_viewcomplaint/',views.user_viewcomplaint),
    path('user_viewplace/',views.user_viewplace),
    path('user_changepassword/',views.user_changepassword),


]
