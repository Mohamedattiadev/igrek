# Hub setup

The hub is the small server your team connects through. It passes shared work between your computers and keeps it while one is off. It stores only encrypted data and cannot read your projects. You need one only to work with others; Igrek works on its own without it. Setting it up takes about ten minutes. In Igrek, Team, *Set up a team server* walks you through the same steps.

## What you need

A small Linux server: 1 CPU and 1 GB of memory, ports 80 and 443 open, and Docker with Docker Compose installed. Most hosting firms rent one for a few dollars a month. You also need a domain or a subdomain you can add a DNS record to, such as `hub.yourcompany.com`.

## 1. Point the domain at the server

In your domain's DNS settings, add an A record that points the name at your server's IP address. A new record can take from a few minutes to an hour to show up. The hub gets its HTTPS certificate by itself once the name points at the server.

## 2. Run the command on the server

Log in to the server as a normal user who may use Docker, and run, with your own domain:

`curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install-hub.sh | sh -s -- hub.example.com`

It downloads the hub into `~/igrek-hub`, starts it behind HTTPS, makes a backup key in `hub.env` and turns on daily backups. At the end it prints a connect line that starts with `igrek-invite:`.

## 3. Paste the connect line in Igrek

In Igrek, Team, choose *I have a connect line* and paste it. You become the team's first admin and choose your own password. The line works once, for one day. For a new line later, in the hub folder: `docker compose exec hub igrek-hub connect-line admin https://hub.example.com`. Teammates join with lines you make on the Team page.

## Update

Run the same command again. It downloads the new hub and restarts it; the data, the backup key and the admins stay.

## Backups

The hub makes an encrypted copy of its database every day and keeps the newest 14, inside its own data. Copy `hub.env` somewhere safe, off the server: without the key in it no backup can be opened. A backup now: `docker compose exec hub igrek-hub backup`. To keep backups off the server too, add `HUB_S3_ENDPOINT`, `HUB_S3_BUCKET`, `HUB_S3_ACCESS_KEY` and `HUB_S3_SECRET_KEY` (and `HUB_S3_REGION` if your storage asks for one) to `hub.env` and run `docker compose up -d hub`; any S3-compatible storage works.

## Restore from a backup

The backups are named by their time, like `hub-2026-12-01T03-00-00-000Z.geb`. To see them, copy them out in the hub folder: `docker compose cp hub:/data/backups ./backups`. Then stop the hub, restore the file you want and start it again:

`docker compose stop hub`  
`docker compose run --rm hub restore /data/backups/hub-DATE.geb`  
`docker compose up -d hub`

The database it replaces is kept next to it.

## Move to a new server

Put your saved `hub.env` into `~/igrek-hub` on the new server before you run the install command, so the hub uses the same key. Then put the backup file in that folder too and run, with the hub stopped: `chmod a+r hub-DATE.geb` and `docker compose run --rm -v "$PWD:/restore:ro" hub restore /restore/hub-DATE.geb`. Start the hub and point the domain at the new server.
