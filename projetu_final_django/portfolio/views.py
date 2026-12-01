from django.shortcuts import render

# Create your views here.
from django.contrib import messages
from django.shortcuts import redirect, render
from .models import ContactMessage, Education, Experience, Profile, Project, Skill


def home(request):
    profile = Profile.objects.first()
    educations = Education.objects.order_by("-start_year")
    skills = Skill.objects.all()
    projects = Project.objects.all()
    experiences = Experience.objects.order_by("-start_date")

    if request.method == "POST":
        sender_name = request.POST.get("sender_name", "").strip()
        sender_email = request.POST.get("sender_email", "").strip()
        subject = request.POST.get("subject", "").strip()
        message_text = request.POST.get("message", "").strip()

        if sender_name and sender_email and subject and message_text:
            ContactMessage.objects.create(
                sender_name=sender_name,
                sender_email=sender_email,
                subject=subject,
                message=message_text,
            )
            messages.success(
                request,
                "Mensajen haruka ona ho susesu! Obrigadu barak tanba kontatu ona ha'u.",
            )
            return redirect("/#contact")
        else:
            messages.error(
                request,
                "Favor prienxe hotu kampu sira iha formuláriu kontaktu.",
            )
    context = {
        "profile": profile,
        "educations": educations,
        "skills": skills,
        "projects": projects,
        "experiences": experiences,
    }
    return render(request, "portfolio/index.html", context)