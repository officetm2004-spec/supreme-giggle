FROM python:3.12-slim AS download
WORKDIR /data
RUN python -c "import urllib.request; urllib.request.urlretrieve('https://download.geofabrik.de/asia/sri-lanka-latest.osm.pbf', '/data/sri-lanka-latest.osm.pbf')"

FROM ghcr.io/project-osrm/osrm-backend@sha256:e1929ae2818226284d7ef007329098a30851c11528ab3712bc9c8d68da78278b AS prepare
WORKDIR /data
COPY --from=download /data/sri-lanka-latest.osm.pbf /data/
RUN osrm-extract -t 1 -p /opt/car.lua /data/sri-lanka-latest.osm.pbf
RUN osrm-partition -t 1 /data/sri-lanka-latest.osrm
RUN osrm-customize -t 1 /data/sri-lanka-latest.osrm
RUN rm /data/sri-lanka-latest.osm.pbf

FROM ghcr.io/project-osrm/osrm-backend@sha256:e1929ae2818226284d7ef007329098a30851c11528ab3712bc9c8d68da78278b
COPY --from=prepare /data /data
EXPOSE 5000
CMD ["osrm-routed", "--ip", "::", "--port", "5000", "--algorithm", "mld", "--mmap", "--threads", "1", "--max-table-size", "100", "/data/sri-lanka-latest.osrm"]
