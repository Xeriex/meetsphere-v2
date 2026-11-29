# MeetSphere
Browser-based small-group video conferencing based on the EGR4502 report. React, Express, Socket.IO and WebRTC mesh. No account or database needed. Rooms are temporary and limited to six participants (a design limit, not a measured capacity).

## Windows quick start
Install Node.js 22 LTS or newer from https://nodejs.org/. Extract this ZIP. Double-click start-windows.bat, or open the folder in VS Code and run:

    npm install
    npm run build
    npm start

Open http://localhost:3000 in Chrome or Edge. Keep the terminal open. If Windows PowerShell blocks npm.ps1, use Command Prompt or npm.cmd instead. Do not open index.html directly.

## Demonstration
1. Create a meeting, enter a name, allow camera and microphone, and click Create meeting.
2. Copy the invitation. Open another browser window or incognito window on the same computer, paste the invitation, choose Join a meeting, and enter a different name. Mute one microphone to prevent feedback; some cameras cannot be shared between browser processes.
3. Check participant tiles and connection state. Send messages from both windows. Toggle mic and camera. Share a window or tab, then stop sharing. Join a third window if desired.
4. Leave from a guest window; confirm participant list updates. End for all from host; confirm everyone returns home. If host leaves normally, the next participant becomes host.
5. Test invalid code, denied permissions, and narrow mobile viewport. No media devices still allows chat. Screen sharing depends on browser support.
6. Health endpoint: http://localhost:3000/api/health should return {"status":"ok"}.

## External devices / deployment
Localhost is only accessible on the computer running the server. Deploy this folder to an HTTPS Node.js host with WebSocket support (e.g. Railway or Render). Upload the extracted project to GitHub, create a service from the repository, use build command `npm install && npm run build` and start command `npm start`. The server honors PORT. Use one instance because rooms are in memory. Share the public HTTPS invitation link. Do not use plain LAN HTTP for camera access; browsers require a secure context.

STUN is configured by default. For restrictive NAT/firewalls, configure TURN_URL, TURN_USERNAME, TURN_CREDENTIAL in the server environment using a TURN service you control. TURN credentials are delivered to browsers; use short-lived credentials in a production deployment. STUN-only connectivity is not guaranteed across all networks. No TURN service is provisioned by this ZIP.

## Report mapping
Home/lobby/room screens; room management; media capture; SDP offer/answer and ICE candidate exchange; candidate buffering; peer mesh; mute/camera status; screen sharing via replaceTrack; chat; participant events; host end meeting. Server does not carry media except if a separate TURN relay is used. No recording, authentication or persistent history. For sensitive meetings add authentication, rate limiting and access controls.

## Verification status
Backend JavaScript syntax checked. npm registry DNS unavailable in creation environment, so dependency installation, frontend build, server integration and browser media tests were not executed. Use the demonstration checklist above before presenting. The ZIP is source code, not a prebuilt executable or a live deployment.

## Version 2 security and deployment
Optional passwords are salted and hashed with scrypt; host can lock rooms and remove participants. Removal does not ban rejoining unless the room is locked. Server validates event payloads, enforces room membership and host authorization, limits join/chat/signalling rates, and adds HTTP security headers. No account identity verification. The IP join limit uses the socket address, so users behind a reverse proxy can share a limit. Set PUBLIC_ORIGIN to your exact public HTTPS origin if the proxy rewrites Host. For coturn REST authentication, set TURN_URL and TURN_SECRET (shared server secret); the server generates expiring credentials. The ICE endpoint is public in this guest-access prototype. Do not expose a paid relay without further abuse controls. For reliable external calls configure and test TURN, preferably including TCP/TLS. Ngrok can expose port 3000 for an evaluation, but does not supply TURN. Test with a phone on cellular data before the evaluation.

Security checks: wrong password rejected; locked room rejects new joins; guest cannot lock or remove; removed guest returns home; excessive chat rejected; malformed event payloads ignored. These are proposed acceptance tests, not recorded runtime results.
