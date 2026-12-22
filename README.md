# Back-end-Development-Capstone

## Environment Setup

- Repository created from the provided GitHub template.
- Python version: 3.9.25
- Virtual environment: venv
- Django version: 4.2.30

Initialize the development environment:

    bash bin/setup.sh

Open a new terminal after completing the setup.

## Database Migrations

Create and apply database migrations:

    python manage.py makemigrations
    python manage.py migrate

## Running the Application

Start the Django development server:

    python manage.py runserver 0.0.0.0:8000

Launch the application on port 8000 using the Skills Network IDE.

## Django Administration

Create an administrator account:

    python manage.py createsuperuser

Follow the prompts to enter a username, email address and password.

Open the /admin/ URL in the browser and log in using the
administrator credentials.

Under Concerts, select Add to create a concert record.
Enter the concert name, duration, city and date, then save
the record.

Return to the main application, log in and open the Concerts
page to view the available concerts and manage attendance.

## Features

- Concert and attendance models
- Database migrations
- Songs and photos pages
- User registration, login and logout
- Concert attendance management
- Django administration

## Microservices

- Pictures: Flask REST API deployed on IBM Cloud Code Engine.
- Songs: Flask REST API deployed on OpenShift with MongoDB.
- Main application: Django deployed on OpenShift.

## Deployment

Build the Django container image:

    docker build -t djangoserver:1 .

After tagging and pushing the image to the container registry,
deploy the application:

    kubectl apply -f deployment.yml

Access the deployed application using port forwarding:

    kubectl port-forward deployment/djangoserver 8000:8000
