-- Run against kuma.db copied from minerva (Kuma stopped).
-- Monitors that relied on minerva's container networks or podman socket.
UPDATE monitor SET type='http', url='http://minerva.den:7878/ping' WHERE id=5;   -- radarr
UPDATE monitor SET type='http', url='http://minerva.den:7877/ping' WHERE id=4;   -- sonarr
UPDATE monitor SET url='http://minerva.den:8888' WHERE id=12;                    -- searxng
UPDATE monitor SET active=0 WHERE id IN (2,6,10);  -- docker checks already covered by http monitors (jellyfin, seerr, vaultwarden)
