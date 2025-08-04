FROM rockylinux:9.6

RUN dnf update -y
RUN dnf install -y which wget file nano procps-ng
RUN wget -O /usr/local/bin/dumb-init https://github.com/Yelp/dumb-init/releases/download/v1.2.5/dumb-init_1.2.5_x86_64
RUN chmod +x /usr/local/bin/dumb-init
RUN wget -O /usr/local/bin/dropbox https://www.dropbox.com/download?dl=packages/dropbox.py
RUN chmod 755 /usr/local/bin/dropbox

COPY copy /copy

ENTRYPOINT ["/usr/local/bin/dumb-init", "--"]
CMD ["/copy/entrypoint.sh"]
