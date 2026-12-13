FROM nginxinc/nginx-unprivileged:1.27-alpine

# Copy hardened Nginx server config
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy only static site assets with non-root ownership
COPY --chown=101:101 index.html /usr/share/nginx/html/
COPY --chown=101:101 components/ /usr/share/nginx/html/components/
COPY --chown=101:101 pages/ /usr/share/nginx/html/pages/
COPY --chown=101:101 public/ /usr/share/nginx/html/public/
COPY --chown=101:101 scripts/ /usr/share/nginx/html/scripts/
COPY --chown=101:101 styles/ /usr/share/nginx/html/styles/

USER 101

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]
