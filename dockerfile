# Creating a Docker file
vim dockerfile

FROM centos:7
MAINTAINER abhay@gmail.com

LABEL version 7

RUN sed -i 's|mirror.centos.org|vault.centos.org|g' /etc/yum.repos.d/CentOS-* && \
    sed -i 's|^#baseurl=http://vault.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-* && \
    yum clean all


RUN yum install httpd -y

RUN mkdir /project && touch /project/abc

ADD https://templatemo.com/download/templatemo_595_3d_coverflow /project/template.zip

RUN yum install unzip -y

RUN unzip /project/template.zip -d /var/www/html/ && \
shopt -s dotglob && \
mv /var/www/html/*/* /var/www/html/ && \
rm -rf /var/www/html/*/*

EXPOSE 80

CMD ["/usr/sbin/httpd","-D","FOREGROUND"]


# Building an image from dockerfile
docker build -t myhttpd .

# Creating a container to host website from the custome image
docker run -d --name con1 -p 8080:80 myhttpd
