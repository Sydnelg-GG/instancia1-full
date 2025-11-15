FROM ubuntu:22.04

RUN apt update && apt install -y fail2ban

# Configuración mínima (casi no sirve, vulnerabilidad intencionada)
RUN echo "[sshd]\nenabled = true\nbantime = 60\n" > /etc/fail2ban/jail.local

CMD ["fail2ban-server", "-xf", "start"]
