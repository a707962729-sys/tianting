@echo off
echo ========================================
echo Deploying to 103.153.138.222
echo ========================================

echo Step 1: Kill old process...
echo Jia_4800324 | plink -ssh -P 22 root@103.153.138.222 "pkill -f tianting 2>/dev/null; echo Killed old process"
echo.

echo Step 2: Upload frontend files...
echo Jia_4800324 | pscp -r -P 22 root@103.153.138.222 "e:\tianting\web\classic\dist\*" /www/tianting/web/classic/dist/
echo.

echo Step 3: Upload Go binary...
echo Jia_4800324 | pscp -P 22 root@103.153.138.222 "e:\tianting\tianting.exe" /www/tianting/
echo.

echo Step 4: Restart service...
echo Jia_4800324 | plink -ssh -P 22 root@103.153.138.222 "cd /www/tianting; nohup ./tianting.exe > /dev/null 2>&1 &"
echo.

echo ========================================
echo Deployment complete!
echo ========================================
pause