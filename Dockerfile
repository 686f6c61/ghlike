# ghlike site — estático (patrón Devops-Contabo: nginx + Dockerfile en raíz de rama)
FROM nginxinc/nginx-unprivileged:alpine
COPY --chown=nginx:nginx site/index.html site/app.js site/og-image.png /usr/share/nginx/html/
COPY --chown=nginx:nginx nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -fsS http://127.0.0.1:8080/ >/dev/null || exit 1
CMD ["nginx", "-g", "daemon off;"]
