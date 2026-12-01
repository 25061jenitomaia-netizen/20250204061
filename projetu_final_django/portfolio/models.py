from django.db import models

# Create your models here.

class Profile(models.Model):
    full_name = models.CharField(max_length=150)
    headline = models.CharField(max_length=200)
    short_intro = models.TextField()
    bio = models.TextField()
    about_description = models.TextField()
    birth_date = models.DateField(blank=True, null=True)
    birth_place = models.CharField(max_length=150, blank=True)
    email = models.EmailField()
    phone = models.CharField(max_length=50, blank=True)
    photo = models.ImageField(upload_to="profile/", blank=True, null=True)

    def __str__(self):
        return self.full_name


class Education(models.Model):
    institution = models.CharField(max_length=200)
    level = models.CharField(max_length=100)
    start_year = models.PositiveIntegerField()
    end_year = models.PositiveIntegerField(blank=True, null=True)

    def __str__(self):
        return f"{self.level} - {self.institution}"


class Skill(models.Model):
    name = models.CharField(max_length=100)
    level = models.CharField(max_length=50, blank=True)

    def __str__(self):
        return self.name


class Project(models.Model):
    title = models.CharField(max_length=200)
    description = models.TextField()
    image = models.ImageField(upload_to="projects/", blank=True, null=True)
    technologies = models.CharField(max_length=250)
    project_url = models.URLField(blank=True)

    def __str__(self):
        return self.title


class Experience(models.Model):
    organization = models.CharField(max_length=200)
    role = models.CharField(max_length=150)
    start_date = models.DateField()
    end_date = models.DateField(blank=True, null=True)
    description = models.TextField(blank=True)

    def __str__(self):
        return f"{self.role} - {self.organization}"


class ContactMessage(models.Model):
    sender_name = models.CharField(max_length=150)
    sender_email = models.EmailField()
    subject = models.CharField(max_length=200)
    message = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.subject} ({self.sender_name})"