# Overview

The first screen: every repository on the map, the services they reach and the calls between them.

## Sub-features

- `overview-tiles` shows each repository with its files and boxes, and each service.
- `overview-calls` draws a line with the route from the caller to the repository that answers.
- `overview-point` lists a repository's ways out in the notes while pointing at it, and keeps them until Esc.
- `overview-service` lists who uses a service after a click on it.

## How to get to it (user POV)

- Open Atlas.
- Click `Overview`, or press Esc until there.

## Driving it with atlas drive

Preconditions: none. Flow: `overview`.

- **Point.** `point shop-api` shows `To SQLite` and `save.ts:2` in the notes. `key escape` lets go.
- **Service.** `tile SQLite` picks it.
- **Tabs.** `click shop-web #1`, then `click Overview`.
- **Calls.** Look at the picture: a dashed line from `shop-web` to `shop-api` with `/api/orders`.

## Gotchas

- The notes repeat repository names, so a tab needs `#1`.
