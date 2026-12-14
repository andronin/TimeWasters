FROM nginx:alpine

# Serve the TimeWasters collection as static files.
# Hub page at /, each game under /games/<name>.html
COPY index.html /usr/share/nginx/html/index.html
COPY games/ /usr/share/nginx/html/games/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost/ >/dev/null 2>&1 || exit 1