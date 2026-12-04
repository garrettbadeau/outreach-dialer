# Outreach Dialer

A proof-of-concept web app that helps homeless outreach teams reach people faster. A staff member enters a phone number and a message, and the app places an automated call that reads the message aloud.

## Why this exists

Outreach social workers often need to call people experiencing homelessness to tell them a voucher is available for one or more nights in housing. Vacant rooms should be filled quickly, and these clients can be hard to reach. Making each call by hand takes time away from other work.

Outreach Dialer explores whether automating those calls could help social workers do more in less time. It is a simple proof of concept, not a production system. Please use it responsibly, and only to contact people who have agreed to be contacted.

![Outreach Dialer](docs/screenshot.png)

## How it works

1. The page (`pages/index.tsx`) collects a phone number and a message and sends them to `POST /api/dial`.
2. The API route (`pages/api/dial.js`) asks Twilio to call that number from your Twilio number. The call uses inline TwiML: pause one second, then `<Say>` the message.

There is no database, no call history and no login.

## Prerequisites

- A funded [Twilio](https://www.twilio.com/) account with a voice-capable phone number. Trial accounts can only call numbers you have verified in Twilio.
- Either [Docker](https://www.docker.com/), or Node.js 20.9 or later and Yarn for running it locally.

## Configuration

Copy the sample environment file and fill in your Twilio details:

```
cp .env.sample .env
```

| Variable | Description |
| --- | --- |
| `TWILIO_ACCOUNT_SID` | Account SID from the Twilio console |
| `TWILIO_AUTH_TOKEN` | Auth token from the Twilio console |
| `YOUR_TWILIO_NUMBER` | The Twilio number calls come from, in E.164 format (`+15555555555`) |

`.env` is git-ignored and excluded from the Docker image. It holds your credentials, so never commit it.

## Running it

### With Docker

```
docker build -t outreach-dialer .
docker run -d -p 80:80 --env-file .env outreach-dialer
```

Open <http://localhost>. The credentials are passed in at run time with `--env-file`, so they are not stored in the image.

If port 80 is already in use (for example by an earlier run of this container), stop the old container with `docker stop <container>`, or map a different host port such as `-p 8080:80` and open <http://localhost:8080>.

### Locally

```
yarn install
yarn dev
```

Open <http://localhost:3000>.

## Project layout

```
pages/index.tsx     UI: phone number, message, Dial button
pages/api/dial.js   API route that places the call through Twilio
styles/             Tailwind / global styles
.env.sample         Template for the Twilio settings
Dockerfile          Container build (production server)
```

## Known limitations

This is a proof of concept, so be careful before exposing it beyond your own machine.

- **No authentication.** Anyone who can reach the app can place calls on your Twilio bill.
- **No input validation or rate limiting.** The phone number and message go to Twilio as submitted.
- **The message is placed into TwiML unescaped.** Characters such as `<` and `&` can break the call or inject TwiML. Escape the message before using this with untrusted input.
- **No error handling.** The UI doesn't show whether a call succeeded or failed.

## License

See [LICENSE](LICENSE).
