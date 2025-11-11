Running the MHCheck app locally

Quick steps (no extra installs required):

1. Open PowerShell and change to the project folder:

   cd 'C:\Users\Vishu\OneDrive\Desktop\MHCheck-master'

2. Start the bundled PowerShell static server:

   .\start-server.ps1

3. Open http://localhost:8000 in your browser.

Notes:
- The server is a tiny convenience script using HttpListener. If you get an "access denied" when starting the listener, run PowerShell as Administrator or pick a different port.
- For Firebase Google sign-in to work, add "localhost" (and the appropriate port, e.g., "localhost:8000") to the Authorized domains in your Firebase project (Authentication → Sign-in method → Authorized domains).
- Alternatively, you can use VS Code Live Server or install Python/Node and run a static server.

If you want, I can start the server now (I will run it in your workspace terminal). Would you like me to start it for you?