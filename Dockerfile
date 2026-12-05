FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 ROUTEPLAN_HOST=0.0.0.0 PORT=8080 ROUTEPLAN_DATA_DIR=/app/data
WORKDIR /app
COPY server.py routing_artifact.py delivery_planner.py customer_audit.py auto_planning.py excel_plans.py road_routes.py operations.py backup_service.py server_lock.py restore_full_backup.py create_admin_local.py /app/
COPY reset_admin_password.py /app/reset_admin_password.py
COPY backup_database.py /app/backup_database.py
COPY amith_sales_reference.json /app/amith_sales_reference.json
COPY static /app/static
RUN mkdir -p /app/data /app/backups && useradd --system --uid 10001 --home /nonexistent routeplan && chown -R routeplan:routeplan /app
USER routeplan
EXPOSE 8080
VOLUME ["/app/data"]
CMD ["python", "/app/server.py"]
