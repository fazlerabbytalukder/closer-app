@echo off
rem Deletes ALL Firebase data. Run: .\tool\wipe_firebase.cmd
node "%~dp0wipe_firebase.js" %*
