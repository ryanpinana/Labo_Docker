FROM ubuntu:26.04
# questi creano l'immagine
RUN apt-get update && apt-get install -y apache2 && apt clean && rm -rf /var/lib/apt/lists/

#cleanup files
RUN apt clean
RUN rm -rf /var/lib/apt/lists/
#Da cambiare
COPY index.html /var/www/html/index.html
COPY style.css /var/www/html/style.css

#il cmd server a far partire il comando principale del container
#era nel CMD del json (inspect) adella vecchia immagine
CMD ["apachectl", "-D", "FOREGROUND"]