FROM python:3.15-slim-trixie
RUN apt-get update && apt-get install git apache2 apache2-dev -y
RUN pip install -U pip setuptools wheel
RUN pip install django rdflib plumbum pyzmq pytz mod_wsgi
RUN pip install --editable=git+https://github.com/quangis/transforge.git@develop#egg=transforge
RUN pip install --editable=git+https://github.com/quangis/quangis-workflow.git#egg=quangis-workflow
RUN mod_wsgi-express module-config >> /etc/apache2/conf-enabled/quangis-wsgi.conf
COPY apache2/httpd.conf /etc/apache2/conf-enabled/quangis-httpd.conf
RUN mkdir -p /app/allStatics
WORKDIR /app
COPY ./ /app/
RUN export TDB_URL= TDB_USER= TDB_PASS= DJANGO_KEY= QPARSE_IP= QPARSE_PORT= QPARSE_WAIT=60 STATIC_ROOT=/app/allStatics; python manage.py collectstatic --noinput
ENTRYPOINT ["apachectl", "-D", "FOREGROUND"]
# ENTRYPOINT ["python", "manage.py", "runserver", "8081"]