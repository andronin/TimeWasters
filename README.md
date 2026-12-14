# TimeWasters

A collection of small, self-contained web games. No build step, no framework — every game is a single HTML file you can open directly in a browser or serve with any static web server.

## Games

| Game | File | Premise |
|------|------|---------|
| Murder at Blackwood Manor | `games/murder-at-the-manor.html` | 8-bit whodunit. The murderer is randomized every playthrough — search the manor, question the household, weigh the evidence, and accuse. |

## Run locally

Every game is standalone; just open the HTML file in a browser:

```
open games/murder-at-the-manor.html
```

Or serve the whole collection with any static server:

```
python3 -m http.server 8080
# then visit http://localhost:8080
```

The hub page (`index.html`) lists all games with links.

## Run with Docker

A minimal nginx image serves the collection:

```
docker compose up -d --build
# then visit http://localhost:8080
```

Or without compose:

```
docker build -t timewasters .
docker run -d --name timewasters -p 8080:80 timewasters
```

## Adding a new game

1. Drop the single HTML file into `games/` (kebab-case filename).
2. Add a row to the table above and a card to `index.html`.
3. That's it — nginx serves everything under the repo root statically.

## Structure

```
TimeWasters/
├── index.html          # arcade hub listing all games
├── games/              # one self-contained HTML file per game
├── Dockerfile          # nginx:alpine, serves static files
├── docker-compose.yml
└── README.md
```# TimeWasters
# TimeWasters
