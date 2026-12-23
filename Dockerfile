FROM python:3.15-slim-trixie
RUN pip install -U pip setuptools wheel
RUN pip install django rdflib plumbum pyzmq pytz
RUN apt-get update && apt-get install git -y
RUN pip install --editable=git+https://github.com/quangis/transforge.git@develop#egg=transforge
RUN pip install --editable=git+https://github.com/quangis/quangis-workflow.git#egg=quangis-workflow
WORKDIR /app
COPY ./ /app/
ENTRYPOINT ["python", "manage.py", "runserver", "8081"]