-- Run against kuma.db copied from minerva (Kuma stopped).
-- Services now on providence; kuma has no container networks or podman socket here.
UPDATE monitor SET type='http', url='http://providence.den:7878/ping' WHERE id=5;   -- radarr
UPDATE monitor SET type='http', url='http://providence.den:7877/ping' WHERE id=4;   -- sonarr
UPDATE monitor SET url='http://providence.den:7875/health' WHERE id=7;              -- jellyfin
UPDATE monitor SET url='http://providence.den:5055' WHERE id=8;                     -- seerr
UPDATE monitor SET url='http://providence.den:7876' WHERE id=9;                     -- bazarr
UPDATE monitor SET url='http://providence.den:8888' WHERE id=12;                    -- searxng
UPDATE monitor SET url='http://192.168.8.5:8080/alive' WHERE id=11;                 -- vaultwarden
UPDATE monitor SET active=0 WHERE id IN (2,6,10);  -- docker checks already covered by http monitors (jellyfin, seerr, vaultwarden)
