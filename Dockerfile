FROM caddy:2.7.6
#also has caddy_data at /data (nothing rn?)

#custom caddyfile
#docker run -d -p 80:80 -v $PWD/conf:/etc/caddy -v caddy_data:/data caddy
#does whatever is in $PWD/conf/Caddyfile
RUN apk add --no-cache nss-tools

# COPY conf/Caddyfile1.1 /etc/caddy/Caddyfile
COPY conf/Caddyfile2 /etc/caddy/Caddyfile
COPY site /srv
#EXPOSE 80
VOLUME /data


#docker run -p 999:80 testcaddy
